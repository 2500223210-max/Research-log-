# Stabilizing a full-rank Gauss stress by one source and one normal dimension

Author derivation, pending independent review. Same basic stabilization was found independently within the team (globalalt-stress.md). Base 3384830. Let V have real dimension n≥5, E=Sym²V*, p=dim E, and let H⊂E denote an r-dimensional space of normal quadratic forms at a marked point. The desired two algebraic conditions on J=H^⊥⊂Sym²V, dim J=j=p−r, are

1. products of pairs of elements of J span Sym⁴V;
2. the multiplication kernel in Sym²J contains a nondegenerate symmetric matrix in a basis of J.

Both conditions are on Zariski-open sets once a witness with surjective multiplication is provided: fix pivot columns of multiplication, fix free coordinates of the relation vector at the witness, solve on the pivot columns in a neighborhood, and keep its matrix determinant nonzero. Thus a single real witness implies the generic statement. We show how to pass from (n,r) to (n+1,r+1) under simple auxiliary conditions.

**Two generic auxiliary tests.** For a general J and a general hyperplane J₀=ker c in J (where c≠0 is a linear functional), J₀·V=Sym³V whenever r+1≤floor(n²/4). To witness this take as J₀ the monomial quadrics omitting r+1 edges of a triangle-free graph, retaining all squares. Any cubic containing a repeated variable has a square factor; a squarefree triple contains some retained edge since the omitted graph has no triangle. The complete balanced bipartite graph has floor(n²/4) edges. Taking any subset of these edges proves the assertion, and any augmentation to a j-plane gives a suitable flag J₀⊂J. Surjectivity is the nonvanishing of a minor. In a free ordered basis coordinate chart for J and dual coordinates for c, one nonzero coefficient of that minor as a polynomial in c gives a dense-open set of J for which the test holds for generic c. The witness need not be the same J as for the stress. A forest would suffice in a narrower range but is unnecessary.

For generic J with j≥3, the determinant D(w) of the symmetric matrix of the quadric Q_w=Σ w_a Q_a in a basis of J has no irreducible quadratic factor (over C). One convenient stronger open condition is irreducibility on some ternary plane in J. Indeed include the three symmetric matrices I, diag(−a_i) for distinct real a_i, and the all-ones rank-one matrix. The ternary pencil has determinant
[
 P(X,Y)+Z Q(X,Y),quad P=\prod_i(X-a_iY),quad Q=\sum_i\prod_{k\ne i}(X-a_kY).
]
The binary polynomials P and Q are coprime by distinctness, so this polynomial is irreducible over C by its degree one in Z. For homogeneous ternary degree n forms, reducibility is closed: for each factor-degree split take the projective multiplication map from the two projective coefficient spaces; its image is closed. Thus one can take the three basis vectors generically and extend to a generic frame of J. A factorization with a quadratic factor upstairs would restrict to one on the ternary plane, since a homogeneous positive-degree factor restricting nontrivially has the same positive degree, and an identically zero restriction would make the determinant restriction zero. This test is independent of the chosen basis.

**Stabilization.** Select a generic real J with conditions 1 and 2, the two auxiliary properties, and multiplication kernel dimension at least two. Choose a nondegenerate relation S₀ in the kernel and a second relation R independent of it. In coefficient coordinates a relation S is normalized by Σ S_ab Q_a Q_b=0. The real S₀ is indefinite: the nonzero evaluation vectors (Q_a(x)) lie on its real null cone. Its quadratic polynomial is irreducible since j≥3 and S₀ has full rank. Its real null cone is Zariski dense in the complex cone by projection from a nonsingular real isotropic point (equivalently the real smooth points form a real open set of the full geometric dimension). Hence one can select a real c with

    cᵗS₀c=0,      cᵗR c≠0,      D(S₀c)≠0.

Indeed the second quadratic is not a multiple of the first, and the last polynomial is not divisible by it by the determinant test and invertibility of S₀. Define the symmetric relation

    S(c)=(cᵗR c)S₀−(cᵗS₀ c)R .

