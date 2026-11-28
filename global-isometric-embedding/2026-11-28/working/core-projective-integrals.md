# Integral restrictions from projective parity and monodromy

Let X=RP^d, d=n−1, be one-sided in an isometrically immersed Gaussian tube dt²+h_t with h'_0=0. Upstairs on the sphere, the initial unit velocity V=F_t is odd and U=F|_X is even. Set A=F_tt. All covariant tensors below descend when paired. Then

    k:=V* g_{S^{N−1}}=dV·dV=h''/2+<A,B_U>.

For every embedded linear projective subspace Z=RP^j⊂X, 1≤j≤d,

    ∫_Z Jac_j([V]|_Z) dvol_Z ≥ Vol(RP^j,g_unit).               (1)

The domain density times Jacobian is intrinsic to k|_Z; any auxiliary positive definite metric can be used to compute it. In particular, for j=d this is the integral of √det_h(k) against dvol_h.

An elementary proof avoids normalization of Crofton constants. Restrict upstairs to S^j and choose a uniformly random (j+1)-plane L in R^N. With probability one the orthogonal projection of V into L never vanishes, by transversality (V(S^j) has dimension at most j and the orthogonal projective complement has codimension j+1). Normalize the projection to a map S^j→S(L). This map is odd, hence has degree one modulo two, and its integrated absolute Jacobian is at least Vol(S^j). For any unit v and tangent j-plane E⊂v⊥, the expected absolute j-Jacobian of normalized orthogonal projection on E is a constant independent of v,E by rotational invariance. Testing the standard great-j-sphere shows the constant is exactly 1: the restriction of almost every projection to its ambient (j+1)-plane is an invertible linear transformation, inducing a diffeomorphism after unit normalization. Tonelli justifies the expectation even before its finiteness has been shown. Applying the Jacobian chain rule and taking expectation proves (1). This also applies to arbitrary smooth odd maps, with no immersion hypothesis.

The round spectral inequality gives the particularly simple energy test

    ∫_X tr_round k dvol_round ≥ d Vol(RP^d,g_unit).

Equality forces V(x)=Jx for a linear isometry J:R^{d+1}→R^N: odd spherical harmonics have least degree 1, and |V|=1. Then <dU,V>=0 and <dU,dV>=0 force dU perpendicular to the entire fixed J(R^{d+1}); thus the core isometrically embeds in a translated R^{N−d−1}=R^{d(d+1)/2}. This strong equality case does not imply equality for an arbitrary tube immersion.

For a closed full M=RP^n equipped with the unit round metric, an exact immersion F, mean curvature vector U=tr B (without averaging by n) and shape operators satisfy the two global spectral moment inequalities

    ∫|U|² ≥ 2(n+1)n Vol(M),
    ∫(|D U|²+|A_U|²) − [2(n+1)+4(n+3)]∫|U|²
                   +8(n+1)(n+3)n Vol(M) ≥ 0 .

Indeed ΔF=U with the negative Laplacian convention and dU splits into tangent −A_U and normal D U. Every coordinate of F lifts to an even function on S^n; the first two positive eigenvalues are λ₂=2(n+1), λ₄=4(n+3). Apply positivity of λ(λ−λ₂) and λ(λ−λ₂)(λ−λ₄) on this discrete spectrum. Analogous higher trace identities follow by choosing further neighboring even-spherical eigenvalues. These are tests on Gram solutions after reconstructing D; no intrinsic upper bound forcing a contradiction is currently known.
