# Direct bad-pair count in translation-reduced ordinary jets

For \(n\ge3,\ n<q<p=n(n+1)/2\), put \(s=n^2-1,\ B_s=\binom{n+s}{n},\ a_{s+1}=\binom{n+s}{n-1}\). Work at one source point in fixed ordinary coordinates. Let \(X_k\) be q-valued Taylor polynomials of degrees one through k (the constant term is discarded), and let \(Y_s\) consist of all symmetric metric coefficients of degrees zero through s. Thus \(\dim X_s=q(B_s-1)\). Write \(\Phi_s:X_{s+1}\to Y_s\) for the metric jet map. In the pure degree-s output define the **fixed** subspace
$$
 D=\operatorname{sym}d(P_{s+1}\otimes V^*).
$$
Here \(P_i\) denotes homogeneous source polynomials of degree i. In particular \(\dim D\le n a_{s+1}\); equality holds since a homogeneous Killing field of degree greater than one has zero Hessian and vanishes. Only the upper bound is needed.

Changing the \((s+1)\)-st layer by Z changes the degree-s metric by \(2\operatorname{sym}d((dF(0))^{\mathsf T}Z)\) and changes nothing below it. Thus modulo D the polynomial descends to \(\Psi_s:X_s\to Y_s/D\) on **all** jets, including nonimmersive ones. Deleting independent constant input coordinates on each endpoint also leaves the images of all these differentials unchanged.

## The differential bound precedes any matching

Fix a first jet F in the immersion and direction-separation portion of the ordinary jet chart. Suppose the ordinary joined first-and-second coordinate row space \(E_G\) of an arbitrary other jet is not contained in \(E_F\). In graph coordinates frozen at F the first row space is \(V^*\oplus H\). Pick a component u of G whose marked Hessian \(b\notin H\). There are a covector \(\xi_0\) and a constant linear projection \(\pi:\operatorname{Sym}^2V^*\to\mathbb R^{q+1}\) injective on \(D(\xi_0)\oplus H\oplus\mathbb R b\). For this paragraph \(D(\xi_0)=\xi_0\odot V^*\) is an order-one space at the marked point and is distinct from the fixed pure degree-s subspace D.

For arbitrary lifts to \(X_{s+1}\), the differential image of the raw difference \((F,G)\mapsto\Phi_s(F)-\Phi_s(G)\) contains all ordinary s-jets of the paired strain \(\operatorname{sym}dv+\sum c_a\operatorname{Hess}F^a+c_0\operatorname{Hess}u\). Indeed separately vary the indicated ambient coordinates and absorb each differentiated scalar multiplier into the freely available first-end tangential variations. Smooth extensions through one additional order can be used when writing the auxiliary variation formulas; subsequently retaining their \((s+1)\)-jets suffices, since the original Jacobian uses only those inputs. Any constant term of such constructed variations is dropped. The leading-row lemma in 0026/leading-row-replacement.md supplies surjectivity onto the \(\pi\)-projected output, by its full symbol at the single direction \(\xi_0\). Therefore the *raw* differential rank is at least \((q+1)B_s\). Neither equal metric values nor any genericity of G enters the differential calculation. The projection \(\pi\) used here is fixed while differentiating at this pair; it is not the quotient map defining \(\Psi_s\).

Changing source coordinates simultaneously at the two endpoints uses a fixed diffeomorphism jet during this rank test and gives invertible maps on raw input and raw tensor output jets. A difference concentrated in metric degree s transforms only by the first source derivative, so D is preserved by the ordinary covector change of basis. In particular one may transport the raw rank bound to the original coordinates before applying the common, fixed quotient by D. Full rank is needed only over ordinary coordinate charts. In quotient coordinates no choice of an \((s+1)\)-st source-coordinate layer is necessary: altering it for a fixed s-jet of coordinate change affects the pulled-back metric only by a pure symmetrized gradient at the top, since its degree-zero marked metric is constant in that term.

The quotient of a linear image loses at most \(\dim D\). Since the raw quotient factors exactly through the two ordinary truncations and their differentials are onto, the resulting difference \(\Psi_s(F)-\Psi_s(G)\) has rank at least
$$
 K=(q+1)B_s-n a_{s+1}
$$
at every pair under discussion, including arbitrarily distant and singular second endpoints. No lift matching the first raw metric is needed.

## Dimension and the \(C^s\) interface

For the bad semialgebraic pairs impose \(\Psi_s(F)=\Psi_s(G)\) as well as the noncontainment and first regularity conditions. At each such pair, K output components are locally independent. The zero set of those components is a smooth manifold of codimension K locally containing the bad set, by the ordinary implicit function theorem. The bad incidence thus has real dimension at most \(2\dim X_s-K\); projection cannot increase semialgebraic dimension. Its first-end image closure in \(X_s\) has codimension at least
$$
 K-\dim X_s=B_s-n a_{s+1}+q=q>n,
$$
where \(n a_{s+1}/B_s=n^2/(s+1)=1\). Reintroducing the discarded independent first-end value leaves the codimension unchanged. This counts directly on ordinary s-jets and does not subtract a lower bound for the dimension of a nonempty fiber. Separate lower-order first-end exceptional loci can be avoided as in the full proof.

For \(F\in C^s\) its metric need only belong to \(C^{s-1}\). Nevertheless the class modulo D of its order-s metric derivatives is canonically the continuous polynomial in \(j^sF\) furnished by \(\Psi_s\). In a fixed chart apply the constant quotient to the symmetric s-th distributional derivatives with the same factorial convention as for Taylor jets. For smooth approximants the asserted identity is the polynomial construction above. Local \(C^s\) convergence gives uniform convergence of that polynomial on compact sets and distributional convergence of the differentiated metrics. Thus the identity holds as distributions and the quotient has the stated continuous representative. Equality of actual metrics implies equality of these quotient values at every source point, not just almost everywhere. This observation does not approximate two equal-metric maps by an exactly equal-metric smooth pair.
