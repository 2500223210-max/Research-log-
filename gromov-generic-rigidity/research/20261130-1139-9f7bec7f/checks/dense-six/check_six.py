"""Low-memory, slotwise ordinary two-endpoint verification on dense Taylor data."""
import argparse
from collections import OrderedDict
import hashlib
from itertools import combinations, combinations_with_replacement
from math import comb
from pathlib import Path
import resource
import sys
from time import monotonic

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'dense-reconstruction'))
from check_dense import (graph_components, polynomial_from_factors, sparse_derivative,
                         bend_series, make_g_raw_gradients, exact_metric)


def rss():
    return resource.getrusage(resource.RUSAGE_SELF).ru_maxrss


def data_hash():
    return hashlib.sha256()


def update(h, values):
    h.update(np.ascontiguousarray(values,dtype='<i2').tobytes())


class Ring:
    def __init__(self, n, order, prime):
        self.n, self.order, self.p, self.D=n, order, prime, order+1
        self.A,self.B=n-2,n-1
        self.count=[comb(n+d,n) for d in range(self.D+1)]
        self.low,self.high=self.count[-2:]
        self.zero_key=(0,)*n
        self.inv=np.array([0]+[pow(i,-1,prime) for i in range(1,self.D+2)], np.int32)
        self.exp=np.empty((n,self.high),np.uint8)
        # Combinadic rank of a=(a_0,...,a_{n-1}):
        # sum_j binom(a_0+...+a_j+j,j+1). All degrees <=d form the first count[d].
        remainder=np.arange(self.high,dtype=np.int32)
        cumulative=[]
        for j in reversed(range(n)):
            choices=np.array([comb(b,j+1) for b in range(self.D+n+1)],np.int64)
            b=np.searchsorted(choices,remainder,side='right').astype(np.int16)-1
            cumulative.append((b-j).astype(np.uint8))
            remainder-=choices[b].astype(np.int32)
        assert not np.any(remainder)
        cumulative.reverse()
        self.exp[0]=cumulative[0]
        for j in range(1,n):
            self.exp[j]=cumulative[j]-cumulative[j-1]
        self.up=[None]*n
        displacement=np.zeros(self.low,dtype=np.int32)
        initial=np.arange(self.low,dtype=np.int32)
        for j in reversed(range(n)):
            inc=np.array([comb(s+j,j) for s in range(self.D+1)],np.int32)
            displacement+=inc[cumulative[j][:self.low]]
            self.up[j]=initial+displacement
        del cumulative, displacement, initial, remainder
        # Powers of u_A occur throughout O*dF. Their total size is one geometric sum.
        self.power=[None,self.up[self.A]]
        for d in range(2,self.D+1):
            self.power.append(self.up[self.A][self.power[-1][:self.count[self.D-d]]])
        self.cache=OrderedDict()
        self.cache_bytes=0
        self.cache_limit=70*1024*1024

    def zero(self):
        return np.zeros(self.high,np.int16)

    def scale(self,x,c):
        return ((x.astype(np.int32)*c)%self.p).astype(np.int16)

    def add(self,a,b,s=1):
        return ((a+s*b)%self.p).astype(np.int16)

    def coord(self,x,i):
        out=x.copy()
        dest=self.up[i]
        out[dest]=(out[dest]+x[:self.low])%self.p
        return out

    def divide(self,x,i):
        out=x.copy()
        for d in range(self.D):
            lo=self.count[d-1] if d else 0
            hi=self.count[d]
            pos=self.up[i][lo:hi]
            out[pos]=(out[pos]-out[lo:hi])%self.p
        return out

    def deriv(self,x,i):
        out=self.zero()
        out[:self.low]=((x[self.up[i]].astype(np.int32)*(1+self.exp[i,:self.low]))%self.p)
        return out

    def integral(self,x,i):
        out=self.zero()
        out[self.up[i]]=x[:self.low]*self.inv[1+self.exp[i,:self.low]]%self.p
        return out

    def shift(self,key):
        degree=sum(key)
        if degree==1:
            return self.up[key.index(1)]
        if key[self.A]==degree:
            return self.power[degree]
        if key in self.cache:
            self.cache.move_to_end(key)
            return self.cache[key]
        m=key[self.A]
        length=self.count[self.D-degree]
        pos=self.power[m][:length] if m else np.arange(length,dtype=np.int32)
        for j in range(self.n):
            if j!=self.A:
                for _ in range(key[j]):
                    pos=self.up[j][pos]
        while self.cache and self.cache_bytes+pos.nbytes>self.cache_limit:
            self.cache_bytes-=self.cache.popitem(last=False)[1].nbytes
        if pos.nbytes<=self.cache_limit:
            self.cache[key]=pos
            self.cache_bytes+=pos.nbytes
        return pos

    def add_sparse(self,out,poly,x,degree,sign=1):
        # out is int32. Caller reduces between ambient-coordinate contributions.
        for power,coef in poly.items():
            d=sum(power)
            if d>degree:
                continue
            length=self.count[degree-d]
            dest=self.shift(power)[:length] if d else slice(0,length)
            out[dest]+=np.multiply(x[:length],int(sign*coef),dtype=np.int32)

    def transport(self,rhs):
        out=self.zero()
        ordinary_total=self.exp[:self.A,:self.low].sum(axis=0,dtype=np.int16)
        for b in range(self.D):
            idx=np.flatnonzero(self.exp[self.B,:self.low]==b).astype(np.int32)
            values=rhs[idx].astype(np.int32)+(ordinary_total[idx].astype(np.int32)-b)*out[idx]
            for i in range(self.A):
                values+=(self.exp[i,idx].astype(np.int32)+1)*out[self.up[i][idx]]
            out[self.up[self.B][idx]]=(values%self.p)*self.inv[b+1]%self.p
        return out


