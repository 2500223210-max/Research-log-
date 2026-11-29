"""First-order cross-character lift for the sixfold recurrence at K=30."""
import inspect,os,sys,time,random
import numpy as np
from scipy import sparse
from pathlib import Path
sys.path.insert(0,os.environ.get("SIXFOLD_PATH",str(Path(__file__).resolve().parents[1]/"20261130-0026-7bd9a842"/"sixfold")))
import certificate as c
g,sol,m=c.g,c.sol,c.m
P=m.P
w=(0,0,0)
g.generators=lambda _,w:[tuple((i+1)%6 for i in range(6))]
def trans(ch):return c.transformations('cyc',w,(ch,))
base=c.extra_operators('cyc',4)
def edit(fn,a,b):
    assert fn.count(a)==1,a
    return fn.replace(a,b)
def specialize(src):
    env=dict(c.__dict__);env.update(globals());exec(src,env)
    return env['calculate']
def kerfile(d):return 'kernel%02d.npz'%d
def tensorfile(d):return 'tensor%02d.npz'%d
def orig(ch):
    s=inspect.getsource(c.calculate)
    s=edit(s,'        remainders=None','        sparse.save_npz(kerfile(d),ker)\n        remainders=None')
    print(specialize(s)(30,w,trans(ch),False,base),flush=True)
def reverse(ch):
    maps={};sizes={}
    for d in range(3,31):
        space=c.Space(d,w,[()],trans(ch))
        sizes[d]=sum(all(u) for u in space.mons[()])
    first=sparse.load_npz(kerfile(3))
    X=sparse.eye(first.shape[1]+sizes[3],format='csr',dtype=np.int32)
    num=X.shape[1]
    for d in range(3,31):
        mat=sparse.load_npz(kerfile(d))
        maps[d]=X[mat.shape[1]:].copy()
        assert maps[d].shape[0]==sizes[d]
        X=c.modular_product(mat,X[:mat.shape[1]])
    assert X.shape==(0,num)
    return num,maps
def replay(ch):
    num,maps=reverse(ch)
    globals().update(num=num,maps=maps)
    s=inspect.getsource(c.calculate)
    s=edit(s,'off=generated=0','off=num;generated=0')
    s=edit(s,'            if off:\n                for a,b,l','            if off and prev is not None:\n                for a,b,l')
    s=edit(s,'        remainders=None','        assert ker.shape==(num,num)\n        remainders=None')
    s=edit(s,'        bfloat=ker.toarray()', '        ker=sparse.eye(num,format="csr",dtype=np.int32)\n        bfloat=ker.toarray()')
    s=edit(s,'sol.empty(x.shape[0],len(fresh))','sol.empty(x.shape[0],0)')
    a=s.index('        B=sparse.hstack');b=s.index('        old={}',a)
    s=s[:a]+'''        B=sol.mod(b+sol.reindex_rows(maps[d],fresh,len(bm)))
        fresh=[]
'''+s[b:]
    s=edit(s,'        prev=ts','        np.savez_compressed(tensorfile(d),**{str(i)+str(j):v.toarray().astype(np.uint8) for (i,j),v in old.items()})\n        prev=ts')
    print(specialize(s)(30,w,trans(ch),False,base),flush=True)
def pert(seed,deg):
    rng=random.Random(seed); signed={}
    for i,j in c.pairs:
        if i==j:continue
        for u in m.basis(deg,m.wsum(m.weights[i],m.weights[j])):
            orb=[(tuple(sorted(((i+k)%6,(j+k)%6))),m.ff.rot(u,k)) for k in range(6)]
            key=min(orb)
            if key in signed:continue
            value=rng.randrange(1,P)
            if any(orb[k]==orb[0] for k in (1,3,5)):value=0
            for k,entry in enumerate(orb):signed[entry]=(value*(-1)**(k-orb.index(key)))%P
    ops={}
    for i,j in c.pairs:
        if i==j:continue
        out=[]
        for u in m.basis(deg,m.wsum(m.weights[i],m.weights[j])):
            coef=signed[(i,j),u]
            if not coef:continue
            for a,b in c.pairs:
                v=list(u);fac=v[a];v[a]-=1;fac*=v[b];v[b]-=1
                if fac:
                    deriv=tuple(k for k,z in enumerate(v) for _ in range(z))
                    out.append((a,b,deriv,int(-coef*fac*(1+(a!=b))*pow(2,-1,P))%P))
        ops[i,j]=out
    return ops
def coupling(d,i,j,run,field,space,ops):
    if field is None:return sol.empty(len(run),num)
    z=sol.empty(len(run),num)
    for a,b,deriv,coef in ops[i,j]:
        upp=[];factors=[]
        for u in run:
            v=list(u);factor=coef
            for l in deriv:
                v[l]+=1;factor=factor*v[l]%P
            upp.append(tuple(v));factors.append(factor)
        z=z+space.get((a,b),upp,field).multiply(np.array(factors,dtype=np.int32)[:,None])
    return sol.mod(z)
def cross(ch,seed,deg):
    num,_=reverse(ch)
    degs=[int(v) for v in str(deg).split(",")]
    globals().update(num=num,terms=[(dd-2,pert(seed+10007*k,dd)) for k,dd in enumerate(degs)],original=trans(ch))
    s=inspect.getsource(c.calculate)
    s=edit(s,'off=generated=0','off=num;generated=0;track=sparse.eye(num,format="csr",dtype=np.int32)')
    s=edit(s,'            if off:\n                for a,b,l','            if off and prev is not None:\n                for a,b,l')
    s=edit(s,'        c={}','''        c={}
        crosslist=[]
        for lag0,ops in terms:
            if d+lag0<=30:
                crossspace=Space(d+lag0,w,pairs,original)
                with np.load(tensorfile(d+lag0)) as store:
                    crossfield={(a,b):sparse.csr_matrix(store[str(a)+str(b)].astype(np.int32)) for a,b in crossspace.mons}
                crosslist.append((crossfield,crossspace,ops))

''')
    s=edit(s,'            c[i,j]=sol.mod(z)','            vv=sol.empty(len(run),num)\n            for cf,cs,op in crosslist:vv=vv+coupling(d,i,j,run,cf,cs,op)\n            z=z+modular_product(sol.mod(vv),track)\n            c[i,j]=sol.mod(z)')
    s=edit(s,'        off=alive+len(fresh)','        track=sparse.hstack((reduce(track),sol.empty(num,len(fresh))),format="csr")\n        off=alive+len(fresh)')
    print(specialize(s)(30,w,trans((ch+3)%6),True,base),flush=True)
if __name__=='__main__':
    ch=int(sys.argv[2])
    if sys.argv[1]=='orig':orig(ch)
    elif sys.argv[1]=='replay':replay(ch)
    else:cross(ch,int(sys.argv[3]),sys.argv[4])
