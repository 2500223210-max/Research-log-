# Completed formal finite type versus an actual smooth connection

The following counterexample applies even if the hypothesis quantifies over every formal tail of every admissible finite jet. Coefficients are differential polynomials of order two in an unrestricted scalar smooth input. It distinguishes a regular universal symbol computation before specialization from a computation in the individually completed rings.

## Counterexample including the universal quantifier

Use one real coordinate t and an arbitrary input a. Put b=t³a′−2a and consider the three homogeneous linear equations on an unknown u

    (a∂_t−1)u=0,     b u=0,     b′ u=0.

For every center t₀ and every formal series a in z=t−t₀, the left module over C[[z]]⟨∂_z⟩ has no nonzero characteristic. No condition on the two-jet or higher tail of a is needed. If a is a unit, the principal symbol of the first row already forces ξ=0. If a is formally zero, that row is −1. Otherwise ord a=s≥1. At t₀≠0 the term t³a′ in b has order s−1, so take d=b. At t₀=0 one has ord b=s and ord b′=s−1, so take d=b′. In either case ord d<s. The left ideal contains multiplication by d and contains

    (a∂−1) − (a/d) ∂∘d = −1−(a/d)d′.

This is a unit because a/d lies in the maximal ideal. Thus the module is actually zero at these formal germs. If there must be nonzero universal solutions, right-compose every row with ∂. All constants now solve the equations; the same identities give ≤first order at the formerly zero modules and ≤second order in the unit case.

Nevertheless choose a(t)=exp(−1/t²) for t>0 and 0 for t≤0. Now b=b′=0 on a whole interval, as smooth functions. Set u=0 for t≤0 and, for 0<t<1, set

    u(t)=exp(−∫_t^1 exp(1/s²) ds).

Then u′=u/a, so it solves every equation. It is smooth and flat at 0 but positive on the right. For example the integral over [t,2t] is at least t exp(1/(4t²)). Each fixed derivative of u is u times a finite sum bounded by C t^(−N)exp(C/t²), by repeated differentiation, and therefore vanishes faster than every power. The primitive of this u gives the same failure modulo constant solutions in the right-composed variant.

Thus even a fixed ordinary condition G equal to the entire raw jet space, valid for all formal inputs of this differential-polynomial family, does not justify smooth propagation from empty nonzero completed characteristic alone. This is not a counterexample to geometric bending rigidity; an argument using additional structure of the geometric system remains possible. If explicit t dependence is undesirable in a coefficient model, replace t by an independent input s with s′≠0 and replace b by s³a′−2s′a; at a simple zero of s the same order calculation holds, and taking s=t gives the displayed smooth example.

## Precisely where the linear readout fails

Even a uniform finite pointwise determination order can fail to yield a locally bounded readout. Along the exhibited smooth path the first two jet equations coming from L=a∂−1 have matrix on (u,u′,u″)

    [ −1    a       0 ]
    [  0   a′−1     a ].

The difference in rank between the columns for orders ≥1 and the columns for orders >1 is one on both sides and at 0. Thus u′ is determined from u for every projected solution jet. Its unique coefficient where a>0 is 1/a, unbounded at the interface; the rank of the nuisance u″ column drops at 0. Replacing jet uniqueness by infinitesimal annihilator language does not remove this discontinuity.

A sufficient smooth criterion at an actual coefficient germ is as follows. Let a finite ordinary prolongation have coefficient matrix on unknown derivatives through N, and fix d≤N. Suppose the columns of order >d have locally constant rank, and adjoining the order-d columns increases that rank by their full number. Locally split off the nuisance column image by a smooth projection and left-invert the remaining full-column block. Every true solution then satisfies a system expressing all order-d derivatives smoothly in j^(d−1)u. This gives a smooth first-order determined system for that finite state and ordinary ODE uniqueness along paths. A single fixed nonvanishing pivot together with polynomial rank upper bounds known identically is enough. The raw order needed to check such a pivot must be included unless one proves that it follows uniformly from the originally allowed jet G.

## A stronger universal-module condition that does suffice with only G