def target(r,i,j,seed):
    # Independent slot seeds allow reproducible recomputation without retaining 21 slots.
    generator=np.random.default_rng(np.random.SeedSequence([seed,i,j]))
    out=r.zero()
    out[:r.low]=generator.integers(-24000,24000,r.low,dtype=np.int16)%r.p
    return out


def construct(r,factors,grad,active,O,seed):
    A,B,n,p=r.A,r.B,r.n,r.p
    inv2=pow(2,-1,p)
    lookup={m:i for i,m in enumerate(factors)}
    v=[None if i==A else r.integral(r.scale(target(r,i,i,seed),inv2),i) for i in range(n)]
    def res(i,j):
        out=target(r,i,j,seed)
        if v[i] is not None:
            out=r.add(out,r.deriv(v[i],j),-1)
        if v[j] is not None:
            out=r.add(out,r.deriv(v[j],i),-1)
        return out
    H=r.zero()
    for i,j in combinations(range(A),2):
        term=r.coord(r.coord(res(i,j),i),j)
        H=r.add(H,r.scale(term,2))
    for i in range(A):
        H=r.add(H,r.coord(r.coord(res(i,A),i),A),-1)
    H=r.add(H,r.coord(r.coord(res(A,B),B),A))
    v[A]=r.transport(r.divide(H,A))
    del H
    W=[None]*len(factors)
    for i,j in combinations(range(A),2):
        item=r.scale(r.divide(res(i,j),A),-inv2)
        item[r.low:]=0
        W[lookup[A,i,j]]=item
    for i in range(A):
        item=r.scale(res(i,A),-inv2)
        for j in range(A):
            if j!=i:
                item=r.add(item,r.coord(W[lookup[A,min(i,j),max(i,j)]],j),-1)
        normal=r.divide(item,B)
        normal[r.low:]=0
        W[lookup[A,B,i]]=normal
        first=r.add(r.scale(res(i,B),-inv2),r.coord(normal,A),-1)
        first[r.low:]=0
        W[lookup[B,i]]=first
    phi=r.scale(res(A,A),inv2)
    phi[r.low:]=0
    for i in range(n):
        out=v[i].astype(np.int32)
        for a in range(n,len(W)):
            r.add_sparse(out,grad[a][i],W[a],r.D,-1)
        W[i]=(out%p).astype(np.int16)
    W[active[1]]=r.add(W[active[1]],phi,-1)
    G=[None]*len(W)
    for row,a in enumerate(active):
        poly={}
        for m,rotation in enumerate(O):
            key=[0]*n
            key[A]=m
            if rotation[row,1]:
                poly[tuple(key)]=int(rotation[row,1])
        out=np.zeros(r.high,np.int32)
        r.add_sparse(out,poly,phi,r.D)
        G[a]=(out%p).astype(np.int16)
    return W,G


