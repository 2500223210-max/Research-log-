"""Adjacent-layer connection for a general seven-plane of quinary quadrics (mod 101)."""
from functools import lru_cache
from itertools import combinations_with_replacement
from pathlib import Path
from subprocess import run
import math,sys
import numpy as np
from scipy import sparse
P=101;n=5
pairs=list(combinations_with_replacement(range(n),2))
triples=list(combinations_with_replacement(range(n),3))

@lru_cache(None)
def mon(d): return sorted(tuple(t.count(i) for i in range(n)) for t in combinations_with_replacement(range(n),d))
@lru_cache(None)
def idx(d): return {u:i for i,u in enumerate(mon(d))}
@lru_cache(None)
def inc(d,i): return np.array([idx(d+1)[tuple(k+(i==j) for j,k in enumerate(u))] for u in mon(d)],int)

def params(seed):
    rng=np.random.default_rng(seed)
    # First seven coordinates carry an identity; the eight remaining slots are arbitrary.
    values=np.vstack([np.eye(7,dtype=int),rng.integers(0,P,(8,7))])
    B=np.zeros((7,5,5),int)
    for t,(i,j) in enumerate(pairs):B[:,i,j]=B[:,j,i]=values[t]
    cubics=np.zeros((8,5,5,5),int)
    for s in range(8):
        coeff={t:int(rng.integers(0,P)) for t in triples}
        for i in range(5):
            for j in range(5):
                for k in range(5): cubics[s,i,j,k]=coeff[tuple(sorted([i,j,k]))]
    return B, cubics

def symbol(B,d):
    L=len(mon(d));U=len(mon(d+1))
    out=np.zeros((n*U,7*L),np.uint16)
    for a in range(7):
        columns=a*L+np.arange(L)
        for i in range(n):
            for k in range(n):
                out[i*U+inc(d,k),columns]=B[a,i,k]
    return out

def cross(B,cubics,d):
    # Source stress degree d, target vector degree d (one derivative, one multiplication).
    L=len(mon(d)); cols=np.arange(L); mm=np.array(mon(d))
    contraction=np.einsum('aij,sijk->sak',B,cubics)%P
    ys=[];xs=[];vs=[]
    for s,(i,j) in enumerate(pairs[7:]):
        slots=[(i,j)] if i==j else [(i,j),(j,i)]
        for a in range(7):
            for k in range(n):
                active=cols[mm[:,k]>0]; powers=mm[active].copy();powers[:,k]-=1
                for row,var in slots:
                    trial=powers.copy();trial[:,var]+=1
                    ix=np.fromiter((idx(d)[tuple(x)] for x in trial),int,count=len(trial))
                    ys.append(row*L+ix);xs.append(a*L+active)
                    vs.append((contraction[s,a,k]*mm[active,k])%P)
    mat=sparse.coo_matrix((np.concatenate(vs).astype(np.int32),(np.concatenate(ys),np.concatenate(xs))),
                          shape=(n*L,7*L)).tocsr()
    mat.data%=P;mat.eliminate_zeros()
    return mat

def rref(matrix):
    m=matrix.astype(np.int32)%P;r=0
    for c in range(m.shape[1]):
        hits=np.flatnonzero(m[r:,c])
        if not len(hits):continue
        j=r+hits[0];m[[r,j]]=m[[j,r]];m[r]=m[r]*pow(int(m[r,c]),-1,P)%P
        m[r+1:]=(m[r+1:]-m[r+1:,c,None]*m[r])%P
        r+=1
        if r==len(m):break
    return r

