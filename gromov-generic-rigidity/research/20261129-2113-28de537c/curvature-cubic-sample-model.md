# Five cyclic samples for (5,9), with a sharp growth estimate

## A sparse model

Use variable labels \(0,\ldots,4\) modulo five. For \(a=0,1,2,3\) set
$$
(h_a)_{ij}=\mathbf1_{i+j\equiv a}\bigl(1+(a+1)\mathbf1_{i=j}\bigr).
$$
These are four symmetric matrices with disjoint supports and entries between zero and five. Sample the symbol at the five covectors \(\xi(t)=(1,t,t^2,t^3,t^4)\), \(t^5=1\). The cubic stresses meet the five interpolation conditions of curvature-positive-dimensional-branches.md. The same model has surjective ordinary Gauss differential and injective cubic normal symbol. The verification below uses independent blocks with at most 35 columns. It replaces dense matrices and random numerical data; it still uses finite arithmetic.

Write \(c_{ij,A}\) for coefficients of degree-m stress polynomials in ordinary dual monomials, with unordered i,j and A the multiset of the m monomial labels. The divergence equation is obtained by symgrad transpose using factorial normalization. Within the larger multiset \(U=A\cup\{i,j\}\), each slot \((i,j)\) gives a column with one in rows i and j, counted twice when i=j. First take the nullspace of this incidence matrix separately for each U. The remaining linear conditions are \(\sum_{ij}(h_a)_{ij}c_{ij,A}=0\), for each a,A. They preserve \(l=\sum_{u\in U}u\bmod5\), so the remaining matrices split further into five independent blocks. For degree two every block has 10 unknowns, 12 conditions, rank 10. For degree three every block has 35 unknowns, 28 conditions, rank 28.

On the cubic block l, evaluation of the ij component at \(\xi(t)\) equals \(t^{l-i-j}\) times its evaluation at \((1,\dots,1)\). In each of the five remaining seven-dimensional solution spaces this one-point evaluation has rank six. Multiply the ij slot by \(t^{i+j}\) and take the five-point invertible Fourier transform; the five independent ranks add to 30. This argument is valid over the field of 101 elements, where all fifth roots exist. Lift to characteristic zero using the block pivots: equivalently the complex fifth-root Fourier calculation uses a reduction of the cyclotomic integer ring at a prime over 101. For a proof directly with real directions, use \(\xi(t)\) with integer \(t\in\{1,95,36,87,84\}\), the five root representatives modulo 101; full rank of evaluation at those real points follows from the same modular minors. Genericity transfers as in the original interpolation criterion. Since there are 175 cubic divergence-free degrees of freedom, the remaining 35 stresses give rank 140 on the 140 normal cubic variables. Likewise there are no quadratic stresses after imposing H. This proves the two symbol rank requirements as well as the five-point interpolation.

The following check uses only integer operations and the Python standard library. Its first nullspaces are on single multisets of at most five labels. Its last stress evaluations are on seven unknowns.

~~~python
from itertools import combinations_with_replacement as cwr
from collections import defaultdict
p=101
pairs=list(cwr(range(5),2))
def kernel(rows,cols):
    rows=[[u%p for u in row] for row in rows]
    piv=[]
    for j in range(cols):
        k=len(piv)
        i=next((z for z in range(k,len(rows)) if rows[z][j]),None)
        if i is None: continue
        rows[k],rows[i]=rows[i],rows[k]
        v=pow(rows[k][j],-1,p);rows[k]=[x*v%p for x in rows[k]]
        for z,row in enumerate(rows):
            if z!=k and row[j]:
                a=row[j];rows[z]=[(x-a*y)%p for x,y in zip(row,rows[k])]
        piv.append(j)
    ans=[]
    for j in range(cols):
        if j in piv: continue
        b=[0]*cols;b[j]=1
        for k,i in enumerate(piv):b[i]=-rows[k][j]%p
        ans.append(b)
    return ans