One may work before substitution in a ring R of differential-polynomial coefficient functions localized at a fixed finite-jet test G, with differentiations extended by the total derivative rule. If the actual universal differential module is generated over R by finitely many derivative states, with every first derivative of every state expressible over R in terms of those states, the universal identities specialize to every smooth input with G≠0 as actual smooth identities. Higher derivatives of the input may occur in numerators; the required nonvanishing denominators involve only G. In particular a graded presentation proving that sufficiently high homogeneous symbols vanish in the universal associated graded module over R[ξ] gives finite generation by descending the order filtration. It is not enough that this happen after separate specialization into C[[z]] for every formal input.

A useful algebraic formulation is uniform annihilation on the universal projective symbol space. For a finitely generated graded symbol module (generated in degree zero suffices), if its localization at every ξ_i is zero over R_G, each ξ_i to a fixed power kills its finitely many generators. A monomial of sufficiently high degree then kills all of them, producing the required finite state. This elementary step needs no Noetherian assertion on the infinite raw-jet coefficient ring. The nontrivial issue is proving that universal localization statement before formal specialization; the counterexample shows it is an extra hypothesis, even with analytic differential-polynomial dependence on the raw input variables.

The counterexample works on every source dimension without restricting the input tails to depend on t alone. Add coordinates y and the equations ∂_(y_i)u=0; allow arbitrary a(t,y). If a(t₀,y) is not identically zero but a(t₀,0)=0, choose a transverse derivative ∂_y^β a that is a unit. Repeated commutation of a∂_t−1 by the transverse equations gives (∂_y^β a)∂_t, hence finite type. Otherwise, for nonzero a write a=z^s c with s≥1 and c(t₀,y) not identically zero. Choose β making ∂_y^β c a unit. The multiplication operator d=∂_y^β b′ at t₀=0, or d=∂_y^β b at t₀≠0, belongs to the left ideal by transverse commutations and is z^(s−1) times a unit. The preceding unit elimination works unchanged. The real counterexample is independent of y.

By contrast, for actual analytic operator coefficients the analytic local ring has faithfully flat formal completion. On any finite-order prolongation, analytic row modules and their order filtrations therefore commute with completion. For a formal finite-order identity the relevant ordinary row module involves only a finite number of prolongations; membership after completion descends by faithful flatness. Equivalently the analytic filtered differential module inherits vanishing of its high-degree associated graded components. This gives the finite state with analytic coefficient germs and applies to smooth unknowns. In a midpoint bending argument an analytic hypothesis on the original first map by itself does not imply analyticity of the midpoint coefficients for an arbitrary smooth comparison.

## Pure first-order regular-symbol version

In source variables (t,y) take unknowns U,V and four potentials Z_c, indexed by c=b,yb,b_t,yb_t. Impose

    h=U_t,   U_y=0,   V_t=yh,   V_y=a h,   dZ_c=c h dt.

Here h is notation for a derivative, not an additional unknown. These are pure homogeneous first-order equations with no zero-order term. For every input a their admissible first derivatives form exactly a line parametrized by h: the raw first-order rank is constant throughout the entire jet space. Constants are universal solutions.

Commuting mixed derivatives gives h_y=0 and (a∂_t+a_t−1)h=0. For each Z_c it gives c_y h=0; subtracting y times the first equation of each pair from the second gives bh=b_t h=0. The same formal argument applies at every center for every arbitrary multivariate formal input. In the finite positive t-order s case the auxiliary multiplier d has t-order s−1: when s=1 it is a unit; for s≥2 the newly present a_t has zero constant term and does not affect the preceding unit elimination. If a(t₀,y) is nonzero with zero value at the marked point, transverse commutations produce a new first-order relation for h with unit leading t coefficient as above. The resulting formal module generated by h is finite over the coefficient ring; adjoining U,V,Z_c preserves finiteness because all their first derivatives are already multiples of h. In the actual flat example set U=u(t), V=y u(t) and take the four potentials to be zero. This gives a smooth nonconstant solution identical to zero on the half-space. Even regularity of the original pure first-order symbol bundle for the entire input family therefore does not supply the missing uniform prolongation control.
