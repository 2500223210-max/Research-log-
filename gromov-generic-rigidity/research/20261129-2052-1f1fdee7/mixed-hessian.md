# Mixed graph coordinates, exact Hessian compatibility, and realization of Gauss kernels

Team 20261129-2052-1f1fdee7. Author derivation, unverified. Inputs pinned to 09dc41a4235ca3ca547b0608a288a805266e4a31. Local smooth immersions on one fixed parametrized n-domain, r=q−n≥1, q<p=n(n+1)/2. Only ambient Euclidean motions are quotiented. No closeness of the two compared maps is assumed. The realization in §2 does not require q<p. The algebraic exclusions below are finite-jet open dense claims on the first endpoint, for arbitrary actual isometric comparison germs; topology and propagation on a global source are separate.

## 1. An exact local gauge

Take isometric f,g at an immersion point 0. Use independent translations and orthogonal target transformations to put both tangent images in the horizontal plane, with both tangent maps identical (equality of their Gram matrices permits this). Their mean horizontal projection has invertible differential. Using this mean as a single common source chart gives

    f=(x+u(x),F(x)),    g=(x−u(x),G(x)),
    u(0)=Du(0)=F(0)=DF(0)=G(0)=DG(0)=0.

The metric identity is exactly 2(Du+Duᵗ)=E, where E=dGᵗdG−dFᵗdF. The quadratic terms DuᵗDu cancel. For a scalar or vector function F, applying the flat Saint-Venant operator to dFᵗdF cancels all third derivatives. For example the (i,j,k,l) expression ∂ik E_jl+∂jl E_ik−∂il E_jk−∂jk E_il for E=dFᵗdF equals −2(⟨F_ik,F_jl⟩−⟨F_il,F_jk⟩). Thus the necessary and locally sufficient condition for u is the equality of the two **flat Hessian Gauss tensors**, γ(H,H)=γ(K,K), H=Hess F, K=Hess G. These Hessians at a general point of this chart need not be the two fundamental forms.

For sufficiency set Q_{i,jk}=(∂j E_ik+∂k E_ij−∂i E_jk)/4. Saint-Venant says ∂l Q_{i,jk}=∂j Q_{i,lk}. On a small ball integrate the closed one-forms by Poincaré twice: first obtain a field representing ∂k u_i, and then u_i since Q is symmetric in j,k. The symmetric gradient differs from the prescribed one by a constant symmetric matrix and the affine part of u fixes that matrix. Solutions differ by an affine Killing field. In particular at an arbitrary recentered point (not necessarily the initial center), choose u value by translation and the skew part of Du freely. The symmetric part follows from E. All derivatives through order d≥2 then follow linearly from E through order d−1, hence polynomially from F,G through degree d. **Reconstructing the order-d jet requires no degree-(d+1) coefficients.**

## 2. Every real ordinary Gauss-kernel element produces an actual pair

Let H:S²Rⁿ→Rʳ be surjective and S a nonzero symmetric operator with Γ_H(S)=0, where Γ_H(S) inserts S in the normal pairing of the ordinary Gauss tensor. Choose t≠0 small enough that I+tS is positive definite and put B=(I+tS)^{1/2}. The tensor Q_{abcd}=⟨tS H_{ab},H_{cd}⟩ has symmetry in each pair and under pair exchange. Γ_H(S)=0 supplies the cross-slot exchange; these permutations generate all of S₄. Define globally

    F(x)=½ H(x,x),    G(x)=BF(x),     u_i(x)=Q_{iabc} x_a x_b x_c/12.

Then Du=¼(dF)ᵗ tS dF is symmetric and 2(Du+Duᵗ)=E. The two maps of §1 are exact, real polynomial isometric **immersions on all of Rⁿ**. In fact dF(v)=0 implies Du(v)=0 and dG(v)=0, so either immersion differential has trivial kernel. Their basepoint second forms are H and BH. Any single parametrization-preserving Euclidean congruence must induce an orthogonal normal map coinciding with B on the range of H; this is impossible since H is surjective and tS≠0. This also realizes the distance-independent obstruction on arbitrarily small neighborhoods. It does not produce generic higher jets.

