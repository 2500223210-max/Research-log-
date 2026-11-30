"""Raw Taylor Jacobians at the two-anchor graph and its rotating analytic partner."""
import argparse
from array import array
from collections import defaultdict
from itertools import combinations, combinations_with_replacement
from math import comb
from pathlib import Path
from subprocess import Popen, PIPE
from time import monotonic
import numpy as np

P = 1009


def monomials(n, degree):
    if n == 1:
        yield (degree,)
        return
    for first in range(degree + 1):
        for tail in monomials(n - 1, degree - first):
            yield (first,) + tail


def supports(n):
    ordinary, a, b = range(n - 2), n - 2, n - 1
    return ([(i,) for i in range(n)] +
            [(a,i,j) for i,j in combinations(ordinary, 2)] +
            [(b,i) for i in ordinary] + [(a,b,i) for i in ordinary])


def derivatives(n, order, contact_order):
    full = supports(n)
    nout = len(full)
    a,b = n-2,n-1
    first = [[{} for i in range(n)] for s in full]
    for row,s in enumerate(full):
        for i in s:
            rest = [j for j in s if j != i]
            for d in range(len(rest) + 1):
                for t in combinations(rest,d):
                    beta = tuple(int(j in t) for j in range(n))
                    if d <= order:
                        first[row][i][beta] = 1
    # K=e_A v^T-v e_A^T with v=e_{ABx1}-(1+z_A)e_{Bx1}.
    e1,e2 = full.index((a,b,0)),full.index((b,0))
    k0,k1 = (np.zeros((nout,nout),dtype=np.int64) for _ in range(2))
    k0[a,e1],k0[e1,a] = 1,-1
    k0[a,e2],k0[e2,a] = -1,1
    k1[a,e2],k1[e2,a] = -1,1
    o = [np.eye(nout,dtype=np.int64)]
    for degree in range(order):
        term = np.zeros_like(k0)
        if degree >= contact_order:
            term = o[degree-contact_order] @ k0
        if degree > contact_order:
            term += o[degree-contact_order-1] @ k1
        o.append(term * pow(degree+1,-1,P) % P)
    second = [[defaultdict(int) for i in range(n)] for s in full]
    for d,coeff in enumerate(o):
        for uu,vv in zip(*np.nonzero(coeff)):
            for i in range(n):
                for beta,c in first[vv][i].items():
                    if sum(beta)+d <= order:
                        mu=list(beta)
                        mu[a]+=d
                        second[uu][i][tuple(mu)] += int(coeff[uu,vv])*c
    for row in second:
        for i,poly in enumerate(row):
            row[i] = {x:y%P for x,y in poly.items() if y%P}
    return first,second


def verify_closed(df,n,k):
    for row in df:
        for i,j in combinations(range(n),2):
            d = defaultdict(int)
            for direction,poly,sign in ((j,row[i],1),(i,row[j],-1)):
                for mon,c in poly.items():
                    if mon[direction] and sum(mon)<=k:
                        out=list(mon)
                        out[direction]-=1
                        d[tuple(out)] += sign*c*mon[direction]
            assert all(v%P==0 for v in d.values())


def metric(df,n,k):
    m = defaultdict(int)
    for row in df:
        for i,j in combinations_with_replacement(range(n),2):
            for s,sv in row[i].items():
                for t,tv in row[j].items():
                    if sum(s)+sum(t)<=k:
                        m[i,j,tuple(x+y for x,y in zip(s,t))] += sv*tv
    return {a:v%P for a,v in m.items() if v%P}


def emit_column(out,row_id,n,irow,alpha):
    col = defaultdict(int)
    for i in range(n):
        if alpha[i]==0:
            continue
        beta=list(alpha)
        beta[i]-=1
        for j,poly in enumerate(irow):
            factor=alpha[i]*(1+(i==j))
            ij = (min(i,j),max(i,j))
            for gamma,c in poly.items():
                exponent=tuple(x+y for x,y in zip(beta,gamma))
                idx=row_id.get((exponent,ij))
                if idx is not None:
                    col[idx]+=factor*c
    entries=sorted((r,c%P) for r,c in col.items() if c%P)
    packet=array('i',[len(entries)])
    for r,c in entries:
        packet.extend((r,c))
    out.write(packet.tobytes())


def verify(n,k,side,contact_order):
    start=monotonic()
    f,g=derivatives(n,k,contact_order)
    verify_closed(g,n,k)
    assert metric(f,n,k)==metric(g,n,k)
    slots=list(combinations_with_replacement(range(n),2))
    # For the optional equivalent system the column identity in the report
    # accounts for every extra AA monomial with A-exponent >= contact_order.
    use_extra_columns = side == 'reduced_joint'
    anchor = n-2
    rows=[(a,h) for deg in reversed(range(k+1)) for a in monomials(n,deg) for h in slots
          if not (use_extra_columns and h == (anchor,anchor) and a[anchor] >= contact_order)]
    extra = len(slots)*comb(n+k,n)-len(rows)
    row_id={r:i for i,r in enumerate(rows)}
    if side in ('f','reduced_joint'):
        all_fields=f
    elif side=='g':
        all_fields=g
    else:
        all_fields=f+[row for row in g if row not in f]
    exps=[a for deg in reversed(range(k+2)) for a in monomials(n,deg)]
    exe=Path(__file__).resolve().with_name('echelon')
    proc=Popen([str(exe)],stdin=PIPE,stdout=PIPE)
    proc.stdin.write(array('i',[len(rows),len(exps)*len(all_fields)]).tobytes())
    for alpha in exps:
        for row in all_fields:
            emit_column(proc.stdin,row_id,n,row,alpha)
    proc.stdin.close()
    output=proc.stdout.read().decode().strip()
    if proc.wait():
        raise RuntimeError('echelon failed')
    print(f'n {n} K {k} contact {contact_order} side {side} {output} extra_AA {extra} full_rank {extra+int(output.split()[5])} seconds {monotonic()-start:.2f}',flush=True)
    defect = comb(k,n) if k >= n else 0
    if side in ('joint','reduced_joint') and k-contact_order >= n:
        defect -= comb(k-contact_order,n)
    if side in ('joint','reduced_joint','f'):
        assert int(output.split()[5]) == len(rows)-defect


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('n',type=int)
    p.add_argument('orders',type=int,nargs='+')
    p.add_argument('--sides',nargs='+',default=['joint'],choices=['f','g','joint','reduced_joint'])
    p.add_argument('--contacts',type=int,nargs='+',default=[0])
    args=p.parse_args()
    if args.n < 3 or any(x < 0 for x in args.contacts) or any(x < 0 or x + 1 >= P for x in args.orders):
        p.error('use n >= 3, contact orders >= 0 and Taylor orders from 0 to 1007')
    for order in args.orders:
        for contact_order in args.contacts:
            for side in args.sides:
                verify(args.n,order,side,contact_order)