def raw_slot(r,grad,V,i,j):
    out=np.zeros(r.low,np.int32)
    for a,velocity in enumerate(V):
        if velocity is None:
            continue
        if grad[a][i]:
            r.add_sparse(out,grad[a][i],r.deriv(velocity,j),r.order,1+(i==j))
        if i!=j and grad[a][j]:
            r.add_sparse(out,grad[a][j],r.deriv(velocity,i),r.order)
        # All sparse coefficients and velocities are <p; a single component has
        # fewer than 2*3*4*35 terms. Sum fits in int32 before this reduction.
        out%=r.p
    return out.astype(np.int16)


def check(n,J,p,seed):
    start=monotonic()
    r=Ring(n,J,p)
    factors=graph_components(n)
    slots=list(combinations_with_replacement(range(n),2))
    fpolys=[polynomial_from_factors(n,m) for m in factors]
    fg=[[sparse_derivative(f,j,p) for j in range(n)] for f in fpolys]
    active=[r.A,factors.index((r.A,r.B,0)),factors.index((r.B,0))]
    O=bend_series(J+1,p)
    gg=make_g_raw_gradients(r,fg,active,O)
    assert exact_metric(fg,slots,J,p)==exact_metric(gg,slots,J,p)
    W,G=construct(r,factors,fg,active,O,seed)
    print(f'VELOCITIES n={n} q={len(factors)} J={J} p={p} seed={seed} '
          f'top_f={sum(np.count_nonzero(v[r.low:]) for v in W)} '
          f'top_g={sum(np.count_nonzero(v[r.low:]) for v in G if v is not None)} '
          f'rss_KiB={rss()} elapsed_s={monotonic()-start:.2f}',flush=True)
    h=[data_hash() for _ in range(3)]
    bad=0;tested=0;g_nonzero=0
    prefix=[0,0]
    for i,j in slots:
        E=target(r,i,j,seed)[:r.low]
        ef=raw_slot(r,fg,W,i,j)
        eg=raw_slot(r,gg,G,i,j)
        difference=(ef+eg-E)%p
        count=np.count_nonzero(difference)
        gn=int(np.count_nonzero(eg))
        g_nonzero+=gn
        for d,ary in zip(h,(E,ef,eg)):
            update(d,ary)
        bad+=count
        tested+=len(E)
        if J>=31:
            prefix[0]+=r.count[31];prefix[1]+=np.count_nonzero(difference[:r.count[31]])
        print(f'SLOT ({i},{j}) compared={len(E)} mismatch={count} '
              f'g_nonzero={gn} rss_KiB={rss()} elapsed_s={monotonic()-start:.2f}',flush=True)
        assert not count
    assert tested==len(slots)*comb(J+n,n)
    print(f'FINAL n={n} q={len(factors)} J={J} p={p} slots={len(slots)} '
          f'compared={tested} mismatch={bad} g_nonzero={g_nonzero} '
          f'prefix_J31_compared={prefix[0]} prefix_J31_mismatch={prefix[1]} '
          f'peak_RSS_KiB={rss()} elapsed_s={monotonic()-start:.2f}',flush=True)
    for name,state in zip(('target','raw_f','raw_g'),h):
        print('sha256 int16-colex',name,state.hexdigest(),flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('n',type=int)
    parser.add_argument('J',type=int)
    parser.add_argument('p',type=int,choices=(1009,1013))
    parser.add_argument('--seed',type=int,default=21130026)
    opts=parser.parse_args()
    if opts.J<2 or opts.J>34 or opts.n not in (3,4,5,6):
        parser.error('Validated degree / source range is 2..34 and 3..6.')
    # Includes allocator/address accounting, stricter than mere resident memory.
    limited=1450*1024**2
    resource.setrlimit(resource.RLIMIT_AS,(limited,limited))
    check(opts.n,opts.J,opts.p,opts.seed)
