# A metric-only scalar connection and a local and global realization criterion

Session 20261129-2050-6f8bf0bb, author derivation, unverified. Fixed source coordinates, n≥3, n<q=n+r<n(n+1)/2=p. Source parametrizations are held fixed. Work with an ordinary positive definite smooth metric m on an open n-manifold. There is no chosen immersion in the algorithm or in its sufficiency proof. Euclidean target motions, including reflections, describe the freedom in reconstruction. The necessity proof uses a possible immersion as evidence for the compatibility tests. This note treats the regular intrinsic branch specified below. It is not a recognition criterion for every nongeneric metric or for degenerate metrics at rank-changing map points.

Use an equation family selected once for (n,q) whose principal coefficient rows form a smooth matrix B(j^k m) on the chart, annihilating all scalar second fundamental forms of every locally realizing immersion. A single universal equation as in intrinsic-normal-data.md (blob 858c95f6ebbc2959ffcbbcee714d4292cadcb7a2) is sufficient, with k=n²+1. The construction needs B and its evaluations, not the Hessian of that equation or any reference Euclidean metric jet. The defining relation for every immersion f is

    B(j^k Df) Hess_{Df} f^a = 0                    (each coordinate a).

It holds on nearby immersion perturbations as well. On a chosen patch require rank B=p−r and write H=ker B⊂Sym²T*. Require H to contain no square λ⊗λ for a nonzero real covector λ. These are generic on the intended branch. With several coordinate charts require the resulting H to agree as subbundles on overlaps; on actually realized good metrics they are the same intrinsic normal-form space. One may additionally check the selected universal metric identities R=0 on a proposed input. Their vanishing alone is insufficient for this algorithm.

## A computable first-order equation on a rank-q bundle

Put E=T*⊕H; write its sections as s=(α,β). For L=k+1, consider at x all (L+1)-jets of sections of E satisfying the linear equations

    j^L_x(∇^m α−β)=0.                                             (1)

Project their kernel to J¹_x E. The **projection test** is that this projected subspace be a graph over E_x via the ordinary value projection: each s(x) occurs and determines exactly one first derivative. Require the graph to vary smoothly on the patch. It suffices and is directly testable to work on fixed open rank charts for the coefficient matrix and projection, using invertible minors. If this test succeeds, the inverse projection is a linear splitting E→J¹E. Define D on E by subtracting that splitting from the first jet of any section; this is a connection. Everything here is a finite, pointwise elimination in m,H. For instance choose a local smooth kernel basis for H by inversion, insert scalar jet variables for α and the coefficients of β in that basis, apply (1), and eliminate derivatives of order ≥2. No integration and no ambient map are involved at this stage. H comes from order k of m, so its derivatives through L and the derivatives of the Christoffel symbols through L use at most order 2k+1 of m (k≥2).

Here is why the graph condition holds on the full normal-rank generic branch of actual immersions. For such f the map from an ambient vector a to (〈a,df〉,〈a,h_f〉) is an isomorphism R^q→E_x at each point, since the tangent and normal spaces are orthogonal and h_f is onto. Constant a gives a solution s with scalar primitive u=〈a,f〉. Thus all initial values occur, with candidate first derivatives. To prove uniqueness it is important to consider *every finite solution* of (1), rather than only known actual solutions.

Take smooth representatives of a finite solution. Since β is symmetric and ∇^m is torsion-free, dα vanishes through order L; its Taylor polynomial therefore has a scalar primitive through order L+2. One can integrate the closed homogeneous terms separately. Thus replace α by du with the same (L+1)-jet and keep the given smooth representative β. On the neighborhood define a smooth ambient field a by

    〈a,f_i〉=u_i,             〈a,h^f_{ij}〉=β_{ij}.

This uses the possible first realization only to prove the graph rank. From (1),

    〈∂_i a,f_j〉=(Hess_m u−β)_{ij} vanishes through order L.

For any constant vector v and constant c put γ=〈v,f〉−c and W=γa−uv. The terms with dγ and du cancel in the first metric variation, giving

    (δ_W m)_{ij}=γ(〈∂_i a,f_j〉+〈∂_j a,f_i〉).

In particular its k-jet is zero at x. For f+tW differentiate the universal displayed B-identity at t=0. At x the derivative of B vanishes since j^k δ_W m=0; the connection variation vanishes as well since j¹ δ_W m=0. Therefore Hess_m W^b(x) lies in H_x for every ambient component b. This conclusion uses only the finite vanishing required in (1), even if W is not an actual infinitesimal bending on an open set.

Take c=〈v,f(x)〉. At x the product rule for Hess_m W^b leaves dγ⊙da^b in H, since Hess_m γ lies in H, Hess_m u(x)=β(x) lies in H, and γ(x)=0. The covector dγ(x) can be freely prescribed via the constant v because f is an immersion. Taking it equal to da^b(x) gives a square in H, so da^b(x)=0. This holds for each b. The first jet of (du,β) is consequently exactly the first jet supplied by the constant ambient vector a(x). This proves the projection graph assertion; the resulting D is the trivial ambient connection in the frame of the q coordinate solutions. Smoothness there follows either from the constant frames in this proof or from restricting the finite coefficient matrices to generic constant-rank charts. The computation of D itself uses no f.

In a smaller branch the first compatibility equation suffices in place of (1) to high order. If no nonzero symmetric cubic has every contraction in H, then the linear map δ:T*⊗H→Λ²T*⊗T*, δ(b)_{ijl}=b_{i,jl}−b_{j,il}, is injective. Skew differentiating ∇α=β now determines the first derivatives of the coefficient functions of β by one linear solve from the curvature of m, ∂H, and (α,β); test solvability as well. The exact generic range for this algebraic simplification and the obstruction beyond it are in point-contact.md, blob 7048800ba0aa347af8a5b4b4da6f794c931fc8dc. The main criterion uses the finite projection and does not assume this injectivity.

