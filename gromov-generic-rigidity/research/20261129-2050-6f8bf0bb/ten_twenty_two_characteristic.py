"""Recover possible quadratic normal velocities in an actual finite fiber."""
import os,sys,inspect,random,math
import numpy as np
sys.argv[1:1]=['10','22']
import fixed_normal_interval_rank as m
P=m.P
def ker(a):
    return m.kernel(np.asarray(a,dtype=np.int32))
def rowsat2(w,hist,T,beta,anchors):
    """Every b2 coefficient is paired with free divergence-free T2 or a higher stress."""
    slots=m.pairs
    sets={s:m.degree(2,(w-m.weights[s[0]]-m.weights[s[1]])%m.modulus) for s in slots}
    cuts={};tot=0
    for s in slots:
        cuts[s]=tot;tot+=len(sets[s])
    eq=[]
    for i in range(m.n):
        z=np.zeros((len(m.degree(3,(w-m.weights[i])%m.modulus)),tot),np.int32)
        for j in range(m.n):
            s=(min(i,j),max(i,j))
            rows=m.rising(2,(w-m.weights[i]-m.weights[j])%m.modulus,j)
            z[rows,cuts[s]+np.arange(len(rows))]=1
        eq.append(z)
    sig=ker(np.vstack(eq))
    coords=[];constraints=[]
    for s in slots:
        h=(m.weights[s[0]]+m.weights[s[1]])%m.modulus
        if s in anchors[h]:continue
        for j,u in enumerate(sets[s]):
            fac=math.prod(math.factorial(k) for k in u)
            top=-T[s][j].copy();bot=sig[cuts[s]+j].copy()
            for t,b in zip(anchors[h],beta[s]):
                top+=b*T[t][j];bot-=b*sig[cuts[t]+j]
            constraints.append(np.r_[top,bot]*fac%P)
            coords.append((s,u))
    compatible=ker(np.stack(constraints).T)
    return coords,compatible,beta,anchors
src=inspect.getsource(m.solve)
src=src.replace('for t in range(3,K-cut+3):','for t in range(3,6):')
src=src.replace('        U=[]','        if d==2:return rowsat2(w,hist,T,beta,anchors)\n        U=[]')
en=dict(m.__dict__);en['rowsat2']=rowsat2;exec(src,en)
solve=en['solve']
def main():
    coeff={};rng=random.Random(809734)
    for w in range(m.modulus):
        coords,solutions,beta,anchors=solve(3,w,2,8911)
        print('ALLOWED',w,solutions.shape[1],flush=True)
        v=np.array([rng.randrange(P) for _ in range(solutions.shape[1])],np.int32)
        coeff.update(zip(coords,(solutions@v)%P))
    sec=m.pairs
    normals=[s for s in m.pairs if s not in anchors[sum(m.weights[i] for i in s)%m.modulus]]
    H=np.zeros((22,55),np.int32);DH=np.zeros_like(H)
    for row,s in enumerate(normals):
        h=sum(m.weights[i] for i in s)%m.modulus
        for k,(i,j) in enumerate(sec):
            v=int(s==(i,j))-sum(b for t,b in zip(anchors[h],beta[s]) if t==(i,j))
            H[row,k]=v*(1 if i==j else pow(2,-1,P))%P
            u=tuple(int(v==i)+int(v==j) for v in range(m.n))
            DH[row,k]=coeff[s,u]*(1+(i==j))%P
    allH=np.vstack((H,DH))
    sel=[k for k,s in enumerate(sec) if s[1]<9]
    H=H[:,sel];DH=DH[:,sel];sec=[sec[k] for k in sel]
    ann=ker(H)
    rem=ker(DH@ann%P)
    print('section, direction kernel',ann.shape,rem.shape,flush=True)
    assert rem.shape==(23,1)
    lam=(ann@rem%P)[:,0]
    M=np.zeros((9,9),np.int32)
    for val,(i,j) in zip(lam,sec):M[i,j]=M[j,i]=val*(1 if i==j else pow(2,-1,P))%P
    print('limiting section stress rank',len(m.ff.echelon(M.astype(np.float32))))
    joint=ker(allH)
    assert joint.shape==(55,11)
    blocks=np.zeros((11,10,10),np.int32)
    for k,(i,j) in enumerate(m.pairs):
        blocks[:,i,j]=blocks[:,j,i]=joint[k]*(1 if i==j else pow(2,-1,P))%P
    xs=np.array([rng.randrange(P) for _ in range(10)],np.int32)
    ys=np.array([rng.randrange(P) for _ in range(10)],np.int32)
    B=(blocks@xs%P).T;C=(blocks@ys%P).T
    def determinant(a):
        a=a.copy()%P
        v=1
        for j in range(len(a)):
            piv=next((r for r in range(j,len(a)) if a[r,j]),None)
            if piv is None:return 0
            if piv!=j:a[[j,piv]]=a[[piv,j]];v=-v
            b=int(a[j,j]);v=v*b%P
            for r in range(j+1,len(a)):a[r]=(a[r]-int(a[r,j])*pow(b,-1,P)%P*a[j])%P
        return v
    coeffs=[]
    for z in range(11):
        A=(B+z*C)%P
        coeffs.append([determinant(np.delete(A,j,axis=1)) for j in range(11)])
    V=np.array([[pow(i,j,P) for j in range(11)] for i in range(11)],np.int32)
    mat=np.hstack((V,np.array(coeffs,np.int32)))
    for j in range(11):
        a=int(mat[j,j]);assert a
        mat[j]=mat[j]*pow(a,-1,P)%P
        for i in range(11):
            if i!=j:mat[i]=(mat[i]-mat[i,j]*mat[j])%P
    rank=len(m.ff.echelon(mat[:,11:].astype(np.float32)))
    print('pencil minor coefficient rank',rank)
    assert rank==11
if __name__=='__main__':main()
