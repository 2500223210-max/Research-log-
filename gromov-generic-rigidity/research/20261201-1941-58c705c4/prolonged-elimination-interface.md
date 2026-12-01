# Polynomial matrix of prolonged, determinant-cleared elimination

Namespace GenericRigidity.Local, module GenericRigidity.Local.ProlongedElimination. Rather than combining map and scalar components into a common index type, store a finite sum of terms (A(F), α), where A is an MvPolynomial in JetVariable n q s and α is a scalar JetIndex n s. Each term means A(F) u_α. The joint jet is explicitly the pair of component tables, so no scalar variable is silently shifted as a map component. Differentiation replaces a term by (DᵢA,α) and (inclusion A,α+eᵢ). This representation proves scalar-linearity at each order by ordinary matrix application. Initial coefficients are computed from det J_I, J and the adjugate of J_I.

```lean
def prolongedMatrix (I : Fin q ↪ DerivativeRow n) (d : ℕ) :
    Matrix ({r : DerivativeRow n // r ∉ Set.range I} × JetIndex n d)
      (JetIndex n (2+d)) (MvPolynomial (JetVariable n q (2+d)) ℝ)
```

Rows use one direction word per multiindex of order ≤d; columns cover scalar derivatives through 2+d. The intended evaluation identity expresses all derivatives of the cleared E_f rows on smooth functions. Equivalence with vanishing of E_f itself will require the selected determinant nonzero at the center and smooth coefficients on the chart. A parameter rank statement still needs the model nonzero minor, or a proof extracting it from a known model kernel.

The open-domain compatibility statement uses the actual derivative rows:
```lean
evaluatedProlongation_kernel_iff_on I d hU hx hF hu hdet :
  evaluatedProlongation I d (jetAt (2+d) F x) *ᵥ
      (fun β => smoothCoordinate u x β.val) = 0 ↔
    ∀ r, VanishesToOrder d (eliminatedOnMaps I F u r) x
```
The domain U is open, F and u are C∞ on U, x ∈ U, and hdet assumes selectedDet I F does not vanish on that chart. Given nonvanishing at a point, continuity permits shrinking to such a chart. The proof compares each prolonged cleared numerator to the original residual via multiplication by the smooth nonvanishing determinant. The intended matrix representation is linear in u by construction at every order.
