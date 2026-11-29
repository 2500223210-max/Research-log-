# Formal projected midpoints over arbitrary characteristic-zero fields and quantitative finite contact

Session 2113, base 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. Independent check of the formal extension of directional-speeds.md (blob 46808da870b7ce42d91664dc3a4b955de4a32ad6), including a direct algebraic proof of finite contact. New result author-checked, pending independent fixed-version review. Work on a parametrized n-dimensional germ with n≤q=n+r<n(n+1)/2; use the fixed rational q+1 directions of that note. For any field k of characteristic zero put A=k[[x₁,…,x_n]], with maximal ideal m. The target uses the nondegenerate standard symmetric bilinear form, without a complex conjugation or any ordering of k. Subscripts denote ordinary partials; ≡_b means equality modulo m^(b+1). Constants and orthogonal matrices are over k itself.

Let K be a bound for the highest measured jet order used in the projected-row test (K=n²−1 suffices). Impose the rational open condition on the **constant marked jet** of f, including the projected q-column frame, symbol and common-radical minors. Then:
* if Y_f=Y_g as power series, g=Qf+b for one Q∈O(q,k), b∈k^q;
* quantitatively, for any d≥2 it is sufficient that Y_f≡_L Y_g with L≥2K+max(1,d−2) to have j^d g=j^d(Qf+b).
The second endpoint may be arbitrary. The additive order bound is sufficient only; no minimality is asserted. Finite input jets can be extended arbitrarily as series to run this argument. The d=0,1 conclusions follow from d=2.

**Universal polynomial row test over the base field.** Take the least-total-degree measured identity over Q, which exists there by the polynomial parameter count over Q. Its nonzero top partial after substitution is likewise a rational polynomial open. Directions, model Hessians, cofactor rank tests and raw jet variables are rational; a rational open can be kept using chosen nonzero witness minors. Thus all tests and implications below extend to any k of characteristic zero. Let R_z have columns consisting of the q derivative rows of z, transposed, in the module A^n⊕A^(q+1):
```
r(u)=(du, π Hess u),     E_f = im R_f .
```
The top two coefficients in directional-speeds.md give a polynomial matrix C(j^K Y) with
```
C(j^K Y_z) R_z = 0
```
identically on all map jets. In more detail, equate the coefficients in ξ of λ_top(ξ)π Hess u −〈S_(top−1)(ξ)ξ,du〉=0 for each scalar coordinate. The identity S_top(ξ)ξ=0 used in its derivation first holds on full-rank map 1-jets by varying all coordinates; since it is polynomial in raw map jets it holds identically on all maps. The two-coefficient identities then also hold on arbitrary singular z by the same polynomial principle. At a good first jet the nullspace of C is precisely its q-dimensional E_f. Over A select the fixed full-rank minors which remain units, and solve the corresponding rows to see that E_f is a free direct summand and equals the kernel of those selected rows. This remains true modulo every m^j including at nilpotent jets. The vertical part of E_f equals K_f=π{(a·f_ij): a·f_i=0}, of rank r; its complementary and common-radical tests persist by unit minors.

Polynomial identities apply coefficientwise to formal series by substitution of their differential jets. Hence no evaluation at an actual neighboring point is necessary. If one instead wishes to reproduce a point-centered monomial test literally, use independent variables X and y and the Taylor homomorphism f↦Σ (∂^I f)(y)X^I/I! into Frac(k[[y]])[[X]]; never substitute a nonzero scalar point into an arbitrary unital formal series. The module proof below does not even need this Taylor re-centering.

**Row comparison with finite loss.** If f is good and Y_g≡_L Y_f, then C(j^K Y_g)≡_(L−K) C(j^K Y_f). For L≥K the polynomial identities and fixed pivots give
```
r(g^b) ∈ E_f  modulo m^(L−K+1), for every b .
```
Here and below membership modulo an ideal is membership in the image after quotienting the free ambient module by that ideal. There is no comparator-rank assumption and no finite fiber smoothness assumption. If a row r(u) belongs to E_f to order h, choose a∈A^q matching its gradient *exactly* and its projected Hessian through order h. Indeed first take the approximate simultaneous coefficient, then apply an A-linear right inverse of dfᵗ to its gradient discrepancy in m^(h+1); this correction cannot change Hessian matching through h. The correction uses the full row rank of df at the marked point, not nondegeneracy of the induced metric on a possibly isotropic tangent space.

