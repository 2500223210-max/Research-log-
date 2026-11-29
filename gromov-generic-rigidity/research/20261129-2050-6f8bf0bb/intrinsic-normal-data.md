# Recovering the normal metric, second fundamental form and normal connection from one scalar metric equation

Session 20261129-2050-6f8bf0bb. Author derivation, not independently admitted. Input: the constant-form rational rank detector in session 2046, symbol.md (blob 88af990b2e94964d612ddcf871767d458873b27c). The tangent-dimension bound also appears in metric-image.md (7a51d637dfdba3675ac04a9a421ce410293cbd07); below it is proved directly. The point-contact argument and the separate scalar Hessian rigidity witness are not needed.

All statements are local on a fixed smooth parameterized real n-dimensional source, at an interior point, with n≥3 and n<q=n+r<p=n(n+1)/2. Equality of metric jets is in the same source coordinates. Ambient motions include reflections and no comparison is required to be nearby. The base map is subject to a nonempty finite-jet Zariski open in a regular coordinate chart. An equal-metric partner has no genericity or second-fundamental-form rank assumption. The recovery formula is given in such a chart; its geometric output is identified independently of the chart by the realization argument below. This is a finite-dimensional local result. Connectedness, compactness and mapping-space topology enter only in separate globalization results.

Throughout, u⊙v means u⊗v+v⊗u. A linear functional S on symmetric tensors is evaluated as S[u⊙v]; thus off-diagonal matrix coordinates introduce no implicit factors of two. Put J=n²+1. There exists one scalar differential polynomial R of order J, fixed for the chart model for each (n,q), with the following properties.

* R(j^J m)=0 for every induced metric m, including degenerate ones. On general regular data the coefficients of its principal symbol identify the scalar second fundamental form space N using only j^J m.
* Once a witness polynomial R has been selected, scalar linear algebra, polynomial differentiation, and inversion of nonzero minors give formulas for the normal Euclidean metric and normal-valued second fundamental form from j^{2J}m, and for the normal connection coefficients from j^{2J+1}m, in the specified frame. The existence argument does not supply precomputed coefficients for R.
* For each integer t≥0 and every first-endpoint lift of the fixed general data, **any** comparison map jet with the same metric through order 2J+t has the same parameterized map jet through order 2+t up to one ambient Euclidean motion. The low-order condition is open on the first endpoint and independent of t. In particular the formally higher jets need not be smooth points of further metric-image varieties. Actual smooth equal-metric germs admit one local congruence.

## 1. Constructing one scalar constraint with enough leading coefficients

Write Y_k for the complex Zariski closure of the image of all (k+1)-jets of smooth map data under the polynomial metric-jet map P_k; this variety is irreducible, defined over the reals. Work at a real parameter jet f generic for the finitely many k≤K=n²−1. We may assume y_k=P_k(f) smooth and dP_k(f) surjective onto T_{y_k}Y_k for all such k. These are dense open conditions: over characteristic zero the generic differential rank of a polynomial map equals the transcendence degree of its coordinate functions (independence of differentials of a separating transcendence basis); smooth points are open dense. Real jets are Zariski dense. Truncation from T=T_{y_K}Y_K to T_{y_m}Y_m is therefore onto: lift a parameter velocity realizing the lower tangent vector by extending its jet arbitrarily. For m=0 smoothness on positive definite metrics causes no issue.

Use a common graph coordinate system for the first endpoint at the reference jet. The dimension and regularity assertions just made are preserved by source-coordinate change, so these coordinates may be fixed for the rest of the construction. Write H for the r-dimensional span of scalar second fundamental forms at the point. In the graph (x,F) it equals span{Hess F^a(0)}, since projection from the vertical r-plane to the normal space is an isomorphism. Equivalently the Levi-Civita covariant Hessians of the coordinate functions are the normal forms. Impose the generic property that for b outside H, adjoining b to [H,ξ⊙T*] raises the rational rank from q to q+1 over the rational function field in ξ. The finite real samples in the input prove this, with no condition on b.

