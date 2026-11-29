# Finite lifting of the five-cycle model in order twenty-three

Team 20261129-2050-6f8bf0bb. Computation and argument pending independent review. Use the notation of quinary-first-order.md and all-dimensions-terminal.md. The proof works over F_101 with an extra formal parameter t. It replaces Gaussian elimination on the 1,474,200-row ordinary Jacobian by two computations with at most 11,396 rows. The certificate is quinary_deformation_rank.py.

## The moving graph

Write i modulo five. Use the two marker types d=0,2, representing a diagonal or a chord. Define G_{i,d}(x,t)=x_i x_{i+d}+R_{i,d}(x)+tQ_{i,d}(x), with the cubics obtained by rotation from the function cubic (diagonals use cubic(1), chords cubic(2)). Let b_0=1 and b_2=3. Fix one diagonal marker a. The nine vertical graph polynomials are G_{i,d}−b_d G_a over the other nine markers. The quadratic perturbation has its rotations determined by

    Hess(Q_{0,d}):T = Σ_{i≤j} perturb(d,i,j) T_ij,

where the integer coefficients in the certificate include the off-diagonal multiplicity. The immersed graph has horizontal coordinates x, independent of t. Its nine normal rows are stable under cyclic coordinate rotation, so the full metric adjoint splits into five characters. At every stage the normal equations and tangency determine the full adjoint; no metric variables have been discarded.

At t=0 five unconstrained matrix entries are the cycle edges y_i=T_{i,i+1}. The diagonal and chord entries are respectively B+C_{i,0} and 3B+C_{i,2}, where C is forced by the next higher tensor and, at higher t-order, the Hessian perturbation on the previous t-coefficient. With T_j homogeneous of degree j, the contribution of a cubic is minus half Σ(∂_l∂_a∂_b R)∂_{ξ_l}T_{ab,j+1}. The perturbation at t-order s is minus half Hess Q:T_{j}^{(s−1)}. Tangency gives an explicit inverse on the five cycle edges: after multiplying row i by ξ_i and putting u_i=ξ_iξ_{i+1}y_i, the equations have left side u_i+u_{i−1}. Twice u₀ equals the signed sum of their right sides with signs (+,+,−,+,−) in index order 0,…,4. The other u_i follow by rotation. Thus −2u₀=L B+U, with L a quadratic and U determined by the C entries. The diagonal terms of L are the five signed ξ_i², and its chord coefficients are 3(s_i+s_j) with these same signs.

On ξ₀=0 divide −U by L restricted there, using ξ₄ as the division variable; its quadratic leading coefficient is the unit −1. Impose zero remainder. This gives B on one coordinate hyperplane. Require its rotations to agree on pairwise overlaps (two pair orbits). The equation u_{i−1}+u_i vanishes on ξ_i=0 automatically since we first multiplied row i by ξ_i. So requiring u_i to vanish on ξ_i=0 also forces u_{i−1} to vanish there, obtaining divisibility of every u_i by both of its distinct coordinate factors. As in the first-order witness, boundary values determine every coefficient of B containing a zero exponent. The remaining freely specified coefficients are those of (∏ξ_i)a_{j−5}, split by cyclic character. Thus each complete tensor coefficient in t is determined linearly by these free parameters and the preceding t-coefficient, subject exactly to the remainder rows. This equivalence applies consecutively down from metric weight 23. Retain all rows, including rows identically zero on the t⁰ homogeneous system.

## Lifting and rank

For one character let A be the remainder matrix for homogeneous solutions at t⁰, with 11396 potentially nonzero or zero rows. Let V₀ span ker A. An order-s partial solution means a tensor polynomial T₀+tT₁+…+t^sT_s satisfying all adjoint equations modulo t^{s+1}. We track the space of possible T₀ of partial solutions. For each basis of extendible T₀, retain one full lift through the current order in free B-coordinates.

More explicitly, F₀ consists of V₀. Suppose F_i are chosen lifts through order i of bases of all extendible leading tensors, for i=0,…,s−1. For each F_{j−1}, set the freely chosen parameters of its next coefficient to zero and calculate its remainder columns D_j. A solution through order s−1 is a sum of the shifted families t^{s−j}F_{j−1} (j=1,…,s), modulo t^s. This follows by subtracting a chosen lift of its leading coefficient, dividing by t and repeating. Accordingly an extension through order s is equivalent to

    A z_s + D₁ v₁ + … + D_s v_s = 0,

