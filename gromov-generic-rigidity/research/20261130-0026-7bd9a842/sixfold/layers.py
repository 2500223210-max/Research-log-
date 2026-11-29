"""Independent sparse reconstruction retaining all rows of a torus sector."""
from itertools import combinations_with_replacement
import time
import numpy as np
from scipy import sparse
from scipy.sparse.csgraph import connected_components
import model as m
P=m.P

def empty(rows,cols):
    return sparse.csr_matrix((rows,cols),dtype=np.int32)

def mod(a):
    a=a.tocsr()
    a.data%=P
    a.eliminate_zeros()
    return a

def reindex_rows(a,positions,size):
    co=a.tocoo()
    return sparse.csr_matrix((co.data,(np.asarray(positions)[co.row],co.col)),shape=(size,a.shape[1]))

def nullspace(rows):
    """Separate disconnected constraint blocks, including unused coordinates."""
    rows=mod(rows)
    rows=rows[rows.getnnz(axis=1)>0]
    cons,cols=rows.shape
    if not cons:
        return sparse.eye(cols,dtype=np.int32,format="csr")
    active=np.flatnonzero(rows.getnnz(axis=0))
    idle=np.setdiff1d(np.arange(cols),active)
    ys=[idle];xs=[np.arange(len(idle))];cs=[np.ones(len(idle),dtype=np.int32)]
    a=rows[:,active]
    graph=sparse.bmat([[None,a],[a.T,None]],format="csr")
    nc,labels=connected_components(graph,directed=False)
    count=len(idle)
    for label in range(nc):
        which_rows=np.flatnonzero(labels[:cons]==label)
        which_cols=np.flatnonzero(labels[cons:]==label)
        piece=a[which_rows][:,which_cols].toarray()
        piv,free,coeff=m.ff.kernel(piece)
        ix=active[which_cols]
        if free:
            ii,jj=np.nonzero(coeff)
            ys.extend((ix[free],ix[np.array(piv,dtype=int)[ii]]))
            xs.extend((count+np.arange(len(free)),count+jj))
            cs.extend((np.ones(len(free),dtype=np.int32),coeff[ii,jj].astype(np.int32)))
            count+=len(free)
    basis=sparse.csr_matrix((np.concatenate(cs),(np.concatenate(ys),np.concatenate(xs))),shape=(cols,count))
    if cols*(P-1)**2>=2**31:
        raise ArithmeticError("kernel check needs wider accumulators")
    for start in range(0,cons,256):
        residual=mod(rows[start:start+256]@basis)
        if residual.nnz:
            raise ArithmeticError("nonzero exact kernel residual")
    return basis

def calculate(K,w,cut=3,verbose=False,fresh_basis=None):
    off=generated=0
    old={}
    clock=time.monotonic()
    for d in range(K,cut-1,-1):
        bmon=m.basis(d,w)
        fresh=np.array([a for a,u in enumerate(bmon) if all(u)],dtype=int)
        if fresh_basis is None:
            fresh_matrix=sparse.csr_matrix((np.ones(len(fresh),np.int32),(fresh,np.arange(len(fresh)))),shape=(len(bmon),len(fresh)))
        else:
            fresh_matrix=fresh_basis(bmon,fresh)
        nfree=fresh_matrix.shape[1]
        generated+=nfree
        if not off and not nfree:
            continue
        c={}
        for i,j in combinations_with_replacement(range(6),2):
            if i==j:
                continue
            char=m.sub(w,i,j)
            run=m.basis(d,char)
            cur=empty(len(run),off)
            if off:
                for a,b,l,coef in m.operators(i,j):
                    src=old[a,b]
                    if not src.nnz:
                        continue
                    fact=np.array([((u[l]+1)*coef)%P for u in run],np.int32)
                    cur=cur+src[m.upward(d,char,l)].multiply(fact[:,None])
            c[i,j]=mod(cur)
        del old
        Us=[]
        slices=[]
        first=np.full(len(bmon),-1,dtype=int)
        nrows=0
        rem=[]
        for i in range(6):
            opposite=(i+3)%6
            char=m.sub(w,i)
            run=m.basis(d+1,char)
            cur=empty(len(run),off)
            for j in range(6):
                if j!=i:
                    cur=cur+reindex_rows(c[min(i,j),max(i,j)],m.upward(d,m.sub(w,i,j),j),len(run))
            cur=mod(cur)
            Us.append(cur)
            domain=np.array([a for a,u in enumerate(bmon) if not u[i]],dtype=int)
            pos=m.upward(d,w,opposite)[domain]
            unknown=first[domain]<0
            first[domain[unknown]]=nrows+pos[unknown]
            slices.append((domain[~unknown],pos[~unknown]))
            face=np.array([a for a,u in enumerate(run) if u[i]==u[opposite]==0],dtype=int)
            if len(face):
                rem.append(cur[face])
            nrows+=len(run)
        joint=sparse.vstack(Us+[empty(1,off)],format="csr")
        first[first<0]=nrows
        B=mod(-joint[first])
        del joint
        for i,(domain,pos) in enumerate(slices):
            if len(domain):
                rem.append(B[domain]+Us[i][pos])
        basis=nullspace(sparse.vstack(rem,format="csr") if rem else empty(0,off))
        alive=basis.shape[1]
        del rem
        # Integer sums contain at most off products bounded by 96 squared.
        if off*(P-1)**2>=2**31:
            raise ArithmeticError("choose wider accumulators")
        def reduce(a):
            return mod(a@basis)
        B=sparse.hstack([reduce(B),fresh_matrix],format="csr")
        old={}
        for (i,j),cur in c.items():
            value=sparse.hstack((reduce(cur),empty(cur.shape[0],nfree)),format="csr")
            old[i,j]=mod(value+B) if j-i==3 else value
        del c
        for i in range(6):
            opposite=(i+3)%6
            char=m.sub(w,i,i)
            run=m.basis(d,char)
            val=sparse.hstack((reduce(Us[i][m.upward(d,char,i)]),empty(len(run),nfree)),format="csr")
            dest=[];src=[]
            where=m.idx(d,w)
            for a,u in enumerate(run):
                if u[opposite]:
                    dest.append(a);src.append(where[m.shift(m.shift(u,i,1),opposite,-1)])
            if dest:
                val=val+reindex_rows(B[src],dest,len(run))
            old[i,i]=mod(-val)
        off=alive+nfree
        if verbose:
            print("layer",d,"active",off,"nnz",sum(x.nnz for x in old.values()),"elapsed",round(time.monotonic()-clock,1),flush=True)
    return generated,off
