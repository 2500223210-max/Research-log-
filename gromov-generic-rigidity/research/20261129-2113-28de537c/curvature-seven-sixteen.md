# The ordinary three-jet is necessary and sufficient in (7,16)

For a seven-manifold in Euclidean sixteen-space the normal rank is nine. A general ordinary three-jet forces local congruence against every smooth equal-metric partner. On an open set a given ordinary two-jet has a noncongruent polynomial completion pair. Thus the generic ordinary local seed order is exactly three.

## A compressed sampling criterion on weight spaces

Write \(H\subset E=\operatorname{Sym}^2 V^*\) for the normal span. For a degree-three stress \(T\in\mathcal T_H\), write \(C(b)T=\langle b,T\rangle\in P_3\) for the scalar polynomial obtained by contracting with \(b\in E/H\). These are the homogeneous degree-three strain stresses, namely symmetric matrix polynomials perpendicular to H and satisfying \(T(\xi)\xi=0\). The contraction rank is precisely the increase in the cubic strain image from adjoining \(bP_3\), and hence the increase for the attainable first derivatives of curvature. Full joint rank for distinct covectors in an entire rational stress fiber is unnecessary here.

Suppose a witness normal span is stable under an integer-weight one-parameter group, and belongs to the open set of minimum cubic stress dimension. On each nonempty weight space of \(E/H\), choose any basis \(b_1,\ldots,b_t\). Suppose a projection \(L:P_3\to\mathbb R^s\) makes the stacked map
$$
 T\longmapsto\bigl(LC(b_1)T,\ldots,LC(b_t)T\bigr)
$$
surjective for each weight. Then for every nonzero pure-weight class \(b\), \(LC(b)\) is surjective: follow the stacked surjection by the scalar linear combination with the coefficients of b. For mixed-weight classes use only the *unprojected* contraction rank, an invariant of the torus action. Its low-rank locus in projective space is closed and invariant. If nonempty, a torus limit in that projective space would give a nonzero pure-weight class of rank less than s. Consequently every b has unprojected rank at least s. Properness of the relative projective bundle and the minimum-dimension stress assumption then give the same inequality on a nonempty Zariski open of H. No invariance of L is assumed.

## An integer witness with 21 ordinary covectors

Use indices \(0,\ldots,6\) as integer weights of the coordinates, and take the nine real symmetric Hessians with upper-triangular entries
$$
(h_d)_{ij}=\mathbf1_{i+j=d}\,[1+(i+1)(j+2)(d+1)],\qquad 2\le d\le10,\quad i\le j.
$$
Take L to be ordinary scalar evaluations at the 21 covectors
$$
 \xi_{ab}=(1,\ldots,1)+e_a+2e_b,\qquad 0\le a<b\le6.
$$
The quadratic stresses are zero, so the Gauss derivative is onto. There are 126 cubic stresses, the dimension lower bound from \(28\dim P_3-7\dim P_4-9\dim P_3=126\). The thirteen successive weight-space dimensions of \(E/H\) are \(1,1,1,1,2,2,3,2,2,1,1,1,1\); the thirteen compressed ranks are respectively \(21,21,21,21,42,42,63,42,42,21,21,21,21\). The certificate below uses the prime 101. Since both stress nullities attain their universal lower bounds modulo 101, bases lift over the local rationals at 101 by unit pivot minors. The full row ranks lift immediately. All the covectors, normal forms and weight decompositions are defined over the integers.

The general Gauss fiber of rank-at-most-nine marked Grams has dimension \(9\cdot28-\binom{9}{2}-196=20\). For a fixed competing Gram whose span K is not contained in H, select \(b\in K\setminus H\). The joint derivative image now has rank at least 21 greater than the first individual image; the latter rank is maximal. Thus this competitor imposes at least 21 independent conditions on the first normal cubic, even if it is singular. A semialgebraic union over at most 20 dimensions of real PSD Grams still misses a general first cubic. Real Gram factorizations on finite rank/pivot charts suffice, since orthogonal changes of normal basis preserve each attainable image.

For a general H, Grams supported on H are distinguished by Gauss. Indeed one witness takes nine coordinate edges of a bipartite graph on seven vertices. Its annihilator contains all squares and at least one edge among each four distinct indices, so multiplying that annihilator by the quadratic space covers all quartics. This precludes nonzero fully symmetric Gram differences supported in H. Intersect this open condition with the stress and Gauss rank opens. The three-jet conclusion then follows from Gauss–Codazzi and the five-slot alignment argument on the good neighborhood. For the two-jet lower bound the real submersion on smooth positive rank-nine Grams supplies a genuine local 20-dimensional Gauss fiber, and the explicit polynomial matching of cubic-realization-of-gauss-pairs.md realizes any two distinct members as equal-metric germs. No preassigned entire analytic first endpoint is required.

## Reproduction without random sampling

A dual coefficient is indexed by an unordered pair \((i,j)\) and a monomial multiset A. First group by the full multiset \(U=\{i,j\}\cup A\). In ordinary polynomial stress coefficients the divergence equation on this U has the incidence matrix of the allowable pairs, with the loop ii counted twice. The normal contraction equations then preserve the integer weight sum of U. The code returns bases of nullspaces as lists of columns; the 21 evaluations of each contracted cubic are explicit in the last loop.

~~~python
from itertools import combinations_with_replacement as cwr
from collections import defaultdict
p=101
pairs=list(cwr(range(7),2))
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
    mons=list(cwr(range(7),m))
    blocks=defaultdict(list)
    for A in cwr(range(7),m+2):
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
            blocks[sum(A)].append(list(zip(slots,v)))
    allst=[]
    for l in sorted(blocks):
        B=blocks[l];n=len(B)
        normal={(s,a):[0]*n for s in range(2,11) for a in mons if s+sum(a)==l}
        at_one={ij:[0]*n for ij in pairs}
        for z,terms in enumerate(B):
            for (i,j,a),coeff in terms:
                s=i+j
                if s in range(2,11):normal[s,a][z]+=coeff*(1+(i+1)*(j+2)*(s+1))
                at_one[i,j][z]+=coeff
        K=kernel(list(normal.values()),n)
        for v in K:
            stress={}
            for col,terms in zip(v,B):
                for entry,c in terms:stress[entry]=(stress.get(entry,0)+col*c)%p
            allst.append(stress)
    return allst

from itertools import combinations
stresses=test(3)
assert len(test(2))==0 and len(stresses)==126
monomials=list(cwr(range(7),3))
points=[[1+int(i==a)+2*int(i==b) for i in range(7)]
        for a,b in combinations(range(7),2)]
values=[[point[a]*point[b]*point[c] for a,b,c in monomials] for point in points]
ranks=[]
for weight in range(13):
    pairs_w=[ij for ij in pairs if sum(ij)==weight]
    if 2<=weight<=10:
        pairs_w=pairs_w[:-1]
    matrix=[]
    for i,j in pairs_w:
        coeffs=[[T.get((i,j,a),0) for a in monomials] for T in stresses]
        for value in values:
            matrix.append([sum(x*y for x,y in zip(value,c)) % 101 for c in coeffs])
    rank=len(stresses)-len(kernel(matrix,len(stresses)))
    assert rank==len(matrix)
    ranks.append(rank)
print(ranks)

~~~
