# Hypersurface thresholds and classification of the Gauss-level one-order gap

Let $n\ge3$, $q=n+r<\binom{n+1}{2}=p$, and $r>0$. Let $K$ be the first ordinary metric order at which the jet map fails to be generically submersive. Here $s_{\rm fin}$ and $s_{\rm Gram}$ mean the first orders at which the general real fiber has finitely many marked normal Hessian planes and ordinary two-frame Grams, respectively. Finite allows multiple positive branches.

| Dimensions | $s_{\rm fin}$ | $s_{\rm Gram}$ | $K$ |
|---|---:|---:|---:|
| $q=n+1$, $n=3$ | 2 | 2 | 3 |
| $q=n+1$, $n\ge4$ | 2 | 2 | 2 |
| $(n,q)=(7,15)$ | 2 | 2 | 3 |

The two rows with $K=3$ exhaust all possibilities for $s_{\rm Gram}=2=K-1$ in the stated class. This does not classify later gaps beginning at $s_{\rm Gram}\ge3$.

## Elementary jet reduction

At a regular point fix the first tangent frame by an ambient rotation. The first-kind Christoffel symbols prescribe exactly the tangential Hessian components and impose no condition on the normal Hessian. Thus the metric is unconstrained through order one, and neither Gram nor its normal plane is generically finite there. At order two the only obstruction to matching the complete metric is Gauss. Indeed the highest tangential cubic supplies the whole symmetrized-gradient summand of degree two; the homogeneous Saint-Venant quotient is the algebraic curvature space, of dimension
$$
c_0=p\binom{n+1}{2}-n\binom{n+2}{3}
=\frac{n^2(n^2-1)}{12}.
$$
Equivalently a positive rank-$r$ normal Gram $A$ on $S^2V$ maps linearly to its alternating Gauss tensor, with kernel the fully symmetric fourth tensors. Consequently full submersion of the Gauss projection on the rank-$r$ stratum is equivalent to generic submersion of the full second metric map. Generic finiteness of this same Gauss fiber is equivalent to finite marked ordinary two-Grams, as the remaining tangent pairings are already known. If the differential of the algebraic Gauss map has full source rank generically, its general complex fibers are zero-dimensional and therefore finite; this also bounds the real positive candidates. Conversely a positive-dimensional differential kernel at a real generic point in that stratum integrates to positive-dimensional local fibers by constant rank.

## Hypersurfaces

For one normal component $h$, the curvature tensor is exactly $\Lambda^2 h$ as a map on two-vectors, in the usual Gauss convention. For nonsingular $h$, any competing $k$ giving the same curvature must also be nonsingular, and $(\Lambda^2 h)^{-1}\Lambda^2 k=\mathrm{Id}$. The automorphism $h^{-1}k$ therefore fixes every two-plane. For $n\ge3$ every line is an intersection of two-planes, so this automorphism is scalar, and its square equals one. Thus $k=\pm h$ and the plane and positive Gram are actually unique. The infinitesimal version is injective as well: if $v\wedge Aw+Av\wedge w=0$ for all $v,w$, projecting modulo their two-plane gives preservation of every two-plane, hence scalarity, and the scalar equation forces $A=0$. The Gauss map has rank $p$.

For $n\ge4$ one has $p<c_0$, giving $K=2$. For $n=3$, $p=c_0=6$ and Gauss is submersive on nonsingular real forms. At a given general two-metric jet its $h$ has only the two sign choices. At degree three of the metric the tangential quartic absorbs the symmetrized-gradient summand, leaving
$$
p\binom{n+2}{3}-n\binom{n+3}{4}
$$
intrinsic free slots, namely 15 when $n=3$. The only freely variable new normal coefficients are the 10 symmetric cubic slots of the normal component. The earlier tangential cubic has already been fixed once $h$ and the metric two-jet are fixed, because homogeneous symmetrized gradient in that degree is injective. The three-metric jet therefore cannot be submersive, proving $K=3$.

## A second positive example, independently of the real fold

If $s_{\rm Gram}=2$ and $K>2$, the dimension of the positive rank-$r$ Gram stratum must exactly equal $c_0$. The stratum has dimension $rp-\binom r2$, using full row frames modulo the orthogonal group. Put $m=p-r$. The equality simplifies to
$$
\binom{m+1}{2}=\binom{n+3}{4}.
$$
The example $n=7,m=20,r=8$ satisfies it. Dimensions alone do not imply a nonsingular Gauss differential. At a rank-eight Gram with kernel $I$, its tangent space consists of symmetric bilinear matrices vanishing on $I\times I$. Thus the Gauss restriction has zero differential kernel if products $I^2$ span $S^4 V$, since possible Gauss-invisible tangent tensors are exactly the four-symmetric tensors annihilating these products. Below is an independent full-rank witness; it needs no classification of flat bilinear forms and no fold construction.

Take seven variables, quadratic monomials indexed by their weakly increasing pairs in lexicographic order, and twenty quadrics with their coefficients given sequentially by Python Random(19).randrange(101). In the same monomial and pair ordering the determinant of the 210 by 210 matrix of products modulo 101 is **41**. Reproduction in plain Python:

~~~python
from itertools import combinations_with_replacement as C
from random import Random

rng = Random(19)
pairs = list(C(range(7), 2))
quartics = {s: i for i, s in enumerate(C(range(7), 4))}
index = [[quartics[tuple(sorted(a+b))] for b in pairs] for a in pairs]
q = [[rng.randrange(101) for _ in pairs] for _ in range(20)]
matrix = []
for i, j in C(range(20), 2):
    row = [0]*210
    for a in range(28):
        for b in range(28):
            row[index[a][b]] += q[i][a]*q[j][b]
    matrix.append([x % 101 for x in row])
det = 1
for j in range(210):
    i = next(i for i in range(j, 210) if matrix[i][j])
    if i != j:
        matrix[i], matrix[j] = matrix[j], matrix[i]
        det = -det
    pivot = matrix[j][j]
    det = det*pivot % 101
    inv = pow(pivot, -1, 101)
    for k in range(j+1, 210):
        factor = matrix[k][j]*inv % 101
        if factor:
            for l in range(j, 210):
                matrix[k][l] = (matrix[k][l]-factor*matrix[j][l]) % 101
assert det == 41
~~~

The integer span therefore gives a real $I$ with nonsingular differential (the twenty generators are automatically independent). Any positive rank-eight Gram with this kernel works. Domain and target dimensions equal 196, so the real image contains an open set, and the generic fiber is finite. The same is true of the normal-plane image. At order three the intrinsic new metric slots number $28\cdot84-7\cdot210=882$, but the eight symmetric normal cubics supply only $8\cdot84=672$. As in the hypersurface calculation, fixed lower positive data have only finitely many normal Hessian lists after quotienting normal frame rotations. Hence $K=3$ and both finiteness orders equal two. This calculation does not require proving a unique real Gram.

For the completeness of the dimension candidates, the preceding binomial Diophantine equation is precisely de Weger's Theorem 1, with solutions $(m+1,n+3)=(2,4),(6,6),(21,10)$. The first is outside the source range. This arithmetic theorem is used solely to exclude further pairs; both positive examples were proved independently above. B. M. M. de Weger, *A Binomial Diophantine Equation*, Quarterly Journal of Mathematics 47 (1996), 221–231, Theorem 1. https://math.deweger.net/papers/%5B19%5DdW-BinomDio-QuJMathOxf%5B1996%5D.pdf