Filter T by vanishing order in tensor jets. Let W_m be its order-m graded piece, realized in homogeneous degree-m tensor polynomials, 0≤m≤K. Put d_m=binom(n+m−1,n−1), B_m=binom(n+m,n). Then Σ dim W_m=dim T. A functional on the homogeneous m-layer that annihilates W_m can be completed by lower-order coefficients to an element of (T_{y_m}Y_m)^⊥: the lower jet projection of T at level m is onto T_{y_m}Y_m and its pure top part is exactly W_m. More explicitly, extend the negative of the given functional's action on lifts as a functional of their lower coefficients, which is well defined by the vanishing on W_m. At the smooth point every resulting conormal covector is dR_i(y_m) for a scalar polynomial R_i in the ideal of Y_m (take a constant linear combination of defining polynomials). Its order-m principal symbol is that top functional, expressed as the homogeneous polynomial S_i(ξ) on pure derivative slots. A nonzero top functional does not need to have nonzero value at every ξ.

Every W_m contains sym∂ of homogeneous horizontal variations of degree m+1 and H times all homogeneous degree-m scalar polynomials. The first follows by varying the first n coordinates of a graph (x,F); the second follows from the product rule sym∂(v dF^a)−dv⊙dF^a=2v Hess F^a, or from pure normal variations. Suppose b is killed by all S_i(ξ), for every m and ξ. Pairing homogeneous powers, this says b times the whole degree-m polynomial space is in W_m for every m. If b were outside H, the transpose of the sum of these three spaces would be the polynomial matrix with the contractions with ξ, H, and b as rows (or its constant coordinate rescalings). Its rational rank is q+1. Multiplying q+1 independent columns by all homogeneous polynomials of degree m gives (q+1)d_m independent dimensions. The contraction with ξ lands in degree m+1 and constant pairings in degree m, as follows using the coefficient pairing α! δ_{αβ}. Thus dim T≥(q+1)B_K.

In contrast, dim T≤q B_{K+1}−q−r d_{K+1}=q B_K+n d_{K+1}−q. The value and all degree-(K+1) normal coefficients can be freely changed in a regular parameter fiber with no metric effect; normality is relative to the fixed first derivative. The regular parameter locus is dense. Since (K+1)d_{K+1}=n B_K and K+1=n², this bound is strictly less than (q+1)B_K. Consequently the evaluations of the available principal symbols together span H^⊥, of dimension c=p−r. This proof uses a dimension count at one general jet, not an incidence over comparison jets.

Choose c real pairs (R_i,ξ_i) with S_i(ξ_i) independent, where m_i≤K is the actual order of the chosen conormal polynomial. Their ξ_i may be perturbed so their squares are also linearly independent: the two independence conditions are nonempty real polynomial opens in the product of the direction spaces, and the squares of all real linear forms span the p-dimensional symmetric square. Hence there exist homogeneous real quadrics Q_i with Q_i(ξ_j)=δ_ij. Choose a real linear form L nonzero on all these directions. For total source derivatives D, set

    R = Σ_i Q_i(D) L(D)^{K−m_i} R_i.

Here the operators have constant coefficients on the source; all total derivatives of the scalar equation are again universal equations since it vanishes pointwise on every smooth induced metric. Polynomial jets admit actual polynomial representatives. The degree-J symbol S(ζ) of dR at the reference metric is

    S(ζ)=Σ_i Q_i(ζ) L(ζ)^{K−m_i} S_i(ζ),     J=K+2.

The highest derivative of a variation arises when all appended derivatives act on the variation rather than on the preexisting linearized coefficients. Thus evaluating at ξ_i isolates the selected row, up to a nonzero scalar. At the reference jet the coefficients of S span H^⊥. The selected minors and polynomials are then fixed once and for all, independently of the future endpoints.

At any point where these c rows are independent, use their common kernel N⊂Sym²T* as a smooth rank-r bundle depending on the metric J-jet (choose local bases by nonzero minors). For induced metrics every scalar form h^*ν=〈h,ν〉 belongs to this kernel. Indeed the corresponding variation velocity e^{sζ·x}ν yields metric variation −2e^{sζ·x}h^*ν, so the coefficient of s^J in the first variation of R is −2S(ζ)[h^*ν]. Work at the coordinate origin for each test. On any realization with h surjective this proves N=im h^*; consequently all other symbol coefficient rows also annihilate N. The c-row independence, regularity and surjectivity of the first realization at the base point persist on a neighborhood. These suffice as finite open assumptions after R has been fixed, with no condition on the other realization. Nonemptiness was established at the reference; thus they are dense in the parameter chart. The generic single-equation statement is an existence result: finite polynomial image elimination, differentiation and nonzero-minor searches give ways to find witnesses in principle but no explicit closed form for R is asserted here.

