# One curvature derivative separates a positive-dimensional Gauss fiber by independent symbol evaluations

At a marked point write \(p=n(n+1)/2\), \(r=q-n\), \(P_j\) for scalar homogeneous degree-\(j\) source polynomials, and \(H\subset E=\operatorname{Sym}^2V^*\) for the span of the first normal forms. For \(\xi\in V^*\) put \(D(\xi)=\xi\odot V^*\). Assume a general H has \(H\cap D(\xi)=0\) at general \(\xi\), and \(\bigcap_{\rm gen\,\xi}(H+D(\xi))=H\). These are the usual subcritical rational-pencil conditions of pointwise-full-symbol.md, also obtained for smaller r by intersection of general maximal-target extensions. Assume further that Gram tensors supported in \(H\) are distinguished by Gauss projection, and that the fiber dimension of the rank-at-most-r marked Gram Gauss map at a general first form is at most e. All these statements may be checked over the complex numbers with the bilinear convention.

Use the annihilator \(\mathcal T_H\) of the degree-three strain image
$$
D_3+H P_3,\qquad D_3=\operatorname{sym}d(V^*\otimes P_4).
$$
With factorial dual monomials, its elements are degree-three symmetric matrix polynomials \(T(\xi)\) satisfying \(T(\xi)\xi=0\) and \(T(\xi)\perp H\). Assume that for a general tuple of \(s=e+1\) covectors the joint evaluation
$$
\mathcal T_H\longrightarrow\bigoplus_{i=1}^{s}(H+D(\xi_i))^\perp
$$
is surjective. Then on a nonempty real Zariski open of ordinary three-jets, the pair \(R,\nabla R\) determines the normal Gram against every real Euclidean competitor.

Indeed, fix any competing normal span K not contained in H and choose \(b\in K\setminus H\). For this b choose the s directions satisfying both the surjectivity condition and \(b\notin H+D(\xi_i)\) for each i. These are intersections of nonempty open conditions. Evaluating \(\langle T,b\rangle\) independently at those directions now gives all s scalar values. Consequently adjoining the summand \(bP_3\) to the first strain image increases its rank by at least s, by duality for multiplication by a constant matrix. To pass from strains to \(\nabla R\), take the constant-coefficient linearized Riemann operator on degree-three symmetric metric tensors. Its kernel is precisely \(D_3\), by integrating the closed linearized Christoffel symbols twice. On \(u h_a\) it is a fixed factor times \(\operatorname{Hess}(u)\wedge h_a\), exactly the first Gauss derivative variation. This identifies the increment with that of the joint attainable \(\nabla R\)-space of h and k. The first individual image has maximum possible rank by genericity. For fixed k, the codimension in the first unrestricted normal cubics imposed by matching any comparator cubic is the dimension of the joint image minus the dimension of the comparator image. This is at least s, even for a singular comparator. At a given Gram the choice of normal orthogonal frame does not change its attainable derivative space. In the real Euclidean case a deficient-rank representation likewise has its normal derivative image determined by its Gram since all Gram factorizations differ by a normal isometry.

For dimension counting one may restrict to the real semialgebraic Gram fibers with positive semidefinite matrices (their real dimension is at most the stated complex dimension e). A canonical factor can be chosen semialgebraically on the finitely many rank and pivot charts, for example by Cholesky factorization and padding zero rows. This avoids treating nonspanning complex isotropic normal representations as ordinary real Gram factorizations. Union over the e-dimensional family therefore still misses a dense Zariski open of first cubics, with dimension loss at least one; the same relative dimension estimate applies over general first Hessians. If \(K\subset H\), the Gram-injectivity condition already forces equality. For all remaining branches the conclusion follows. The unrestricted cubics are genuine marked data by graph coordinates, and the open condition persists on a neighborhood of a smooth realization. Smooth alignment of the full ordinary two-frame followed by the five-slot argument gives one local ambient motion.

## Two exact positive-dimensional cases

| n | r | q | Gauss fiber e | degree-two strain rank | degree-three strain rank | joint evaluation rank |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 4 | 9 | 4 | 225 of 225 rows | 490 of 490 columns | 30 of 30 |
| 6 | 6 | 12 | 6 | 441 of 441 rows | 1092 of 1092 columns | 63 of 63 |

