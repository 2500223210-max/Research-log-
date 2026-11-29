# Infinitesimal bendings, scalar affine functions and nearby span closure

Session 20261129-2050-6f8bf0bb. New author derivation, unverified. The differential identity for the special field in scalar-differentiation.md is the point of departure. This note removes any no-square or symbol hypothesis from the closure-to-rigidity step. The metric-jet image, a scalar identity on it, and the old weighted same-span elimination are not hypotheses of that step. The separate problem of excluding a remote partner with noncontained span remains distinct.

Let f:U→R^q be a smooth immersion on a connected open coordinate neighborhood in a parametrized n-manifold, with induced metric m, n≥2. No ambient reparametrization of the source is allowed in comparisons. The normal second fundamental form is h, and H=im h^*⊂Sym²T* is the bundle of scalar second fundamental forms, h^*ν=〈ν,h〉. Work on a constant-rank patch, with H a proper subspace of symmetric tensors at every point. This is automatic for the rank inequality in the project once constant rank is imposed. Write

    A_f={u smooth: Hess_m u belongs to H},
    L_f W(X,Y)=〈dW(X),df(Y)〉+〈dW(Y),df(X)〉.

Inclusions for *every bending* below mean every actual local smooth solution of L_f W=0 on the patch or on a smaller neighborhood where the argument is used. For implications only on a fixed U, use the same hypothesis for all fields constructed there; smooth right inverses on U exist by constant rank and the bundle metrics. All statements concern functions or fields, not just values at one point. Global topology of map spaces plays no role.

## Three hypotheses with different logical strengths

1. **Infinitesimal rigidity** means W=Kf+t with constant skew K and constant vector t for every bending. This immediately implies that every coordinate of every bending lies in A_f.
2. **Bending closure** asks only that W^b∈A_f for all b and every bending. This alone will imply A_f=span_R{1,f^1,…,f^q} without any characteristic condition.
3. **Stable nearby span containment** is one sufficient source of bending closure. Fix an actual bending W. The two maps f_+=f+sW and f_−=f−sW induce exactly the same metric m_s=m+s²(dW)^t dW. On a smaller patch they remain immersions for small s. Suppose for every sufficiently small s the allowed nearby comparisons ensure H_{f_-}(x)⊂H_{f_+}(x). Both covariant Hessians Hess_{m_s} f_±^b are then in H_{f_+}(x), so subtraction and division by 2s give Hess_{m_s} W^b∈H_{f_+}(x). Let s→0. If h_f is surjective, the subspaces on the right converge to H_f; more generally one needs stability of their ranks in this limit. The connections converge as well, so W^b∈A_f. Applying the same argument pointwise on the open patch gives hypothesis 2.

In (3) the *first* endpoint f+sW varies, and so does the common metric. A containment theorem for partners of just one fixed f on its own metric fiber does not assert (3). An open first-endpoint locus on which containment holds for nearby partners is sufficient. The separate assertion that every remote partner g of f has H_g⊂H_f can be used *after* the scalar step to obtain arbitrary-partner rigidity. As an alternative finite-dimensional interface, if all bare fibers of Φ_k over Φ_k(f) satisfy containment and dΦ_k has locally maximal rank at f, every velocity in its kernel integrates to a curve in that finite fiber. Since k≥1 fixes the Christoffel symbols and the jets contain second map derivatives, differentiation of the corresponding coordinate covariant Hessians gives the kernel version of (2) at the point. These are alternative routes, not extra hypotheses to be combined.

## A one-line trace consequence when infinitesimal rigidity is known

For u∈A_f select a smooth ambient field a with

    u_i=〈a,f_i〉,             (Hess_m u)_{ij}=〈a,h_{ij}〉.

The tangent component is fixed by du and the normal component by any smooth right inverse to h^*:N_f→H. Differentiating the first identity gives 〈∂_i a,f_j〉=0, so a is itself a bending. For any constant ambient vector v and real c the field

    W=(〈v,f〉−c)a−u v

is also a bending. Indeed the d〈v,f〉⊙du terms cancel and only (〈v,f〉−c)L_f a remains. If all bendings are ambient Killing, a=Sf+t, hence 〈a,f〉=〈t,f〉 is an affine coordinate function. For the ambient basis vectors e_b each component W_b^b of W_b=f^b a−u e_b is an affine coordinate function as well. Summing gives Σ_b W_b^b=〈a,f〉−q u. Thus u is affine in f. The argument does not require a square-free H, nor does it need a single Killing field to generate all W_b.