For (n,q)=(7,27), r=20, dim Sym² W=210 and the space of algebraic curvature tensors has dimension 7²(7²−1)/12=196. Thus every real surjective H, including general H, has a nonzero S. More generally the same is true when r(r+1)/2>n²(n²−1)/12. For a prescribed smooth F and a fixed constant B, existence of local u in this ansatz is equivalent to Γ_{Hess F}(BᵗB−I)=0 on the whole neighborhood, by §1.

## 3. The common chart can vary with g; accounting for this costs finitely many parameters

Both Hessian lists H_j=∂^{j+2}F, K_j=∂^{j+2}G belong to E_k=∏_{0≤j≤k}(W⊗S^{j+2}T*), of dimension N_k. For any mixed chart near any point count additionally the slopes DF,DG (2nr parameters) and the skew of Du (n(n−1)/2); constant values can be removed by translations. At a noncentered point these slopes cannot be suppressed. With them fixed, the actual jets of f and g through degree k+2 are determined from the two lists by §1. In particular there is no independent jet of a chart diffeomorphism to budget.

To send a jet of (x+u,F) to a normalized f-Monge jet in a fixed model, one may allow *every* orthogonal target rotation carrying its tangent to the model horizontal, count even the full q(q−1)/2-dimensional rotation group, and use the first n components of the rotated map as source coordinates. The inverse horizontal jet coefficients are rational on the invertible differential locus. Translation was already removed. In this normalization a choice of the tangent frame and the normal frame is already part of the rotation. Thus a transverse or nested bad mixed incidence of dimension ≤N_k−d_k has a normalized f-image of dimension ≤N_k−d_k+b, with

    b=2nr+n(n−1)/2+q(q−1)/2.

Complexify the polynomial constraints and the orthogonal group, and use the open charts with invertible first derivative minor. The real legal normalizations are contained in this image. Once d_k>b the constructible image has proper algebraic closure. Using all rotations covers all allowable frame choices, not just an arbitrarily selected normalization.

## 4. Horizontal inclusion by the two-end symbol count

The only non-elementary-looking inputs here have uniform elementary determinantal proofs in danus' fixed previous-session research/20261129-2001-dcff31d5/determinantal-proof.md. Write Φ_H^j for the graded transpose of γ_H^j. At generic H=H_0, Σ_{j=1}^k dim ker γ_H^j=O(1+k^{n−2}) uniformly. For K_0 outside End(W)H, the rank of Φ_K^k on ker Φ_H^k is ≥dim S^{k−e}T for e=2r and k≥e. These are purely algebraic statements about quadratic forms and apply directly to Hessians.

Differentiate the flat Gauss identity k times. Its only fresh coefficients occur as 2γ_H^k H_k−2γ_K^k K_k, and all remaining terms are elementary polarized products of lower derivatives. Fix the g-list below k, then choose H and the lower f-list with cost ≤rp+Σ_{1≤j<k}dim ker γ_H^j. At order k the transverse choice of K_k loses at least dim S^{k−e}T, after quotienting modulo im γ_H^k; the eventual H_k fiber costs at most dim ker γ_H^k. Hence the **whole transverse pair incidence** has dimension

    ≤ N_k + rp + Σ_{1≤j≤k}dim ker γ_H^j − dim S^{k−e}T.

The excess over N_k tends to minus infinity. This is what permits §3 to account for slope and rotation parameters. A dimension bound solely on the projection to the mixed F-jet space would not suffice: the normalization back to f also involves G.

For f outside the resulting bad normalized locus the implication is conditional on H=Hess F being symbol-good in the particular mixed chart tested. In the chart normalized at the initial point H is the ordinary fundamental form, so it can be required symbol-good by a further generic 2-jet condition. It remains symbol-good near that point in the **same fixed chart**, by openness. The actual f-jet exclusion persists near the point as well. We may now apply the implication at every nearby point in that one chart, with possibly nonzero slopes. We get Hess G=B(x) Hess F with B smooth and uniquely determined by a local right inverse of H. No hypothesis on the invertibility of B or genericity of g occurs.

## 5. Nested Hessians have a single finite-type determining equation

Since both sides are ordinary Hessians, differentiation and symmetry immediately give

    (∂_i B) H_{jl} = (∂_j B) H_{il}.                              (C)

