"""Recover possible quadratic normal velocities in an actual finite fiber."""
import os,sys,inspect,random,math
import numpy as np
import eight_twenty_seven_rank as m
P=m.P
def ker(a):
    return m.kernel(np.asarray(a,dtype=np.int32))
def rowsat2(w,hist,T,beta):
    """Every b2 coefficient is paired with free divergence-free T2 or a higher stress."""
    slots=m.pairs
    sets={s:m.degree(2,(w-m.weights[s[0]]-m.weights[s[1]])%17) for s in slots}
    cuts={};tot=0
    for s in slots:
        cuts[s]=tot;tot+=len(sets[s])
    eq=[]
    for i in range(8):
        z=np.zeros((len(m.degree(3,(w-m.weights[i])%17)),tot),np.int32)
        for j in range(8):
            s=(min(i,j),max(i,j))
            rows=m.rising(2,(w-m.weights[i]-m.weights[j])%17,j)
            z[rows,cuts[s]+np.arange(len(rows))]=1
        eq.append(z)
    sig=ker(np.vstack(eq))
    anchor={};coords=[];constraints=[]
    for s in slots:
        h=(m.weights[s[0]]+m.weights[s[1]])%17
        if h not in anchor:anchor[h]=s;continue
        t=anchor[h];ratio=beta[s]*pow(beta[t],-1,P)%P
        for j,u in enumerate(sets[s]):
            fac=math.prod(math.factorial(k) for k in u)
            top=(-T[s][j]+ratio*T[t][j])*fac
            bot=(sig[cuts[s]+j]-ratio*sig[cuts[t]+j])*fac
            constraints.append(np.r_[top,bot]%P)
            coords.append((s,u))
    compatible=ker(np.stack(constraints).T)
    return coords,compatible,beta
src=inspect.getsource(m.solve)
src=src.replace('for t in range(3,K-cut+3):','for t in range(3,9):')
src=src.replace('        U=[]','        if d==2:return rowsat2(w,hist,T,beta)\n        U=[]')
en=dict(m.__dict__);en['rowsat2']=rowsat2;exec(src,en)
solve=en['solve']
def main():
    coeff={};rng=random.Random(809734)
    for w in range(17):
        coords,solutions,beta=solve(6,w,2,8911)
        print('ALLOWED',w,solutions.shape[1],flush=True)
        v=np.array([rng.randrange(P) for _ in range(solutions.shape[1])],np.int32)
        coeff.update(zip(coords,(solutions@v)%P))
    anchors={};normals=[]
    for s in m.pairs:
        h=(m.weights[s[0]]+m.weights[s[1]])%17
        if h not in anchors:anchors[h]=s
        else:normals.append((s,anchors[h],beta[s]*pow(beta[anchors[h]],-1,P)%P))
    sec=[s for s in m.pairs if s[1]<7]
    H=np.zeros((19,28),np.int32);DH=np.zeros_like(H)
    for row,(s,t,ratio) in enumerate(normals):
        for k,(i,j) in enumerate(sec):
            H[row,k]=(int(s==(i,j))-ratio*int(t==(i,j)))*(1 if i==j else pow(2,-1,P))%P
            u=tuple(int(v==i)+int(v==j) for v in range(8))
            DH[row,k]=coeff[s,u]*(1+(i==j))%P
    ann=ker(H)
    rank=len(m.ff.echelon((DH@ann%P).astype(np.float32)))
    print('SECTION',H.shape,ann.shape,'VELOCITY',rank)
    assert ann.shape==(28,9) and rank==9
if __name__=='__main__':main()