where z_s consists of the free parameters in the last coefficient. Its leading tensor is the leading vector of F_{s−1} with coefficients v_s. Gaussian elimination in the displayed column order yields a basis for the possible v_s by taking only nullspace vectors whose free pivot-complement coordinate belongs to the final D_s block. The script stores the corresponding corrected sequences for F_s and verifies the lower-order residuals again when using them in the next lift. The reported count is the dimension of leading tensors extendible through order s.

A rational-function kernel of dimension d over F_101(t) has at least d independent leading vectors extendible through every finite order. Indeed its intersection with the free module over F_101[t] localized at (t) is saturated, hence is a direct summand over the discrete valuation ring; alternatively perform ordinary Gaussian elimination using the pivot of smallest valuation in each column. Thus any computed count is an upper bound for the generic adjoint nullity on the corresponding character. Equivalently the calculation certifies minors of the original polynomial Jacobian over F_101(t). Since the graph and its perturbation are rational, the four nontrivial characteristic-zero characters are conjugate over Q(ζ₅). A nonzero reduced minor in character one lifts under ζ₅↦95 and gives the same characteristic-zero rank lower bound in each nontrivial character. It suffices to run characters zero and one. Reproduction:

    OPENBLAS_NUM_THREADS=3 python quinary_deformation_rank.py 0 23 4
    OPENBLAS_NUM_THREADS=3 python quinary_deformation_rank.py 1 23 4

|character|base|lift to t¹|to t²|to t³|to t⁴|
|---:|---:|---:|---:|---:|---:|
|0|492|476|469|465|464|
|1|487|471|464|460|459|

The compressed A has 6733 columns in character zero and 6729 in character one. The upper bound 464+4·459=2300 coincides with the characteristic-zero lower bound of all-dimensions-terminal.md. Thus **c₂₃=2300** and the ordinary generic Jacobian rank is 1,471,900. The certificate blob is aee7b60ec2ae887e6fd9b5118d9dcfc28e2baf29.

## All subsequent generic ranks

For n=5 the two last weighted kernel layers have dimensions κ_K=5(3K²+7K+8)/2 and κ_{K−1}−hχ(K−5)=95(K−3), including K=23. At K=23 the dimension count is an equality, so the full kernel is the direct sum of the motions (105), the highest free ordinary vertical layer (9d₂₄), and these last two weighted layers (4390+1900). In particular any variation in this kernel agrees to ordinary map order 21 with a unique motion: the last two weighted layers have vertical order ≥22 and tangential order ≥23 in the triangular variables. Converting back to raw graph variations preserves vanishing through 21; moving the Monge chart to arbitrary immersion coordinates does also.

Here are details transferring this base fact to higher K. Choose a fixed ambient basis F from fourteen columns f_I with 1≤|I|≤2 on a generic jet chart; this F is a square matrix, not a new map jet. For a variation w put A=[w_I]_frame F^{-1}. For each 1≤|I|≤21 define E_I=w_I−Af_I and include the entries of A+Aᵗ in the residual E. On the generic constant-rank chart E vanishes on ker dΦ₂₃, so E=L(j²⁴f) j²³(δm) by a smooth matrix L obtained from an invertible fixed rank minor. These identities hold as equalities of pointwise differential expressions in smooth f,w on the chart. If j^{23+s}δm=0 at the marked point, the entries E vanish through differential order s. For s≥1, differentiating E_I for the frame columns and subtracting E_{I+i} gives (∂_i A)F vanishing through s−1; hence A agrees through order s with its constant skew value at the point. Differentiating each E_I through order s now gives w_I=A(0)f_I for 1≤|I|≤21+s. A translation also aligns the zero-jet. Conversely, after subtracting the motion a kernel variation consequently vanishes through ordinary K−2. Its only possible remaining inputs are the free highest vertical layer and weighted layers K−1,K: in degree K−2 the first surviving tangential term would be a homogeneous degree K−1 symmetric-gradient kernel, which is zero. The two-layer calculation applies on the intersection with its generic open for each K. This proves, for every fixed K≥23,

    c_K = ((K−25)/5)d_K + d_{K−5} + 105 + 95(K−3).

The first five values are 2300, 6860, 12821, 20421, 29921. At every such K the second-to-last weighted kernel contributes 95(K−3)>0 directions distinguished on ordinary map (K−1)-jets by their vertical degree K−1 components (the tangential symmetric gradient on homogeneous vectors of degree K is injective). At a generic constant-rank point these give actual nearby variations in the fixed metric K-jet fiber modulo motions, as the nonzero projection rank to map (K−1)-jets persists locally. The upper contact result in this paragraph concerns the *linearized* kernel. Additional work is required to infer it for arbitrary finite partners.
