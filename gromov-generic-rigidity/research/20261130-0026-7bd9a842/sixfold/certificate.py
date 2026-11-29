"""Compute the sparse sixfold recurrence with both rows and columns in a stabilizer character."""
from itertools import combinations_with_replacement,product
import os,sys,time
import numpy as np
from scipy import sparse
import symmetry as g
sol=g.sol;m=g.m;P=m.P
pairs=tuple(combinations_with_replacement(range(6),2))
singles=tuple((i,) for i in range(6))
def transformations(kind,w,char):
    pows=[g.powers(p) for p in g.generators(kind,w)]
    ans=[]
    for ex in product(*(range(len(ps)) for ps in pows)):
        perm=g.Id
        phase=1
        for ps,i,ch in zip(pows,ex,char):
            perm=g.comp(perm,ps[i])
            phase=phase*pow(g.root(len(ps)),i*ch,P)%P
        ans.append((perm,phase))
    return ans
class Space:
    def __init__(self,d,w,slots,trans):
        self.index={s:{} for s in slots}
        self.rep={}
        self.mons={}
        for s in slots:
            if s in self.rep:
                continue
            transformed=[(tuple(sorted(p[i] for i in s)),p,f) for p,f in trans]
            for t,p,f in transformed:
                self.rep[t]=s
            target=m.basis(d,m.sub(w,*s))
            seen=set()
            good=[]
            for u in target:
                if u in seen:
                    continue
                orbit={}
                compatible=True
                for t,p,phase in transformed:
                    v=g.act(p,u)
                    if t==s:
                        seen.add(v)
                    k=(t,v)
                    if k in orbit and orbit[k]!=phase:
                        compatible=False
                    orbit[k]=phase
                if compatible:
                    row=len(good)
                    good.append(u)
                    for (t,v),phase in orbit.items():
                        self.index[t][v]=(row,phase)
            self.mons[s]=good
    def get(self,s,exps,data):
        block=data[self.rep[s]]
        if not exps or not block.nnz:
            return sol.empty(len(exps),block.shape[1])
        indices=self.index[s]
        lookup=[indices.get(u,(0,0)) for u in exps]
        vv=np.asarray(lookup,dtype=np.int32)
        return sol.mod(block[vv[:,0]].multiply(vv[:,1,None]))

def modular_product(a,b,bfloat=None):
    if not a.nnz or not b.nnz:
        return sol.empty(a.shape[0],b.shape[1])
    if bfloat is None or a.nnz<0.025*(a.shape[0]*a.shape[1]):
        return sol.mod(a@b)
    pieces=[]
    for start in range(0,a.shape[0],384):
        rows=a[start:start+384].toarray().astype(np.float32)
        value=np.zeros((len(rows),b.shape[1]),dtype=np.float32)
        for i in range(0,b.shape[0],1024):
            value=m.ff.mod(value+rows[:,i:i+1024]@bfloat[i:i+1024])
        pieces.append(sparse.csr_matrix(value.astype(np.int32)))
    return sparse.vstack(pieces,format="csr")

def extra_operators(kind,maxdeg):
    """Group-compatible integer Monge terms of degrees four through maxdeg."""
    import random
    if kind=="cyc":
        grp=[tuple((i+b)%6 for i in range(6)) for b in range(6)]
    else:
        grp=g.group(kind)
    book={}
    for degree in range(4,maxdeg+1):
        rng=random.Random(62319+943*degree)
        values={}
        for i,j in pairs:
            if i==j:continue
            ops=[]
            for u in m.basis(degree,m.wsum(m.weights[i],m.weights[j])):
                key=min((tuple(sorted((p[i],p[j]))),g.act(p,u)) for p in grp)
                if key not in values:
                    values[key]=rng.choice((-5,-3,-2,-1,1,2,3,5))
                coef=values[key]
                for a,b in pairs:
                    v=list(u);fac=v[a];v[a]-=1;fac*=v[b];v[b]-=1
                    if fac:
                        deriv=tuple(k for k,cnt in enumerate(v) for _ in range(cnt))
                        ops.append((a,b,deriv,(-coef*fac*(1+(a!=b))*pow(2,-1,P))%P))
            book[degree-2,i,j]=ops
    return book

