"""Apply three separate target Schur reductions to one shared Fourier perturbation."""
import inspect,os,sys,random
import numpy as np
from scipy import sparse
from pathlib import Path
import sixfold_schur_character as s
c=s.c;sol=s.sol;m=s.m;g=s.g;P=m.P;w=s.w
dirs={h:Path(os.environ['SIXFOLD_CACHE_'+str(h)]) for h in (0,2,4)}
def phase_ops(seed,degree,shift):
    rng=random.Random(seed)
    scalar=pow(g.root(6),shift,P)
    val={}
    for i,j in c.pairs:
        if i==j:continue
        for u in m.basis(degree,m.wsum(m.weights[i],m.weights[j])):
            orb=[(tuple(sorted(((i+k)%6,(j+k)%6))),m.ff.rot(u,k)) for k in range(6)]
            key=min(orb)
            if key in val:continue
            v=rng.randrange(1,P)
            if any(orb[k]==orb[0] and pow(scalar,k,P)!=1 for k in range(1,6)):v=0
            for k,e in enumerate(orb):val[e]=v*pow(scalar,(k-orb.index(key))%6,P)%P
    ops={}
    for i,j in c.pairs:
        if i==j:continue
        spl=[]
        for u in m.basis(degree,m.wsum(m.weights[i],m.weights[j])):
            v=val[(i,j),u]
            if not v:continue
            for a,b in c.pairs:
                z=list(u);f=z[a];z[a]-=1;f*=z[b];z[b]-=1
                if f:
                    der=tuple(j for j,n in enumerate(z) for _ in range(n))
                    spl.append((a,b,der,-v*f*(1+(a!=b))*pow(2,-1,P)%P))
        ops[i,j]=spl
    return ops
def run(target,previous,outname):
    widths={h:np.load(folder/s.tensorfile(3))['00'].shape[1] for h,folder in dirs.items()}
    total=sum(widths.values())
    prior=sparse.eye(total,format='csr',dtype=np.int32) if previous=='-' else sparse.load_npz(previous)
    num=prior.shape[1]
    if num==0:
        sparse.save_npz(outname,prior)
        print("No surviving source parameters")
        return
    def prepare(d):
        blocks={}
        for h,folder in dirs.items():
            shift=(target-h)%6
            block=[]
            for degree in (3,4):
                lag=degree-2
                if d+lag>30:continue
                space=c.Space(d+lag,w,c.pairs,s.trans(h))
                with np.load(folder/s.tensorfile(d+lag)) as src:field={(a,b):sparse.csr_matrix(src[str(a)+str(b)].astype(np.int32)) for a,b in space.mons}
                block.append((space,field,operators[shift,degree]))
            blocks[h]=block
        return blocks
    operators={(sh,deg):phase_ops(70153+5363*deg+443*sh,deg,sh) for sh in (1,3,5) for deg in (3,4)}
    def add(d,i,j,run,blocks,track):
        parts=[]
        for ch,block in blocks.items():
            z=sol.empty(len(run),widths[ch])
            for space,field,ops in block:
                s.num=widths[ch]
                z=z+s.coupling(d,i,j,run,field,space,ops)
            parts.append(sol.mod(z))
        z=sparse.hstack(parts,format='csr')
        return c.modular_product(c.modular_product(z,prior),track)
    def save(track):
        mat=c.modular_product(prior,track)
        assert sol.nullspace(mat).shape[1]==0
        sparse.save_npz(outname,mat)
    def kernel(rows,track):
        # Eliminate correction-only directions first to keep the old
        # triangular homogeneous kernel sparse at every layer.
        active=np.asarray(track.getnnz(axis=0))!=0
        perm=np.argsort(active,kind='stable')
        return sol.nullspace(rows[:,perm])[np.argsort(perm)]
    src=inspect.getsource(c.calculate)
    src=s.edit(src,'ker=sol.nullspace(sparse.vstack(remainders,format="csr") if remainders else sol.empty(0,off))','ker=kernel(sparse.vstack(remainders,format="csr") if remainders else sol.empty(0,off),track)')
    src=s.edit(src,'off=generated=0','off=num;generated=0;track=sparse.eye(num,format="csr",dtype=np.int32)')
    src=s.edit(src,'            if off:\n                for a,b,l','            if off and prev is not None:\n                for a,b,l')
    src=s.edit(src,'        c={}','        c={}\n        blocks=prepare(d)')
    src=s.edit(src,'            c[i,j]=sol.mod(z)','            c[i,j]=sol.mod(z+add(d,i,j,run,blocks,track))')
    src=s.edit(src,'        off=alive+len(fresh)','        track=sparse.hstack((reduce(track),sol.empty(num,len(fresh))),format="csr")\n        off=alive+len(fresh)')
    src=s.edit(src,'    return generated,off','    save(track)\n    return generated,off')
    env=dict(c.__dict__);env.update(locals());exec(src,env)
    print('target, starting, generated and surviving',target,num,env['calculate'](30,w,s.trans(target),True,s.base),flush=True)
if __name__=='__main__':run(int(sys.argv[1]),sys.argv[2],sys.argv[3])
