from itertools import combinations, combinations_with_replacement
import math,sys
import numpy as np
P=1009
rng=np.random.default_rng(60115)

def kernel(a):
    a=a.copy()%P
    piv=[]; i=0
    for j in range(a.shape[1]):
        cand=np.flatnonzero(a[i:,j])
        if not len(cand): continue
        t=i+cand[0]; a[[i,t]]=a[[t,i]]
        a[i] = (a[i]*pow(int(a[i,j]),-1,P))%P
        nz=np.flatnonzero(a[:,j]); nz=nz[nz!=i]
        a[nz]=(a[nz]-a[nz,j,None]*a[i,None,:])%P
        piv.append(j); i+=1
        if i==a.shape[0]: break
    f=[j for j in range(a.shape[1]) if j not in piv]
    k=np.zeros((a.shape[1],len(f)),dtype=np.int64); k[f,range(len(f))]=1
    k[piv,:]=-a[:len(piv),f]%P
    return k

def run(m,deg):
    edges=list(combinations(range(m),2)); terms=[]
    for e,(i,j) in enumerate(edges):
        mask=set((i,j))^set((0,1))
        for a in combinations_with_replacement(range(m),(deg-len(mask))//2):
            exp=[int(t in mask)+2*a.count(t) for t in range(m)];terms.append((e,exp))
    ex=np.array([v for _,v in terms]); ie=np.array([e for e,_ in terms]); n=m-1; nt=n*(n+1)//2
    def dD(x,vs):
        # exponent basis, including at zero
        ders=[]
        for t in range(m):
            ee=ex.copy();ee[:,t]=np.maximum(0,ee[:,t]-1)
            z=np.ones(len(ee),dtype=np.int64)
            for j in range(m):
                z=z*np.array([pow(int(x[j]),int(q),P) for q in ee[:,j]])%P
            ders.append(z*ex[:,t]%P)
        return (vs@np.array(ders))%P
    rr=[]
    for rep in range(math.ceil(len(terms)*1.5/nt)+5):
        x=rng.integers(1,P,m);v=x[-1]*np.eye(m,dtype=np.int64)[:n];v[:,-1]=-x[:n]
        dC=np.array([x[i]*v[:,j]+x[j]*v[:,i] for i,j in edges]).T%P
        dz=dD(x,v)
        rr.extend([(dC[i,ie]*dz[j]+dC[j,ie]*dz[i])%P for i in range(n) for j in range(i,n)])
    k=kernel(np.array(rr)); flags=[]
    for e,(i,j) in enumerate(edges):
        x=np.zeros(m,dtype=np.int64);x[i]=x[j]=1
        v=np.zeros((1,m),dtype=np.int64);v[0,i]=1;v[0,j]=-1
        dz=dD(x,v)[0]
        ev=np.array([((dz*(ie==a))@k)%P for a in range(len(edges))]); flags.append(bool(ev.any()))
    print(m,deg,len(terms),'kernel',k.shape[1], 'midpoint repairs',sum(flags),'/',len(flags),flags,flush=True)
if __name__=='__main__':
    for a in sys.argv[1:]:
        run(*map(int,a.split(',')))