## 2. The second variation supplies the normal Euclidean metric

Let m be realized in the good neighborhood by f. For local sections H,H' of N there are unique normal fields ν,μ along f satisfying H=h^*ν, H'=h^*μ. They depend smoothly on the sections, by full normal rank. Define the metric on N by transporting the Euclidean metric from the normal bundle; we compute it in data intrinsic to m, without needing to know f in the resulting formula.

At a point x_0 take linear phases with value zero there, and put α_s=e^{sξ·(x−x_0)}, β_s=e^{sη·(x−x_0)}. Select ξ,η satisfying

    c_0 = S(ξ+η)[ξ⊙η] ≠ 0.

Indeed some ζ has S(ζ)≠0. If S(ζ)[ξ⊙(ζ−ξ)] vanished for every ξ, set ξ=a v and read the a² coefficient, forcing S(ζ)[v⊙v]=0 for every v, a contradiction by polarization. Choices can be fixed on a small patch with the same nonzero denominator.

Vary f independently in parameters a,b by f+a αν+b βμ. For m_a=∂_a m, m_b=∂_b m one obtains m_a=−2αH, m_b=−2βH': differentiating 〈ν,f_j〉=0 gives 〈∂_iν,f_j〉=−〈ν,h_{ij}〉. The mixed derivative is

    (m_ab)_{ij}=〈∂_i(αν),∂_j(βμ)〉+〈∂_j(αν),∂_i(βμ)〉.

