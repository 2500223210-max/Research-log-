"""Independent ordinary-monomial primal audit for the weighted graph."""
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
from subprocess import run
import sys
import numpy as np
spec=spec_from_file_location('graph',Path(__file__).with_name('six-nineteen-group.py'));g=module_from_spec(spec);spec.loader.exec_module(g)
def inverse(a):
    n=len(a);b=np.hstack([a,np.eye(n,dtype=int)])%g.P
    for i in range(n):
        t=i+np.flatnonzero(b[i:,i])[0];b[[i,t]]=b[[t,i]]
        b[i]=b[i]*pow(int(b[i,i]),-1,g.P)%g.P
        col=b[:,i].copy();col[i]=0;b=(b-col[:,None]*b[i])%g.P
    return b[:,n:]
def check(K,cut,w,seed,folder):
    B,Bs,Ps,Ns,ops=g.chart(seed)
    base=np.array([[b.get(ij,0) for b in B+Ps] for ij in g.pairs],int)
    quadratic=inverse(base)[8:]
    degrees=range(cut,K+1)
    rows=[(d,ij,u) for d in degrees for ij in g.pairs for u in g.mon(d,(w-g.coordwt(ij))%7)]
    row={t:i for i,t in enumerate(rows)}
    tangent=[(i,d,u) for d in degrees for i in range(g.n) for u in g.mon(d+1,(w-i-1)%7)]
    normal=[(s,d,u) for d in degrees for s,ws in enumerate(Ns) for u in g.mon(d,(w-ws)%7)]
    M=np.zeros((len(tangent)+len(normal),len(rows)),np.uint8)
    for col,(i,d,u) in enumerate(tangent):
        for j,x in enumerate(u):
            if not x:continue
            v=list(u);v[j]-=1
            M[col,row[d,tuple(sorted((i,j))),tuple(v)]]=x*(1+(i==j))%g.P
    for col,(s,d,u) in enumerate(normal,len(tangent)):
        units=[(k,(0,)*g.n,a) for k,a in enumerate(quadratic[s]) if a]
        for degree in range(1,K-d+1):units.extend(ops[s][degree])
        for k,alpha,value in units:
            dd=d+sum(alpha);ij=g.pairs[k]
            v=tuple(a+b for a,b in zip(alpha,u))
            M[col,row[dd,ij,v]]=value*pow(1+(ij[0]!=ij[1]),-1,g.P)%g.P
    M.tofile(folder/f'audit-{w}.bin')
    print('primal transpose',M.shape,flush=True)
    run([folder/'kernel43',folder/f'audit-{w}.bin',*map(str,M.shape),folder/f'audit-{w}.ker'],check=True)
if __name__=='__main__':
    check(*map(int,sys.argv[1:5]),Path(sys.argv[5]))
