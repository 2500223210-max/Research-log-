# Homogeneous quadratic multiplier relation improves the finite contact budget

Keep the hypotheses of jacobian-balanced-trinomial-point-gram.md: a regular raw two-frame is recovered as a plane from the metric K-jet and a true metric identity has nonzero order-K principal tensor σ there. For K≥2, agreement through S=K+ceil(K/2)−1 suffices for the marked two-frame Gram. This gains one degree over balancing a linear multiplier around two pre-existing fields. When K=2 it proves same-order sufficiency without an assumption on the second derivative of the relation.

In centered coordinates let l=ξ·x, h=η·x. Choose p+q=K−2 with p=floor((K−2)/2). Use the three pairs of scalar multiples of a fixed target vector u with multiplier lists

    φ=l^p (l², lh, h²),     ψ=l^q (h², lh, l²)

and weights (1,−2,1). Their weighted sums of φψ, φ dψ and ψ dφ vanish identically by the relation l²h²=(lh)². The weighted sum of their gradient pairings equals

    −2 l^(K−2) (l dh−h dl)⊙(l dh−h dl).

In particular the same expansion with u replaced by the varying field Tᵗu retains only its squared length times this tensor, including all derivatives of T.

Choose T to match first derivative columns identically and the other selected frame columns as before. If d=S−K, the two strains for any variation multiplier differ by the multiplier times a coefficient vanishing to order d+1. Each multiplier above vanishes to order at least p+2=floor(K/2)+1. Hence with d=ceil(K/2)−1 all individual strain K-jets agree, cancelling the Hessian of the metric identity separately in each pair. Its first derivative now only tests the displayed homogeneous degree-K tensor against σ multiplied by the scalar difference of squared lengths at the mark.

To compute this pairing use that σ(ξ)[ξ⊙v]=0 identically for all v, by tangential variations. Writing derivatives of σ along η, differentiation gives σ'[ξ⊙η]=−σ[η²] and σ''[ξ²]=2σ[η²]. Relative to the normalization for testing l^Kη², the coefficient left by the three terms is 1+2/K+2/(K(K−1))=(K+1)/(K−1). This is nonzero. Choose ξ,η detecting the nonzero σ; varying u forces TTᵗ=I at the mark.

For a test relying on individual strain equality and two nonconstant homogeneous multipliers of orders b,c, the top paired output at order K requires b+c≤K+2. Consequently the smallest field order can never exceed floor((K+2)/2); the displayed choice attains this bound. This is a limitation of this individual-strain order argument, not an obstruction to same-order Gram recovery by the full metric jet.
