# A positive noncharacteristic four-variable symbol with no cubic symmetrizer

This example determines a limitation of symmetric-hyperbolic-equilibrium-stresses.md. In four real source variables a,b,c,d, take five independent graph Hessian quadrics
\[
 ab,\quad bc+c^2-d^2,\quad ab-b^2+d^2,\quad ad+bc,\quad -a^2+ad+c^2 .
\]
All are trace free and their annihilator contains the positive identity. Restriction to d=0 is injective on their span: the five restrictions span ab,bc,c²,b²,a². Thus ξ=dd is a separating covector (the kernel of quadratic restriction is exactly its multiples). The quadratic ab gives a real characteristic in the covector a direction, so the all-real-direction criterion fails.

The 20 by 20 matrix of linear multiples of these five quadrics has determinant +1. Order the quadratic generators as displayed, the linear multiplier within each generator as a,b,c,d, and the columns by lexicographic nondecreasing triples of variable indices, e.g. aaa,aab,aac,aad,abb,...,ddd. The following standalone exact check needs only Python's standard library.

~~~python
from itertools import combinations_with_replacement
from fractions import Fraction
quadrics = [
    {(0,1):1},
    {(1,2):1,(2,2):1,(3,3):-1},
    {(0,1):1,(1,1):-1,(3,3):1},
    {(0,3):1,(1,2):1},
    {(0,0):-1,(0,3):1,(2,2):1},
]
triples = list(combinations_with_replacement(range(4),3))
matrix = []
for q in quadrics:
    for i in range(4):
        row = [Fraction(0) for _ in triples]
        for pair, value in q.items():
            row[triples.index(tuple(sorted((*pair,i))))] += value
        matrix.append(row)
det = Fraction(1)
for j in range(20):
    k = next(k for k in range(j,20) if matrix[k][j])
    if k != j:
        det = -det
        matrix[k],matrix[j] = matrix[j],matrix[k]
    pivot = matrix[j][j]
    det *= pivot
    for i in range(j+1,20):
        factor = matrix[i][j]/pivot
        for col in range(j,20):
            matrix[i][col] -= factor*matrix[j][col]
assert det == 1
~~~

The transposed multiplication map has zero kernel. Consequently there is no nonzero fully symmetric cubic T with all one-index slices in the five-dimensional stress annihilator. In particular any determined four-column first-order reduction A=B+Σu_k B_k with B_k symmetric annihilators cannot be put in Friedrichs symmetric form at this point by frequency-independent invertible left and right transformations. Indeed its symbol is C(ξ)_jk=Σ_i ξ_i B_k^{ij}. Were R C(ξ) N symmetric for all ξ, then C(ξ) N R^(−t)=R^(−1)[R C(ξ) N]R^(−t) would be symmetric too. The coefficient tensor on the left is also symmetric in its first two slots, hence is a fully symmetric cubic with slices in the annihilator. An invertible time matrix would make it nonzero. This argument does not address frequency-dependent symmetrizers or general underdetermined methods.

These are actual ordinary two-jets of a quadratic graph into target dimension nine. For the constant Hessian graph the constant identity is itself a smooth positive stress. Thus this is a counterexample to the automatic *symmetrizer*, not to existence of a smooth equilibrium stress under a single separating direction. In contrast, the generic two-normal-rank three-dimensional branch is covered by the smooth cubic argument even though every one of its positive pencils has a real characteristic.