def calculate(K,w,trans,verbose=False,extra=None):
    clock=time.monotonic()
    off=generated=0
    old={}
    prev=None
    extra=extra or {}
    maxlag=max([1]+[k[0] for k in extra])
    hist=[]
    for d in range(K,2,-1):
        bs=Space(d,w,[()],trans)
        bm=bs.mons[()]
        fresh=np.array([j for j,u in enumerate(bm) if all(u)],int)
        generated+=len(fresh)
        if not off and not len(fresh):
            continue
        ts=Space(d,w,pairs,trans)
        us=Space(d+1,w,singles,trans)
        c={}
        for (i,j),run in ts.mons.items():
            if i==j:continue
            z=sol.empty(len(run),off)
            if off:
                for a,b,l,coef in m.operators(i,j):
                    if not old[prev.rep[a,b]].nnz:continue
                    val=prev.get((a,b),[m.shift(u,l,1) for u in run],old)
                    fac=np.array([((u[l]+1)*coef)%P for u in run],dtype=np.int32)
                    z=z+val.multiply(fac[:,None])
                for lag,(space,field) in enumerate(hist,2):
                    for a,b,deriv,coef in extra.get((lag,i,j),()):
                        if not field[space.rep[a,b]].nnz:continue
                        upp=[];factors=[]
                        for u in run:
                            v=list(u);factor=coef
                            for l in deriv:
                                v[l]+=1;factor=factor*v[l]%P
                            upp.append(tuple(v));factors.append(factor)
                        value=space.get((a,b),upp,field)
                        z=z+value.multiply(np.array(factors,dtype=np.int32)[:,None])
            c[i,j]=sol.mod(z)
        to_keep=([(prev,old)]+hist)[:maxlag-1] if prev is not None else []
        old=None
        prev=None
        hist=[]
        Us={}
        for (i,),run in us.mons.items():
            z=sol.empty(len(run),off)
            if off:
                for j in range(6):
                    if i==j:continue
                    z=z+ts.get(tuple(sorted((i,j))),[m.shift(u,j,-1) for u in run],c)
            Us[i,]=sol.mod(z)
        # Give B one provisional value on each compatible orbit with a zero
        # exponent. All remaining tangential boundary equations are imposed below.
        b=sol.empty(len(bm),off)
        if off:
            for i in range(6):
                use=[k for k,u in enumerate(bm) if u[i]==0 and all(u[a] for a in range(i))]
                if use:
                    vals=us.get((i,),[m.shift(bm[k],(i+3)%6,1) for k in use],Us)
                    b=b-sol.reindex_rows(vals,use,len(bm))
        b=sol.mod(b)
        remainders=[]
        if off:
            for (i,),run in us.mons.items():
                chosen=[k for k,u in enumerate(run) if not u[i]]
                if chosen:
                    vals=bs.get((),[m.shift(run[k],(i+3)%6,-1) for k in chosen],{():b})
                    remainders.append(Us[i,][chosen]+vals)
        ker=sol.nullspace(sparse.vstack(remainders,format="csr") if remainders else sol.empty(0,off))
        remainders=None
        bfloat=ker.toarray().astype(np.float32) if ker.nnz>0.015*ker.shape[0]*ker.shape[1] and ker.shape[0]*ker.shape[1]<120000000 else None
        def reduce(data):return modular_product(data,ker,bfloat)
        alive=ker.shape[1]
        for oldspace,fields in to_keep:
            hist.append((oldspace,{slot:sparse.hstack((reduce(x),sol.empty(x.shape[0],len(fresh))),format="csr") for slot,x in fields.items()}))
        to_keep=None
        B=sparse.hstack((reduce(b),sparse.csr_matrix((np.ones(len(fresh),np.int32),(fresh,np.arange(len(fresh)))),shape=(len(bm),len(fresh)))),format="csr")
        old={}
        for (i,j),run in ts.mons.items():
            opposite=(i+3)%6
            if i==j:
                zs=us.get((i,),[m.shift(u,i,1) for u in run],Us)
                a=sparse.hstack((reduce(zs),sol.empty(len(run),len(fresh))),format="csr")
                val=bs.get((),[m.shift(m.shift(u,i,1),opposite,-1) for u in run],{():B})
                old[i,j]=sol.mod(-a-val)
            else:
                a=sparse.hstack((reduce(c[i,j]),sol.empty(len(run),len(fresh))),format="csr")
                if j==opposite:
                    a=a+bs.get((),run,{():B})
                old[i,j]=sol.mod(a)
        off=alive+len(fresh)
        prev=ts
        if verbose:
            print("layer",d,"active",off,"nnz",sum(a.nnz for a in old.values()),"seconds",round(time.monotonic()-clock,1),flush=True)
    return generated,off
if __name__=="__main__":
    kind=sys.argv[1];K=int(sys.argv[2])
    torus_rank=int(os.environ.get("SIX_TORUS","3"))
    if torus_rank==2:
        if kind=="oct":
            raise ValueError("Only cyclic and dihedral permutations preserve this quotient")
        m.weights=((1,0,0),(0,1,0),(-1,1,0),(-1,0,0),(0,-1,0),(1,-1,0))
        def quotient_weight(u):
            return tuple(sum(m.weights[i][j]*u[i] for i in range(6))%3 for j in range(3))
        m.weight=quotient_weight
    if kind!="cyc":
        data=g.cubic_list(kind);m.cubic=lambda d:data[d];m.operators.cache_clear()
    # cyc uses the unsymmetrized cyclic graph and a cyclic stabilizer.
    if kind=="cyc":
        def cyclic_generators(k,w):
            poss=[tuple((a+i)%6 for i in range(6)) for a in range(6)]
            return [max((p for p in poss if g.wg(p,w)==w),key=lambda p:len(g.powers(p)))]
        g.generators=cyclic_generators
    maxdeg=int(os.environ.get("SIX_DEGREE","3"))
    extra=extra_operators(kind,maxdeg)
    for token in sys.argv[3:]:
        w=tuple(map(int,token))
        ps=[g.powers(p) for p in g.generators(kind,w)]
        for char in product(*(range(len(pp)) for pp in ps)):
            if "Q_CHAR" in os.environ and "".join(map(str,char))!=os.environ["Q_CHAR"]:continue
            st=time.monotonic()
            generated,left=calculate(K,w,transformations(kind,w,char),verbose="Q_VERBOSE" in os.environ,extra=extra)
            print(kind,"torus",torus_rank,"degree",maxdeg,K,w,char,"parameters",generated,"nullity",left,"seconds",round(time.monotonic()-st,1),flush=True)
