# Representation obstruction for the one-sided rank-three model

Write k=n−3, X=RP^{k+2}, Z=P(ker B)=RP^{k−1}. Suppose the tube is the tautological real line over X, with O(k) acting on the null coordinates in R³⊕R^k and trivially on the line coordinate before the projective identification (x,t)~(−x,−t). At z=[e_k]∈Z, O(k−1) fixes z and fixes the four tangent vectors from the three support-coordinate directions and the line direction. The central element −I_k fixes every point of Z and acts by −1 on these four directions. The even/odd decomposition here refers to the action of this central element, not antipodal parity of arbitrary functions on the whole tube.

For any O(k)-equivariant immersion into a Euclidean representation, the negative central subrepresentation must have four linearly independent O(k−1)-fixed vectors at z. Decompose into irreducibles. Irreducibles admitting an O(k−1)-fixed vector occur in the functions on the sphere (O(k)/O(k−1)); these are the spherical-harmonic representations H^ℓ, each with one invariant vector, and −I acts by (−1)^ℓ. For k≥3 each odd summand has dimension at least k. The negative portion of the target therefore has dimension ≥4k.

The image of Z lies in the positive central representation. By transitivity and equivariance, a nonconstant map on Z needs a nontrivial even H^ℓ with ℓ≥2, of dimension at least k(k+1)/2−1. Consequently the required total ambient dimension satisfies

    D ≥ k(k+1)/2−1+4k = n(n+1)/2 + k−7.

For n≥11, this excludes every such equivariant immersion into the critical dimension, without even imposing isometry. The same argument works for an affine isometric action after centering at a fixed point of the compact action. It does not prove nonexistence for arbitrary isometric immersions. Averaging an arbitrary immersion into a Hilbert-space equivariant immersion does not preserve target dimension.

# Principal symbol for the two-sided free-core smooth Cauchy problem

Put d=n−1, take U in a hyperplane with constant perpendicular unit V, and h'_0=0. At the core the d(d+1)/2 spatial normal forms b_ij give a basis of the full tube normal space. Mixed normal forms b_it vanish. Express b_tt=S^{ij}b_ij, summing over all ordered i,j (using the conventional corresponding Gram inverse). Gaussian evolution gives <b_tt,b_ij>=−h''_ij/2. The stresses are the d mixed forms and the remaining combination corresponding to tt−S. On tangential 1-form unknowns (v_i,v_t), the principal system for the linearized metric operator, modulo the algebraic normal part, reads

    τ v_i + ξ_i v_t = 0 (i=1,…,d),
    τ v_t − S^{ij} ξ_i v_j = 0.

Its characteristic polynomial is τ^{d−1}(τ²+S(ξ,ξ)). If S has a positive direction, the real-tangent Cauchy problem at this realization already has a pair of nonreal principal roots. If S negative definite, the displayed frozen symbol is symmetrizable and has real roots. This calculation diagnoses a limitation of using smooth evolution with the fixed initial core. It neither suffices to prove nonlinear smooth well-posedness nor rules out alternative smooth core data.