## Bending closure alone forces the same conclusion

Suppose only hypothesis 2. For the field a just constructed, every w=a^b belongs to A_f. At a fixed point x set c=〈v,f(x)〉 when applying the product rule to the Hessian of W^b. The terms involving Hess_m〈v,f〉 and Hess_m u are already in H; the coefficient of Hess_m a^b is zero there. Thus d〈v,f〉⊙dw∈H at x. Since df has full rank and v is arbitrary, this says

    λ⊙dw(x)∈H_x for every covector λ, at every x.

One must go further if H contains some full pencil dw⊙T*. Assume dw(x_0)≠0. For *any* smooth scalar test function φ on the patch, form a new bending V_φ. Give it tangent covector 〈V_φ,df〉=φ dw and choose its normal component ν_φ by

    h^*ν_φ=½ (dφ⊙dw)+φ Hess_m w.

The right hand side belongs to H everywhere by the previous two facts. The standard variation identity L_f V=sym∇^m〈V,df〉−2h^*(V^⊥), with unhalved symmetrization, gives L_f V_φ=0 exactly. A constant-rank smooth right inverse for h^* constructs ν_φ. The construction is also local with compactly supported φ if needed.

Given any nonzero covector ℓ at x_0, choose φ vanishing through degree two with third derivative ℓ⊗ℓ⊗ℓ there, for instance (ℓ·(x−x_0))³/6 near x_0. Then V_φ=0 and dV_φ=0 at the point. Its tangent component and the second term in h^*ν_φ contribute nothing to its second derivative. The first term gives the vector-valued Hessian

    Hess_m V_φ(x_0) = ½ ℓ² ⊗ R(ℓ⊙dw(x_0)),

where R is the chosen right inverse at x_0. Derivatives of R or of dw are multiplied by a zero lower derivative of φ and vanish. For real nonzero ℓ and dw, their symmetrized product cannot vanish (equivalently their product in the symmetric algebra is nonzero); its image under a right inverse is nonzero. At least one ambient component of the Hessian is therefore a nonzero multiple of ℓ². Bending closure gives ℓ²∈H at x_0. This holds for every ℓ, forcing H_{x_0}=Sym²T* by polarization, contrary to the hypothesis. We conclude dw=0 for every b and so a is constant. Integrating du=〈a,df〉 proves the claimed scalar affine equality.

In particular closure also precludes an open constant-deficiency piece of h: otherwise choose a nonzero smooth normal field ν in ker h^*, and W=ψν is a bending for every ψ. Its coordinates would be affine in f for every test function ψ, an impossibility on a nonempty neighborhood (or take at a point an arbitrary square Hessian for ψ with ψ=dψ=0, as above). Thus on a constant-rank patch satisfying closure, h is actually onto the normal space and the first and second derivatives of f jointly span the ambient space.

Every bending now has the form Af+b by closure and scalar affine equality. Put B=A+Aᵗ. Then 〈Bf_i,f_j〉=0 and u=½〈Bf,f〉 satisfies Hess_m u=〈Bf,h〉. Hence u=c+〈l,f〉. Differentiating once and using covariant Hessians gives Bf−l orthogonal to df and h; their joint span is the ambient space. Thus Bf=l on the patch, and differentiation once and twice kills B on that same spanning space. Therefore B=0, recovering infinitesimal rigidity. The implication applies to a class closed under *all* actual bendings. It does not claim triviality of an individual bending merely from containment of its own Hessians.

Finally let g be any actual same-metric partner, possibly far, for which H_g⊂H_f on the patch. Its coordinate functions lie in A_f, so g=Af+b. Repeating the quadratic test with B=AᵗA−I yields B=0. Under the alternative direct hypothesis of infinitesimal rigidity, one can omit even full affine span in this last conversion: Bf is a bending, hence Bf=Kf+t with K skew. On the direction space of the affine hull of f, the restrictions of B and K agree; the compressed symmetric bilinear form of B is therefore zero there. The restriction of A is isometric on this space and extends to an orthogonal map of the ambient space.