Here degree two surjectivity makes the ordinary Gauss projection dominant because the quotient by homogeneous symgrad is the space of algebraic curvature tensors. In each row \(e=rp-r(r-1)/2-n^2(n^2-1)/12\). The source rank-r Gram point is smooth and the real derivative is surjective on a general real open. Hence there are nearby inequivalent positive Gram matrices with exactly the same Gauss curvature. The cubic realization theorem gives actual noncongruent local polynomial partners realizing the two prescribed second jets. This shows that the least generic ordinary seed order in both rows is **three**, under the unrestricted smooth-partner quantifier. In both rows Gram-injectivity on H can be witnessed by choosing r coordinate mixed quadrics from a bipartite graph. Its annihilator J contains every square and at least one edge of any set of four distinct indices. Therefore \(J\cdot P_2=P_4\), which rules out nonzero fully symmetric Gram differences supported on H. This condition is open.

The following modular computation uses the elementary reduced_kernel routine in curvature_finite48.py, returning (rank, nullspace matrix); run from this directory. Output records degree-two rank, degree-three rank, and the joint rank. The full-row and full-column ranks displayed above give characteristic-zero upper bounds attained modulo 101. In particular the computed degree-three left-kernel basis lifts rationally with denominators prime to 101. For generic H each evaluation space has dimension \(p-r-n\) at general directions. One may intersect the nonempty modular-minor open for the joint rank with that separate generic open; at the common points the rank lower bound is exactly full target dimension. Thus a computation at a special singular direction cannot artificially supply the asserted general interpolation.

~~~python
import itertools
import math
import numpy as np
from curvature_finite48 import reduced_kernel

def verify(n,r,s):
    prime = 101
    pairs = list(itertools.combinations_with_replacement(range(n),2))
    rng = np.random.default_rng(2)
    h = rng.integers(0, prime, size=(r,len(pairs)))
    def monomials(degree):
        return [a for a in itertools.product(range(degree+1), repeat=n)
                if sum(a)==degree]
    ranks = []
    for degree in (2,3):
        mon = monomials(degree)
        next_mon = monomials(degree+1)
        index = {a:j for j,a in enumerate(next_mon)}
        A = np.zeros((len(pairs)*len(mon), n*len(next_mon)+r*len(mon)),dtype=int)
        for ij,(i,j) in enumerate(pairs):
            for z,a in enumerate(mon):
                row = ij*len(mon)+z
                for u,w in ((i,j),(j,i)):
                    t=list(a)
                    t[u]+=1
                    A[row,w*len(next_mon)+index[tuple(t)]]+=t[u]
                for k in range(r):
                    A[row,n*len(next_mon)+k*len(mon)+z]=h[k,ij]
        rank,K = reduced_kernel(A.T)
        ranks.append(rank)
    K=K.reshape(len(pairs),len(mon),-1)
    mats=[]
    for xi in rng.integers(0,prime,size=(s,n)):
        weights=[math.prod(pow(int(u),i,prime) for u,i in zip(xi,a)) *
                 pow(math.prod(math.factorial(i) for i in a),-1,prime) % prime
                 for a in mon]
        mats.append(np.einsum('a,jak->jk',weights,K) % prime)
    ranks.append(reduced_kernel(np.vstack(mats))[0])
    return ranks

assert verify(5,4,5)==[225,490,30]
assert verify(6,6,7)==[441,1092,63]
~~~

## Several derivatives and a dimension bound without comparison regularity

Suppose the first homogeneous cubic normal symbol is injective after quotienting by symgrad: the only cubic normal tuple u for which \(\sum h_a\wedge\operatorname{Hess}u_a=0\) is zero. Suppose the cubic stresses supply at least s independent polynomial scalar contractions against each \(b\notin H\), for example by s-point interpolation as above. Then derivatives \(R,\nabla R,\ldots,\operatorname{sym}\nabla^k R\) generically eliminate all noncontained branches as soon as
$$
 k(s-1)+\binom{n+k-1}{n}>e.
$$
As before, same-span Gram injectivity finishes the recovery. The condition for s=1 requires only that the coefficient rows of the cubic stresses span \(\operatorname{ann}H\).