The residual flat Gauss identity is

    Γ_H(s)=0,       s=BᵗB−I.                                     (G)

These equations have no normal connections and are polynomial for *all* matrices B. The following elementary finite type argument makes the method independent of any nonlinear metric-compatibility/Ricci system. Put P=Sym T, and let H^⊥⊂P₂ be the annihilator of the row span of H. On a nonempty open of surjective H,

    P_{n−1} H^⊥ = P_{n+1},   hence   P_j H^⊥=P_{j+2} for all j≥n−1.

Indeed choose the r component forms of H independently in the p−n dimensional space of zero-diagonal matrices. H^⊥ then contains all coordinate squares, and every monomial of degree n+1 contains one of them. Surjectivity of the multiplication map is a minor condition on a Grassmann chart, and propagates by multiplication.

For j≥n−1 differentiate (C) j−1 times. In the top homogeneous kernel fix one output component of B and write U_{Iab}=(B_j)_I H_{ab}, |I|=j. It is symmetric within I and ab separately. The prolonged equations permit exchange of one derivative index with the first index a, hence U is fully symmetric. As a symmetric form it annihilates P_j H^⊥ since each slice in ab is in the row span of H. The multiplication result makes U=0, and surjectivity of H makes (B_j)_I=0. Thus for arbitrary compatible lower history the highest B_j, if it exists, is uniquely determined. Its equations (C) differentiated j−1 times use only H_0,...,H_{j−1} and are independent of H_j.

With k≥n−1, for any lower background f-list the space of lower B-histories has dimension bounded by the fixed number D of components of B through order n−2. Its last B_k, when feasible, is likewise determined independently of H_k. The k-th derivative of (G) has only the fresh term 2γ_{sH}^k H_k besides terms independent of H_k, including Γ_H of the already determined k-th derivative of BᵗB. If s≠0 then sH≠0. Some constant curvature functional λ satisfies Φ_{sH}^0 λ≠0, by testing a nonzero scalar component at (v,v) against ξ² with ξ(v)=0 and ξ≠0. Multiplication by degree-k polynomials yields rank at least dim P_k. For every fixed B-history with s≠0 the new allowed H_k has that codimension or the equation is infeasible. All K_j through k are already determined by differentiating K=BH through k, including its top term B H_k. Consequently the dimension of the **whole** bad pair incidence on this branch is ≤N_k+D−dim P_k. Choose k so dim P_k>D+b. Projection by §3 again yields a proper normalized f-jet exception, without assuming B invertible, and without treating B only as an infinitesimal state.

## 6. Recovering congruence and distinguishing the uses of genericity

At the initial point require both normalized jet exceptions of §§4–5 to be avoided, and the intrinsic base H to belong to the spanning and symbol opens. Openness and the varying-slope estimate let these conditions be used on a neighborhood *in the same mixed chart*. First §4 gives a smooth B there. Next §5 gives BᵗB=I on that neighborhood. Multiplying (C) by Bᵗ shows that A_i=Bᵗ∂_i B, skew by orthogonality, satisfies A_i H_{jl}=A_j H_{il}. Consequently ⟨A_i H_{jl},H_{ab}⟩ is fixed under permutations of its first triple and its last pair, and negated by swapping its two H-pairs with i fixed. Conjugating the swap of slots 1,2 by (24)(35) shows invariance under (14), after which these transpositions generate S₅. The tensor vanishes. H is surjective, so A=0 and B is constant. Thus G−BF is affine; its value and slope are zero at the normalized center. The metric equation now has E=0, so u is affine Killing and its value and differential are zero at the center. Hence the normalized two maps differ by the single orthogonal map (x,z)↦(x,Bz). Undoing the independent initial target normalizations yields a single Euclidean congruence on the original fixed domain.

This removes the curved normal-connection equations and the separate deficient-comparison-rank exclusion. It retains finite-dimensional incidence, the flat two-end symbol estimate, a scalar polynomial multiplication test for the nested branch, the mixed-chart slope budget, and a separate global continuation theorem. Pointwise testing in freshly recentered mixed charts without that slope budget would not justify differentiating the asserted relation in (C). The actual exact polynomial pairs of §2 show why ordinary Gauss injectivity cannot replace all of §5 in general high codimension.