def test(m):
    mons=list(cwr(range(5),m))
    blocks=defaultdict(list)
    for A in cwr(range(5),m+2):
        slots=[]
        for i,j in pairs:
            a=list(A)
            if i not in a:continue
            a.remove(i)
            if j not in a:continue
            a.remove(j)
            slots.append((i,j,tuple(a)))
        eqs=[[int(i==u)+int(j==u) for i,j,a in slots] for u in set(A)]
        for v in kernel(eqs,len(slots)):
            blocks[sum(A)%5].append(list(zip(slots,v)))
    ans=[]
    for l in range(5):
        B=blocks[l];n=len(B)
        normal={(s,a):[0]*n for s in range(4) for a in mons if (s+sum(a))%5==l}
        at_one={ij:[0]*n for ij in pairs}
        for z,terms in enumerate(B):
            for (i,j,a),coeff in terms:
                s=(i+j)%5
                if s<4:normal[s,a][z]+=coeff*(1+(s+1)*int(i==j))
                at_one[i,j][z]+=coeff
        K=kernel(list(normal.values()),n)
        E=[[sum(a*b for a,b in zip(v,w)) for v in K] for w in at_one.values()]
        er=len(K)-len(kernel(E,len(K)))
        ans.append((len(normal),n,n-len(K),er))
    return ans
print(test(2))
print(test(3))
~~~

## Sharp growth for a small number of independent contractions

Suppose that for every scalar form \(b\notin H\) the cubic scalar contractions of the stresses against b span at least s dimensions, with \(s\le n\). After multiplying by all homogeneous polynomials of degree t, their span has dimension at least
$$
\sum_{i=1}^{s} \dim P_t(n-i+1)
=\binom{n+t}{t+1}-\binom{n-s+t}{t+1},
$$
where \(P_t(d)\) denotes degree-t polynomials in d variables and a binomial with smaller upper index is zero. To see this take distinct leading monomials \(m_1,\ldots,m_s\) of the same degree in a row-reduced basis. For each previous \(m_j\), choose a variable in which its exponent exceeds the exponent in \(m_i\). Multiplying \(m_i\) by any monomial avoiding the chosen variables produces a monomial not divisible by any earlier \(m_j\). At least \(n-i+1\) variables remain. These distinct leading terms prove the estimate. Common quadratic factor times s independent variables attains equality in the multiplication estimate. This sharpness concerns arbitrary polynomial spaces; it asserts no equality for stress contractions constrained by the Gauss geometry.

Consequently, with injective first cubic normal symbol and same-span Gram injectivity as in the preceding note, two curvature derivative layers suffice whenever \(s+ns-\binom{s}{2}>e\). More generally sum the displayed bound for \(t=0,\ldots,k-1\) and compare to the Gauss fiber dimension e, with the intermediate symbol-kernel correction of curvature-positive-dimensional-branches.md when necessary.

## An extra independent contraction after interpolation

Suppose the joint evaluation at t points is onto, and the coefficients of the stresses vanishing at all these points jointly span \(\operatorname{ann} H\). Both conditions are open on the full evaluation-rank stratum. For each \(b\notin H\), pick such points with \(b\notin H+D(\xi_i)\) for every i. The evaluated scalar contractions already have dimension t. Some residual stress pairs with b to a nonzero polynomial whose t evaluations vanish. Hence \(s\ge t+1\) even when interpolation on t+1 full symbol fibers is dimensionally impossible.

For \((n,q)=(6,13)\), the cubic stress dimension is 28, the three-point rank is 24, and the four residual stresses have coefficient span of dimension \(14=\dim\operatorname{ann} H\). To verify the last number at the same witness as curvature-positive-dimensional-branches.md, after forming its cubic stress basis K and list of three evaluation matrices mats, use
~~~python
rank, residual = reduced_kernel(np.vstack(mats))
lifted = np.einsum('jak,ky->jay', K, residual) % 101
assert rank == 24
assert reduced_kernel(lifted.reshape(21,-1))[0] == 14
~~~
The old full-rank lifts make this an exact open characteristic-zero test. Thus \(s\ge4\). The first two layer increments are at least 4 and 18, whose sum exceeds the Gauss fiber dimension 21. The ordinary marked seed order in \((6,13)\) is therefore **at most four**, improving the previous upper bound of five. Order two fails on a real open; this test does not decide between three and four.
