"""Exact scalar prolongation on a graph, in ordinary symmetric derivative slots."""
from itertools import combinations_with_replacement as tuples
from math import comb
from random import Random
import sys
import numpy as np

P = 101


def rank(mat):
    # Eliminate whole pivot panels from the remaining rows by integer matmul.
    a = mat.copy().astype(np.int32)
    rows, cols = a.shape
    base = 0
    for start in range(0, cols, 32):
        end = min(start+32, cols)
        panel = a[base:, start:end].copy()
        ops = np.zeros((rows-base, end-start), dtype=np.int32)
        count = 0
        for j in range(end-start):
            choices = np.flatnonzero(panel[count:, j])
            if not len(choices):
                continue
            i = count + choices[0]
            panel[[count,i]] = panel[[i,count]]
            ops[[count,i]] = ops[[i,count]]
            a[[base+count,base+i]] = a[[base+i,base+count]]
            row = (a[base+count,end:] -
                   ops[count,:count] @ a[base:base+count,end:]) % P
            inv = pow(int(panel[count,j]),-1,P)
            a[base+count,end:] = row * inv % P
            factor = panel[count+1:,j].copy()
            ops[count+1:,count] = factor
            panel[count+1:,j:] = (panel[count+1:,j:] -
                                  factor[:,None]*(panel[count,j:]*inv%P)) % P
            count += 1
        a[base+count:,end:] = (a[base+count:,end:] -
                                ops[count:,:count] @ a[base:base+count,end:]) % P
        base += count
    return base


def make(n):
    rng = Random(42117+n)
    m = n+1
    pairs = list(tuples(range(n),2))
    free = [i for i,(j,k) in enumerate(pairs) if j!=k and (j,k)!=(0,1)]
    r = len(free)
    q = np.zeros((m,len(pairs)), dtype=np.int32)
    for i,(j,k) in enumerate(pairs):
        q[j if j==k else n,i] = 1
    # Rows of h(0) indexed by free pairs are the identity.  All source
    # derivatives of a given symmetric multi-index use a common normal vector.
    coeff = {key: [rng.randrange(P) for _ in range(r)]
             for d in (3,4) for key in tuples(range(n),d)}
    def h(key):
        return np.array([coeff[tuple(sorted(key+pair))] for pair in pairs],
                        dtype=np.int32)
    h1 = [h((i,)) for i in range(n)]
    dq = {():q}
    for i in range(n):
        v = np.zeros_like(q)
        v[:,free] = (-q@h1[i]) % P
        dq[i,] = v
    for i,j in pairs:
        v = np.zeros_like(q)
        v[:,free] = (-q@h((i,j))-dq[i,]@h1[j]-dq[j,]@h1[i]) % P
        dq[i,j] = v
    cols = [key for d in (3,4,5) for key in tuples(range(n),d)]
    ci = {key:i for i,key in enumerate(cols)}
    keys = [key for d in (1,2,3) for key in tuples(range(n),d)]
    from scipy.sparse import vstack, csr_matrix
    layers = []
    for key in keys:
        # A single key sees at most 2**3 copies of the Hessian slots.
        block = np.zeros((m,len(cols)),dtype=np.int32)
        for mask in range(1<<len(key)):
            left = tuple(x for j,x in enumerate(key) if mask & 1<<j)
            right = tuple(x for j,x in enumerate(key) if not mask & 1<<j)
            if not right or len(left)>2:
                continue
            js = [ci[tuple(sorted(right+pair))] for pair in pairs]
            block[:,js] += dq[left]
        layers.append(csr_matrix(block % P))
    return vstack(layers,format="csr")


def reduced_rank(matrix, n, first, last):
    # Each repeated derivative is alone in its leading-order pure-square row.
    # Remove these identity blocks before modular panel elimination.
    from scipy.sparse import csr_matrix
    rows = [(key, eq) for d in range(1,last-1)
            for key in tuples(range(n),d) for eq in range(n+1)]
    cols = [key for d in range(first,last+1) for key in tuples(range(n),d)]
    a = csr_matrix(matrix)
    offset = 0
    for degree in range(first,last+1):
        row_id = {label:i for i,label in enumerate(rows)}
        pivot_rows, pivot_cols = [], []
        for j,key in enumerate(cols):
            if len(key) != degree:
                continue
            repeat = next((u for u,v in zip(key,key[1:]) if u==v), None)
            if repeat is None:
                continue
            ix = key.index(repeat)
            pivot_rows.append(row_id[(key[:ix]+key[ix+2:],repeat)])
            pivot_cols.append(j)
        rp, cp = set(pivot_rows), set(pivot_cols)
        keep_r = [i for i in range(len(rows)) if i not in rp]
        keep_c = [i for i in range(len(cols)) if i not in cp]
        a = (a[keep_r,:][:,keep_c] -
             a[keep_r,:][:,pivot_cols] @ a[pivot_rows,:][:,keep_c]).tocsr()
        # int32 overflow is excluded since at most 78 input slots times
        # eight Leibniz multiplicities are nonzero per column elimination
        # row here; in any event n<=12 gives <6100*100**2 per dot product.
        a.data %= P
        a.eliminate_zeros()
        rows = [rows[i] for i in keep_r]
        cols = [cols[i] for i in keep_c]
        offset += len(pivot_rows)
    return offset + rank(a.toarray())


if __name__ == '__main__':
    for n in map(int,sys.argv[1:]):
        a = make(n)
        cuts = [0,comb(n+2,3),comb(n+2,3)+comb(n+3,4)]
        rs = [reduced_rank(a[:,i:],n,d,5) for d,i in zip((3,4,5),cuts)]
        print(n,a.shape,rs,'projected cubic',cuts[1]-rs[0]+rs[1],
              'quartic fixing cubic',cuts[2]-cuts[1]-rs[1]+rs[2],
              'pure fifth',a.shape[1]-cuts[2]-rs[2],flush=True)
        b = a[:(n+1)*(n+comb(n+1,2)), :cuts[2]]
        r4, r4pure = reduced_rank(b,n,3,4), reduced_rank(b[:,cuts[1]:],n,4,4)
        print("order four", r4, r4pure, "projected cubic", cuts[1]-r4+r4pure)