## Constructing the ambient inner product from the given metric

Write D* for the dual connection on E*. Let e_i∈E* evaluate α_i and let e_{ij} evaluate β_{ij}+Γ^l_{ij}α_l in the chosen coordinates. Since (1) holds for the distinguished first jets, D*_i e_j=e_{ij}, symmetric in i,j. The columns e_i,e_{ij} span E*: an element annihilated by all of them has α=0 and then β=0. This spanning here is algebra internal to E; it does not require a frame from f.

Seek a symmetric bilinear form G on E* that is parallel and restricts to m on the columns e_i. Define

    C_{ij,k}=(∂_i m_{jk}+∂_j m_{ik}−∂_k m_{ij})/2.

First solve for linear functionals ℓ_k on E* constrained by ℓ_k(e_i)=m_{ik} and ℓ_k(e_{ij})=C_{ij,k}, checking **all** linear dependencies. Then impose on a symmetric form G the entries

    G(e_i,e_j)=m_{ij},             G(e_{ij},e_k)=C_{ij,k},
    G(e_{ij},e_{kl})=∂_l C_{ij,k}−ℓ_k(D*_l e_{ij}).              (2)

Solve using a spanning minor, and check all remaining entries, symmetries and linear dependencies in (2). Failure means that the needed parallel metric does not exist. If successful the answer is unique. Indeed the first derivative of a parallel metric evaluated on e_i,e_j gives the polarized mixed entry using D*_i e_j=e_{ij}. Differentiating that mixed entry gives the final formula. The field e_{ij} has an explicit expression above, so differentiating it uses only first derivatives of H and of Γ and the connection value. Thus (2) costs no derivative of D and uses at most order 2k+1 of m. After this finite calculation verify **positive definiteness** and **parallelism**:

    ∂_i G(X,Y) = G(D*_i X,Y)+G(X,D*_i Y) for local frame sections X,Y.

Solving (2) fixes a candidate metric, not its parallelism. The latter test uses at most order 2k+2 of m.

## Local necessity and sufficiency, and the global periods

On the regular branch where the rank/bundle and projection tests above are imposed, local Euclidean realizability is equivalent to successful consistency in (2), positive definite G, its stated parallelism, and the following two connection conditions on a neighborhood:

1. The curvature of D* vanishes (at most order 2k+2 of m).
2. The E*-valued one-form θ defined by θ(X)(α,β)=α(X) is D*-closed: D*_i e_j−D*_j e_i=0 in coordinates. It follows from (1) and torsion-freeness in the construction above, but is part of the required compatibility of a proposed frame and directly checkable.

These are conditions on every point of a source neighborhood, not sufficiency from a single finite metric jet. On an arbitrary metric outside the projection branch this criterion makes no general decision about nongeneric realizations. All orders quoted are conservative integer upper bounds; for k=n²+1 the last checks use at most 2n²+4 derivatives.

For necessity, initially allow any locally realizing Euclidean immersion, even one whose second fundamental form was not assumed onto. Its q ambient coordinate functions give q D-parallel sections (df^a,Hess_m f^a). They span wherever h_f is onto. Full normal rank occurs on a dense open under the intrinsic no-square and rank hypotheses. Otherwise some nonempty open piece would have constant deficient maximal normal rank; choose there a nonzero smooth normal field ν annihilating the image of h_f. Every W=ψν then has identically zero first metric variation. Differentiation of the universal B-identity gives Hess_m W^a∈H. At a point choose ψ=dψ=0 and Hess_m ψ=λ⊗λ with λ nonzero. A coordinate a with ν^a≠0 contradicts the no-square condition. Thus full-rank points exist in every neighborhood. Since the q sections are parallel, their rank is constant along paths; together with full rank somewhere this gives a full parallel frame everywhere on the connected patch. In this frame the ordinary Euclidean inner product on the dual is parallel and positive, the connection is flat, and θ is sent to df. Formula (2) necessarily reconstructs that same inner product. This argument does not impose extra rank or generality conditions on an alternative realization.

For sufficiency, positive m makes θ_x:T_xV→E*_x injective and the first equation of (2) makes it isometric. Flatness and parallelism give a parallel isometric trivialization Ψ:E*→U×R^q on a simply connected small U, unique up to one constant orthogonal matrix. Covariant closure makes Ψθ an ordinary closed R^q-valued one-form. Integrating gives f with df=Ψθ. It is an immersion inducing m. These steps construct an actual local realization from compatibility; they do not use presumed existence. Necessity shows any other realization in the branch is the same up to an orthogonal transformation and translation.

On a connected nonsimply connected regular domain the local conditions give the local development on its universal cover. A global ordinary map f to the fixed Euclidean space exists **if and only if** the linear holonomy of D* is trivial and, for a parallel orthogonal trivialization then available, every translation period ∮γ Ψθ vanishes. Changing the initial orthogonal frame changes all periods by one orthogonal transformation, so simultaneous vanishing is independent of the choice. Necessity follows from the global q parallel coordinate sections of any realization and the exact form df. Conversely a trivial linear holonomy and vanishing periods make the line integral independent of the path. These two global conditions are not pointwise jet tests. This recognition statement concerns a regular nondegenerate metric on its whole domain; the separate dense-regular/open-dense global rigidity result for arbitrary smooth maps, which may have singular points, is not needed for this equivalence.