def run_test(folder,seed,stage):
    B,cubics=params(seed)
    if stage in ('top','lower'):
        mat=symbol(B,11) if stage=='top' else symbol(B,10).T
        path=folder/(stage+'.u16')
        mat.tofile(path)
        print(stage,mat.shape,flush=True)
        run([folder/'kernel',path,*map(str,mat.shape),folder/(stage+'.ker')],check=True)
    elif stage=='connect':
        right=np.fromfile(folder/'top.ker',np.uint16).reshape(-1,7*len(mon(11))).astype(np.int32)
        left=np.fromfile(folder/'lower.ker',np.uint16).reshape(-1,n*len(mon(11))).astype(np.float32)
        assert len(right)==840 and len(left)==350
        D=cross(B,cubics,11)
        u=(D@right.T)%P
        z=np.zeros((len(left),len(right)),np.float32)
        for i in range(0,left.shape[1],256):
            z=(z+left[:,i:i+256]@u[i:i+256].astype(np.float32))%P
        print('connection',z.shape,rref(z),flush=True)
    else:
        raise ValueError(stage)



def exact_product(a,b):
    """Integer modular multiplication via panels well within float32 exactness."""
    out=np.zeros((a.shape[0],b.shape[1]),np.float32)
    for k in range(0,a.shape[1],256):
        out=(out+a[:,k:k+256].astype(np.float32)@b[k:k+256].astype(np.float32))%P
    return out.astype(np.uint16)


def full(folder,seed):
    B,cubics=params(seed)
    values=np.array([B[:,i,j] for i,j in pairs],dtype=np.uint16)
    T=np.fromfile(folder/'top.ker',np.uint16).reshape(-1,7,len(mon(11))).transpose(1,2,0)
    off=T.shape[2];L=T.shape[1]
    old=exact_product(values,T.reshape(7,-1)).reshape(15,L,off)
    rng=np.random.default_rng(563)
    tests=rng.integers(0,P,(13,n))
    evals=np.array([[math.prod(pow(int(x[a]),u[a],P) for a in range(n))%P for u in mon(11)] for x in tests])
    top=np.vstack([exact_product(evals,slot) for slot in old])
    for d in range(10,1,-1):
        L=len(mon(d)); U=len(mon(d+1))
        mm=np.array(mon(d))
        normal=np.zeros((8,L,off),dtype=np.int32)
        for k in range(n):
            weight=np.array([cubics[:,i,j,k]*(1+(i!=j)) for i,j in pairs],dtype=np.int32).T
            layer=old[:,inc(d,k)].reshape(15,-1)
            value=exact_product(weight,layer).reshape(8,L,off)
            normal+=value*(mm[:,k,None]+1)
        normal=(normal%P).astype(np.uint16)
        del old
        residual=np.zeros((n,U,off),dtype=np.int32)
        for s,(i,j) in enumerate(pairs[7:]):
            residual[i,inc(d,j)]-=normal[s]
            if i!=j:residual[j,inc(d,i)]-=normal[s]
        fixed=symbol(B,d)
        block=np.concatenate((fixed,(residual.reshape(n*U,off)%P).astype(np.uint16)),axis=1)
        del fixed,residual
        file=folder/'full-u16'; out=folder/'full-kernel'
        block.tofile(file)
        print('layer',d,'shape',block.shape,flush=True)
        run([folder/'kernel',file,*map(str,block.shape),out],check=True)
        ker=np.fromfile(out,np.uint16).reshape(-1,block.shape[1]).T
        if np.any(exact_product(block,ker)):
            raise ArithmeticError("kernel verification")
        new=ker.shape[1]
        betas=ker[7*L:]
        top=exact_product(top,betas)
        tau=ker[:7*L].reshape(7,-1)
        old=exact_product(values,tau).reshape(15,L,new).astype(np.int32)
        old[7:]-=exact_product(normal.reshape(8*L,off),betas).reshape(8,L,new)
        old=(old%P).astype(np.uint16)
        off=new
    print('full conormal',off,'top coefficient rank',rref(top.reshape(15,-1)),flush=True)


if __name__=="__main__":
    folder,seed,stage=Path(sys.argv[1]),int(sys.argv[2]),sys.argv[3]
    if stage=="full":full(folder,seed)
    else:run_test(folder,seed,stage)