For comparison with the archived linear proof, if a bending has normal associated tensor (Hess_m W)^⊥ in End(N_f)h, its tangential entries also lie in H. In fact 〈(Hess_m W)_{ij},f_k〉=−〈h_{ij},∂_k W〉 follows by differentiating 〈f_{ij},f_k〉=m_{kl}Γ^l_{ij} along f+tW, using δm=δΓ=0. Thus a theorem forcing that normal containment for *all* bendings on an open patch already yields bending closure. This observation does not independently verify the archive's transverse-history premise.

## A pointwise finite-matrix version

One can replace actual normal-field solvability by Taylor arithmetic. Fix k≥1 and abbreviate Π for any smooth projection from symmetric tensors to a complement of H (one invertible minor provides it). For a vector field V let C_f V mean applying Π to each component Hess_m V. The following are sufficient tests on finite matrices at the point, without integrating any bending:

    ker j^{2k}(L_f V) ⊂ ker j^k(C_f V),
    ker j^k(L_f V) ⊂ ker (C_f V)(x_0).

These are kernel inclusions among linear maps on the same common prolongation order, with unused data allowed. If the second inclusion holds on a neighborhood and the first metric matrix has locally constant rank at order k, then C_f V=M(x) j^k(L_f V) for a smooth matrix M using a rank minor; differentiation gives the first inclusion automatically. The constant-rank fiber interface above is one way to obtain the order-k inclusion on such a patch. Merely asserting (2) for actual smooth solutions without a finite symbol does not, on its own, supply either of these finite tests.

Suppose a scalar jet satisfies Π Hess_m u=0 through order 2k. Pick smooth representatives and choose a, as above, fitting du exactly and fitting the projection of Hess_m u into H. Then 〈∂_i a,f_j〉 vanishes through order 2k. Thus L_f a and L_f W vanish through order 2k for W=(〈v,f〉−c)a−uv. The first matrix test gives j^k C_f a=j^k C_f W=0. Use the product rule (and the term (〈v,f〉−c)C_f a is now known zero through k). It follows that j^k Π(d〈v,f〉⊙dw)=0 for w=a^b. A choice of n constant ambient vectors v gives a local coframe d〈v,f〉; by multiplication by smooth scalar jets this holds with any covector field in place of d〈v,f〉.

Construct V_φ as before but apply the pointwise projection onto H to its prescribed normal right side before applying the right inverse. Now j^k L_f V_φ=0, since the projected-out terms are zero through order k. Its second derivative at x_0 still has the indicated value for each cubic test φ (the value of ℓ⊙dw already lies in H). The second kernel test gives C_f V_φ(x_0)=0; the square contradiction gives da(x_0)=0. In particular j³u equals a constant affine coordinate combination of j³f: differentiate the fitted Hessian once, using da(x_0)=0 and the vanishing residual through order 2k. All operations on a, ν_φ and V_φ in this finite argument are linear right inverses and products of finite jets; smooth representatives justify notation but no actual solution of the bending equations is assumed.

This last implication is a local single-point scalar certificate using prolongations of a first-endpoint matrix. It does not alone convert equality of metric jets of arbitrary distant endpoints into the required higher-order scalar-module containment; a separate stable fiber/metric-image argument is needed for that stronger finite-partner conclusion.

### Raw derivatives suffice for the cubic test

Let F_x(b)=((〈b,f_i〉)_i,(〈b,f_{ij}〉)_{ij}) and e(w)=(w_i,w_{ij}). Subtraction of Γ applied to the first slot identifies im F with the direct sum of arbitrary first slots and H in the covariant second slot. Thus (0,λ⊙dw)∈im F for every λ, and e(w)∈im F, in the preceding argument. Choose a smooth right inverse R on im F by a fixed nonzero minor. The entire auxiliary bending is given by the row operation
[
 V_φ=φ R(e(w))+	frac12R(0,dφ⊙dw).
]
Indeed its first rows equal φ w_i and its second rows equal φ w_{ij}+(φ_iw_j+φ_jw_i)/2. Differentiating only the first rows and subtracting twice the second rows gives L_f V_φ=0 identically. At a cubic test based at x₀ its second derivative is exactly ℓ²⊗R(0,ℓ⊙dw)/2. For finite jets extend R by a smooth projection onto im F, choosing that projection to preserve the first slot (use the splitting by Γ, or eliminate the independent first rows before pivoting on the second rows). With this choice the first-row equations stay exact, and an order-k residual in the second rows contributes to the strain at that same order. This gives the finite test above directly by row elimination without solving any differential equation.