Its part in which both exponentials are differentiated is s²αβ〈ν,μ〉(ξ⊙η)_{ij}; the other terms have lower total degree in s. The chain rule for R(j^J m)=0 gives

    0=dR_y(j^J m_ab)+4 d²R_y(j^J(αH), j^J(βH')).

The coefficient of s^{J+2} in the first summand is c_0〈ν,μ〉. Every term involving a derivative of ν or μ in place of a leading phase derivative, or a lower derivative layer of dR, has lower degree at x_0. Therefore

    G(H(0),H'(0)) =
      −4 [s^{J+2}] d²R_y(j^J(α_s H), j^J(β_s H')) / c_0.          (1)

The zero in this display denotes the marked point. Formula (1) is bilinear and does not depend on the extension of the sections on an actually realized good metric: the calculation identifies it with 〈ν(x_0),μ(x_0)〉. In particular it is positive definite. Computationally choose a kernel basis H_1,…,H_r by the c selected rows and apply (1) to those fields. Their derivatives through J are available from j^{2J}m; the remaining ingredients use at most j^J m. Coefficient extraction is finite polynomial algebra, not a limiting oscillatory argument. The result is a smooth function of these finite metric jets in the chosen chart and basis wherever the specified minors are nonzero.

For an arbitrary smooth equal-metric partner g the same second-variation calculation applies to any of its normal fields μ, without knowing that its h_g is onto. Its section h_g^*μ belongs to N. Compute the right side with that section in the known first realization, and also with the actual normal velocity along g. The two calculations give G(h_g^*μ,h_g^*μ)=|μ|². Thus h_g^* is an isometry into N of the same dimension r; it is onto. If h_g=A h_f, this statement is AA*=I. This excludes rank loss and nonorthogonal same-span branches without solving an auxiliary scalar Hessian system or integrating a deformation family.

## 3. The tensor and connection, and how to construct them

Let h⁰:S²T→N be defined uniquely by G(h⁰(u,v),H)=H(u,v) for every H∈N. In the chosen basis its coefficient column for (i,j) is G^{-1}( (H_a)_{ij} )_a. Under h^*:normal→N, h⁰ is the given realization's second fundamental form. The tangent metric is m itself and its Levi-Civita connection uses its first derivatives.

Choose a reference metric connection D⁰ on (N,G), for instance connection matrices ½G^{-1}∂_iG on column vectors in the chosen frame. Seek D^N=D⁰+Ω with Ω_i G-skew. The equations

    Ω_i h⁰_{jl}−Ω_j h⁰_{il}
       = −(D⁰,∇^m)_i h⁰_{jl}+(D⁰,∇^m)_j h⁰_{il}

are an ordinary finite linear system in the point values of Ω. Codazzi for a realization guarantees consistency. Its homogeneous kernel is zero. Indeed F(i,j,l,a,b)=G(Ω_i h⁰_{jl},h⁰_{ab}) is symmetric in its first three slots and its last two. The interchange (24)(35) negates it, conjugation of (12) by this interchange proves invariance under (14), and (12),(23),(14),(45) generate the full symmetric group. Therefore F vanishes, and surjectivity of h⁰ gives Ω=0. An invertible column minor or the positive definite normal equations now compute Ω; solvability is proved here for realized metrics only. This recovers D^N in the chosen basis using j^{2J+1}m, and its s-jet uses j^{2J+1+s}m. The s-jets of G and h⁰ use j^{2J+s}m.

The usual Euclidean moving-frame equations can now be used as a reconstruction algorithm on an actually realized metric. On T⊕N define the metric connection

    barD_X(Y,η)=(∇^m_X Y−A_η X, h⁰(X,Y)+D^N_Xη),
    m(A_η X,Y)=G(η,h⁰(X,Y)).

For a realization, (Y,η)↦df(Y)+(h^*)^{-1}η intertwines barD and the ordinary Euclidean derivative. A choice of an initial isometric frame and translation determines f locally by linear parallel transport and integration of df. Existence/flatness and path independence on a simply connected patch follow from the given realization; we do not claim that an arbitrary metric solving the *single* equation R=0 is realizable. For a proposed metric having no known realization, one would additionally have to test the requisite consistency, positivity, and flatness. R alone is a source of necessary identities and reconstruction data on the image.

## 4. Arbitrary bare comparison jets and derivative orders

Take two arbitrary parameter jets with j^{2J+t}m_f=j^{2J+t}m_g at x_0, t≥0, with f good. Choose arbitrary smooth representatives of sufficiently high order in common coordinates, e.g. polynomials. No agreement on any neighborhood is assumed. Both maps are immersions near x_0, since the common metric is positive definite there at the point. The selected nonzero symbol minor provides kernel frames for their respective metrics nearby, and these frames have identical jets through J at x_0 by equality of metric jets through 2J.

Here it is essential to justify access to the reconstruction formulas also at an arbitrary second endpoint. For each normal field μ_g along g, h_g^*μ_g lies in the kernel of the selected rows by the first variation on g at every neighboring point. Expand this section in its kernel frame, and use the same smooth coefficient functions in the kernel frame belonging to f. The resulting section H_f has the same J-jet as h_g^*μ_g at x_0. Hence the right side of (1) is the same for both sections at the point. On g, apply the mixed-variation chain rule directly with μ_g in both slots; on f, use its unique normal field for H_f. The metric jet and principal symbol agree. Thus |μ_g(x_0)|²=G_f(h_g^*μ_g(x_0),h_g^*μ_g(x_0)). This forces h_g^* injective at the point, and by equal dimensions it is surjective; normal rank now stays full near the point. Consequently the same explicit formulas for G,h⁰,D^N are valid for g on its own neighborhood, even though the metrics of the two representatives may differ away from x_0.

Use the recovered G, frames and h⁰ at x_0 to identify the two actual tangent and normal frames by one orthogonal Q, and the values by translation. Their 2-jets agree under this motion by the Gauss formula with the common Christoffel data and h⁰. More generally, differentiating the Gauss formula t times computes the order-(2+t) map derivatives using the t-jet of h⁰, the t-jet of the Christoffel symbols, and at most t derivatives of the ambient tangent/normal frame. The latter follow by differentiating its moving-frame system at most t−1 times, requiring D^N through order t−1 and h⁰ through at most t−1. For t=0 the connection is not needed. Thus 2J+t metric derivatives suffice for every t. The same initial Q and translation work at all orders for equal formal metrics. For actual equal-metric germs the moving-frame system gives one congruence on the whole connected neighborhood; no inference from equality of smooth Taylor series alone is involved.

The estimate uses the conservative integers K=n²−1, J=n²+1 and 2J+t above. It distinguishes existential selection of one universal scalar R and use of an actual first realization to prove the identities, from finite explicit evaluations (1), linear systems, and formal frame recurrences after R and a nonzero chart minor have been fixed. No project fact status is claimed.