For all c one has cᵗ S(c)c=0. At the exhibited c its determinant and D(S(c)c) are both nonzero. Therefore both polynomials are nonzero for a generic real c; simultaneously enforce cᵗR c≠0 and (ker c)·V=Sym³V by the first auxiliary test.

In one new variable z put
[
 J'=\operatorname{span}\{\widetilde Q_a=Q_a+c_a z^2, z x_1,\ldots,zx_n\}.
]
Its dimension j+n is exactly dim Sym²(R^(n+1))−(r+1). Odd-in-z quartics are z·Sym³V and z³V. Products of zx_i with the ker c combinations give z·Sym³V; one element with c≠0 now gives z³V modulo the covered subspace. Even quartics z²Sym²V are covered by (zx_i)(zx_j). Modulo them the remaining products give all Sym⁴V and z⁴: the old relation R has zero old quartic and z⁴ coefficient cᵗR c≠0, while old products span Sym⁴V. This proves condition 1 for J'.

Let D_mat(w) be the symmetric n×n matrix with xᵗD_mat(w)x=Q_w(x). Then
[
     \begin{pmatrix} S(c)&0\\0&-2D_{\rm mat}(S(c)c)\end{pmatrix}
]
is a relation on the listed basis of J'. Its z⁰ coefficient is the old relation, its z² coefficient is 2Q_{S(c)c}−2Q_{S(c)c}=0, and its z⁴ coefficient is cᵗS(c)c=0. Both blocks are nonsingular by construction, proving condition 2.

**Infinite families.** The n=5,r=3 row of jacobian-gauss-certificate.md has eight independent multiplication relations before choosing S₀,R. The hypothesis r+1≤floor(n²/4) holds thereafter along r=n−2. The odd-products block alone at the next step has kernel dimension nj−binom(n+2,3)−n. It is at least two at the starting row and at every later row: j−1−(n+1)(n+2)/6 increases by (2n−2)/3 when j increases by n and n by one. The stabilization therefore proves both conditions in every n≥5, r=n−2. More generally every certified row (n₀,r₀) with ≥2 independent relations, r₀+1≤floor(n₀²/4), and n₀(j₀−1)−binom(n₀+2,3)≥2 gives the infinite ray r=r₀+(n−n₀), n≥n₀. The bipartite edge bound increases by at least one each step.

**Why critical partners do not escape the stress.** In this paragraph identify the dual of the curvature space with kernel of total symmetrization Sym²(E*)→Sym⁴V, so a curvature functional is represented by a symmetric bilinear form on E (equivalent conventions multiply by an invertible universal constant). For h=(h_a) the Gauss map is the alternating projection of Σ h_a⊗h_a. The annihilator of its derivative at h consists precisely of the curvature stresses killing every h_a, namely ker[Sym²J→Sym⁴V]. The irreducible algebraic closure Y of the curvature image has, at generic h and y=Gauss(h), tangent T_yY equal to the image of dGauss_h (generic rank in characteristic zero). Therefore every stress there is a genuine conormal of Y, and kills dGauss_k for *any* k mapping to y, even if dGauss_k has deficient rank. A nonsingular stress on J has radical in E exactly H, so each k_a belongs to H. Equivalently choose a transcendence basis out of the curvature-output coordinates, use separable minimal polynomial relations for each remaining coordinate, and impose nonvanishing of leading derivative and a transcendence-basis Jacobian minor; those conormals then span the desired annihilator and annihilate every partner by the chain rule. Since Sym²J surjects onto Sym⁴V, J·Sym²V does as well, so the ordinary Gauss Gram test on H is injective. Thus Σ k_a⊗k_a and Σ h_a⊗h_a agree and an orthogonal map of the normal space identifies the normal forms. This recovers the second-order frame from the marked tangent metric, metric first derivatives, and curvature at that point for arbitrary comparison immersions. The smooth-neighborhood congruence follows from the standard three-slot skew polarization at full normal rank; the fixed-domain global statement still needs the independent globalization. Nothing here asserts sharpness of r=n−2.
