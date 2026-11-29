# A local triharmonic isometric cone, including an edge-metric counterexample

Let X∈R³ be nonzero, r=|X| and ω=X/r. With the Frobenius product on real trace-free symmetric 3×3 matrices, put
\[
 \Phi(\omega)=\sqrt{3/2}(\omega\omega^t-I/3),\qquad
 C(X)=\big(\sqrt{2/3}\,r,\quad r\Phi(\omega)/\sqrt3\big)\in\mathbb R^6.
\]
The trace-free factor has dimension five. Since |ωωᵗ−I/3|²=2/3 and δ⊥ω implies |δωᵗ+ωδᵗ|²=2|δ|², Φ has length one, its differential is perpendicular to Φ, and its pullback metric is three times the round metric. The radial derivative of C has norm one, and the angular metric is r² times the round metric. Thus C is an isometric immersion of the flat punctured three-space. Its components are real analytic there. In particular its first component r is not a polynomial on any open ball.

Each trace-free angular component is a degree-two spherical harmonic. In three dimensions
\[
 \Delta(r^aY_l)=[a(a+1)-l(l+1)]r^{a-2}Y_l.
\]
For l=0,a=1 the second application vanishes, and for l=2,a=1 the third application vanishes (the successive coefficients are −4,−6,0). Thus Δ³C=0. Δ²C is not identically zero. The angular components together with the radial component span six target directions on every open set: a vanishing homogeneous linear relation would give a constant plus a spherical harmonic quadratic zero on an open spherical patch, hence both are zero. Constants cannot cause an affine relation since radial scaling varies on an interval.

Straight spectator axes give, in particular, a local R⁴→R⁷ triharmonic isometric immersion of the flat metric which is not polynomial. A source translation places the cone singularity outside any specified bounded source ball. No global regular extension across the cone vertex is claimed. This refutes a local substitution of Δ³g=0 for harmonicity in a general finite-target polynomial-metric truncation principle, including for a constant full metric.

**Actual six-edge metric.** At t=0 the four-axis edge graph used in exact-two-harmonic-branches-at-quadratic-fiber.md has identity horizontal components and six quadratic edge coordinates. Replace any three of the four active horizontal coordinates by C applied to them (with its vertex translated if necessary), and keep the other horizontal coordinates and all six edge polynomials unchanged. The target dimension is n+9. The pullback is exactly the same edge metric, including all mixed coefficients. On every local four-variable active leaf the comparison is componentwise triharmonic but nonpolynomial. Consequently local finite polyharmonicity cannot be substituted for active harmonicity in the unrestricted-target leaf classification. This does not exhibit such a comparison at t=0 in target n+6.

At t=±1 the core consumes seven ambient dimensions. If n≥7 one may instead replace three spectator coordinates by C in the remaining spectator complement. This attains precisely n+6, preserves the full metric and gives a local nonpolynomial triharmonic comparison. This example remains harmonic in the four active coordinates; it is among the variable-spectator products already classified by leafwise-core-fiber-and-polyharmonic-extension.md. Neither construction contradicts the complete-active-leaf Fourier argument, nor do they settle local biharmonic rigidity. The counterexamples require only finite order three.

**Obstruction to a biharmonic version of this cone construction.** Suppose all components of a degree-one homogeneous cone map on R³ minus the origin are smooth on the entire unit sphere and biharmonic. The radial formula twice gives on S² the operator Δ_S(Δ_S+2), so the angular components have only degrees zero and one. Write the map as ar+BX. For its differential to be isometric, all tangent vectors δ⊥ω must satisfy |Bδ|=|δ|, hence BᵗB=I by letting ω vary. Radial length then forces |a|²+2〈a,Bω〉=0 for every ω, giving a=0. This exclusion concerns homogeneous cones with global angular smoothness; it says nothing about general local biharmonic immersions.