**Midpoint transfer.** Let W∈A^q with π sym〈df,dW〉≡_h0, h≥K. Then Y_(f+tW)≡_hY_(f−tW) exactly by cancellation of the t² terms. Choose t∈k nonzero so f+tW stays good at its marked jet. This just avoids finitely many roots of polynomials in t which are nonzero at t=0, and k is infinite. Row comparison gives E_(f−tW)⊆E_(f+tW) modulo m^(h−K+1). Addition now gives E_f inside the same projected row module. Both E_f and E_(f+tW) have rank q with a unit q×q minor. Over the quotient their inclusion is equality: writing R_f=R_plus D and taking an invertible q-row minor on the left forces det D to be a unit. Subtracting the rows yields E_W⊆E_f through order h−K. This argument works exactly over A if the speed tensors agree as full series. It uses no analytic convergence, interval around t=0 or infinitesimal-to-exact existence theorem.

**No point-dependent centering constant.** For the scalar a chosen above, π sym〈da,df〉≡_h0 follows by differentiating du=a·df and using the projected Hessian match. Thus a is itself an approximate projected infinitesimal bending. For any constant v put
```
W=(v·f)a−u v .
```
Its linearized measurement is (v·f)π sym〈da,df〉, so *both* a and W obey the preceding midpoint transfer. Put l=h−K. For each b the exact ordinary product identity for rows is
```
r(W^b) − (v·f) r(a^b) − a^b r(v·f) + v^b r(u)
   = (0, π[d(v·f)⊙da^b]).
```
Every term on the left lies in E_f modulo m^(l+1), since this is a module over the quotient ring. Thus the right hand lies in its vertical part K_f through l. A coefficient representing a vertical vector can be made exactly normal modulo that ideal by the same right-inverse correction for its vanishing gradient. The covectors d(v·f) span locally over A as v ranges over finitely many constant ambient vectors. The stacked *linear* test on c given by π(δ⊙c) modulo K_f for those covectors is injective at zero by the common-radical condition, hence has a left inverse from a unit minor over A. It follows that
```
da ≡_l 0 .
```
This linear statement is valid over the truncated ring; vanishing of a square alone would not imply vanishing there. No variable center c=v·f(x) and no substitution x↦an arbitrary point was used. With exact rows and field equations one gets da=0 as formal series by the identical argument or by letting l grow.

**Full congruence through d.** Let h=L−K, l=L−2K. For each coordinate of g let the chosen coefficient vectors be the rows of a square matrix T (only a list of scalar row coefficients). Then dg=T df exactly, the projected Hessian residual is ≡_h0, and dT≡_l0 by the scalar result. Apply it once more to the scalar u=(gᵗg−fᵗf)/2 with the *specific* coefficient c=Tᵗg−f. Indeed du=c·df exactly, and its projected Hessian discrepancy equals the measured difference Y_g−Y_f plus the contractions of g with the projected second derivative residuals; both are ≡_h0. Therefore dc≡_l0. Since
```
dc=(dT)ᵗg+(TᵗT−I)df ,
```
we get (TᵗT−I)df≡_l0. If l≥1 then at zero C=T(0)ᵗT(0)−I kills f_i; differentiating once and using dT(0)=0 shows it also kills f_ij. Their spanning property gives C=0. No positivity or inverse of a singular comparator was needed. In characteristic zero dT≡_l0 implies T≡_(l+1)T(0) by coefficients, and dg=Tdf then implies g≡_(l+2)T(0)f+b, with constant b fixing the value. Taking l≥max(1,d−2) proves the bound. The exact-series version follows likewise with dT=0 and T a constant matrix. It is not necessary to choose a different Q at each order for the exact conclusion.

**An alternative compactness proof when only existence of a finite bound is wanted.** Fix d≥2 and good first-jet witnesses. Failure of one ambient orthogonal motion at d is detected by a nonzero Gram difference between two positive-order derivative columns of orders ≤d, because those first-endpoint columns span k^q and the ambient form is nondegenerate. Precisely, choose a basis among them: if all Grams coincide, its Gram minor is nonzero over k, so the corresponding columns at g are also a basis; the induced linear isometry maps every remaining column by its pairings with that basis. This holds over algebraically closed fields too, regardless of individual isotropic vectors. Suppose no uniform finite input order worked. There are finitely many Gram pairs, so along an unbounded sequence of counterexample orders keep one fixed pair with nonzero discrepancy. Likewise retain one fixed chart of finitely many polynomial-good minors if the open was a union of charts. In the Q-polynomial ring with countably many formal jet coefficients of f,g and auxiliary scalar variables, impose all coefficient equalities Y_f=Y_g, and invert the fixed good product and the chosen nonzero Gram discrepancy using new inverse variables. Every finite subsystem has a realization from sufficiently large counterexamples (over any characteristic-zero fields; the field need not stay fixed). Therefore the full ideal is proper, since an identity 1 in it uses finitely many equations. Its quotient by a maximal containing ideal is a characteristic-zero field. The coordinate classes now give a pair of formal series there with equal speeds, good first jet, and contradictory Gram discrepancy. This gives finite determinacy abstractly without topology of a bounded-real-coefficient space. The explicit bound above avoids even this compactness argument. Neither proof asserts that finite noncongruent jets automatically extend to equal-speed germs.