Indeed let \(m=\ell+2\), \(1\le\ell\le k\). At the marked point the dependence of \(\operatorname{sym}\nabla^\ell R\) on new normal graph polynomials \(u_a\in P_m\) is affine with linear part \(\sum h_a\wedge\operatorname{Hess}u_a\); the result is a curvature-valued homogeneous polynomial in the derivative directions, with polarization giving the symmetric tensor. This follows by differentiating Gauss: only differentiating a single h all \(\ell\) times can introduce \(m\)-th derivatives of the map. In a tangent graph with horizontal identity and zero slope the leading normal projections and conversions to tangent and normal covariant derivatives are identity, and connection corrections use lower history. Separate graph charts are permitted at the two ends, since the marked covariant tensors depend only on the common tangent-frame identification. This symbol is injective at every order \(m\ge3\) on the first endpoint: if an \(m\)-tuple polynomial is killed, all its derivatives of order \(m-3\) are killed cubic tuples, hence vanish. The new first layer thus has rank \(r\dim P_m\).

Multiply each of s independent scalar polynomial contractions by all \(P_{\ell-1}\), using their corresponding degree-m lifted stresses. The resulting scalar space has dimension at least \(\delta_\ell=s+\dim P_{\ell-1}-1\). In fact choose leading monomials in row-reduced bases for the two spaces and order them by one multiplicative monomial order. Products along a monotone chain from the two smallest to the two largest give this many distinct leading monomials. Therefore adding any one fixed \(b\in K\setminus H\) raises the joint symbol rank by at least \(\delta_\ell\). At each compatible lower history the next pair of normal layers is cut by affine equations of rank at least \(r\dim P_m+\delta_\ell\). The added comparator variables cost at most \(r\dim P_m\). Consequently the paired incidence dimension relative to the first jet starts at most e over the Gauss fiber and drops by at least \(\delta_\ell\) at each stage. This bound permits free or singular symbols at the comparator and uses no smoothness of the lower matched history. Summation and projection prove the criterion. It does not give a bound depending on e alone without the stated symbol and same-span hypotheses.

Two further runs of exactly the preceding arithmetic test give
~~~
verify(6,7,3) = [441,1148,24]
verify(7,9,8) = [784,2226,96]
~~~
In each case the second-layer strain map is onto and the third-layer strain map is injective; the evaluation targets are respectively \(3(21-7-6)=24\) and \(8(28-9-7)=96\). The generic Gram fibers have respective dimensions 21 and 20. The bipartite-edge witness still gives same-span Gram injectivity. For \((n,q)=(6,13)\), take s=3 and k=3 to obtain \(6+\binom{8}{6}=34>21\). For \((7,16)\), take s=8 and k=2 to obtain \(14+\binom{8}{7}=22>20\). The actual local seed orders in these cases are consequently at most five and four respectively, and exceed two by the positive-dimensional Gauss fiber. Sharpness of these two upper bounds is open in this note. The single derivative comparison and subsequent incidence argument refine the broader high-order incidence construction in curvature-jets.md through evaluation interpolation and explicit subtraction of the first-end symbol kernel.

The more general count allows a first-symbol kernel of dimension \(\kappa_\ell\) at each layer. The intermediate relative cost is at most \(\kappa_\ell-\delta_\ell\), since the joint rank is at least \(r\dim P_{\ell+2}-\kappa_\ell+\delta_\ell\). In the last layer count the allowable *first* additions directly over each fixed history: their codimension is joint rank minus comparator rank, hence at least \(\delta_k\) since the first rank is maximal. Thus it suffices that \(\sum_{\ell=1}^k\delta_\ell>e+\sum_{\ell<k}\kappa_\ell\). In (3,5) the ordinary homogeneous maximal-minor computation in curvature-three.md gives \(\kappa_\ell=6\) for \(\ell\ge1\); the single cubic stress gives at least \(\delta_\ell=\dim P_{\ell-1}\). This criterion already recovers the order-seven upper bound at k=5, since 35>5+24. The order-six negative assertion there is independent of this count.

A third exact one-derivative case is \((n,r,q)=(8,11,19)\). Running \(\texttt{verify(8,11,6)}\) gives \([1296,3960,102]\). The degree-two map is onto 1296 rows, the degree-three map is injective on 3960 columns, and the six evaluations are jointly onto their \(6(36-11-8)=102\) dimensions. The ordinary Gauss fiber dimension is \(36\cdot11-55-336=5\); eleven edges fit in the bipartite Gram witness. Thus order three is necessary and sufficient for a generic marked ordinary seed. This case and (3,5) have the *same* initial Gauss fiber dimension five and different exact ordinary seed orders, three and seven respectively. The initial dimension alone does not determine the least number of derivatives.
