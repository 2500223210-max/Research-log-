# Finite Gauss planes and finite Gauss Grams have exactly the same general range

Fix n≥2, p=binom(n+1,2), a rank r normal Gram and m=p−r≥1. Write E=S²V, U=S⁴V, J⊂E the m-plane kernel of the Gram, and J², JE for the images under ordinary polynomial multiplication. For the generic rank-r positive Gram the following are equivalent:

* the normal Hessian plane has finitely many possible values over its generic Gauss data;
* the entire normal Gram has finitely many possible values there;
* for a generic m-plane J the multiplication Sym²J→U is surjective.

Thus allowing a continuum of Grams on a finite list of Hessian planes does not enlarge the generic two-jet finite-sheet range. This statement allows isolated global alternative branches and makes no degree-one claim.

**Tangent computation.** The kernel of the linear Gauss projection on symmetric bilinear forms on E is U*, acting through multiplication E⊗E→U. At rank r with kernel J, the tangent to the rank-r symmetric matrices consists of forms vanishing on J×J; the tangent to the fixed-kernel stratum must vanish on J×E. Thus the dimensions of the two infinitesimal Gauss fibers (unrestricted and fixed kernel) are dim U−dim J² and dim U−dim JE, respectively. Their difference dim JE−dim J² is the generic dimension of motion of J along a fiber by the constant rank theorem, applied simultaneously to the Gauss and joint Gauss-plane maps. Positive semidefinite rank r is an open real chart in the fixed-signature locus. Consequently positive differential dimension generically gives actual local families of positive Grams with varying planes. In the zero-dimensional case a generically finite algebraic map is finite-to-one on a dense open in its image; special lower-rank Grams do not add a dominant exceptional family, since the closure of the rank-r Gram variety is irreducible and the lower-rank locus is proper. In interpreting this as a metric two-jet criterion, fix a regular first jet and the tangential Hessian prescribed by the metric first jet. The remaining second metric compatibility after allowing the tangent cubics is precisely the Gauss equation.

**Three-block covering argument.** Partition the n variables as equally as possible into three blocks (permit an empty block). Let J₀ be the span of the m₀ quadratic monomials with their two indices in the same block; repetitions are included. Every quartic monomial has an internal pair, so J₀E=U. With balanced blocks, m₀≤(n+1)(n+2)/6, and therefore binom(m₀+1,2)<binom(n+3,4) for n≥2: after applying the bound this reduces to (n+1)(n+2)+6<3n(n+3).

If m≥m₀, the generic JE=U by this witness and a minor. In particular dim JE=dim J² is exactly J²=U. If 1≤m<m₀, choose uniformly an m-element subset of the monomial basis of J₀. Designate one internal quadratic divisor of each quartic monomial. The probability its designated divisor is selected is m/m₀. The expected number of distinct covered quartic monomials is at least (m/m₀)dim U. Thus on a nonempty generic open,

    dim JE ≥ (m/m₀)dim U > m(m₀+1)/2 ≥ binom(m+1,2) ≥ dim J².

No Jacobian computation, Hilbert-series conjecture or field-degree hypothesis enters this all-m argument. It additionally gives a quantitative lower bound on the number of moving plane parameters in the small-m range.

**Consequence.** For each actual n, binom(m+1,2)≥binom(n+3,4) is a necessary condition for finite planes. The condition is sufficient wherever independent multiplication results prove maximal row rank, including previously certified second-order ranges. In scaling r/n² with n→∞ the necessary upper constant is 1/2−1/√12. No claim of finite-n sufficiency from dimension counting alone is made. The three-block argument transfers any previously proved sharp multiplication threshold verbatim to the finite-plane question; it does not supply the deep high-density multiplication surjectivity on its own.
