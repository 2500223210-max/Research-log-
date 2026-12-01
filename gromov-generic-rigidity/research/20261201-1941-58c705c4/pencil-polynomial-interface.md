# Pencil determinant polynomial interface v1

Owner: root. New Local/PencilPolynomial.lean, namespace GenericRigidity.Local. It implements the actual determinant Δ_f(b,ξ) of Section2 before substitution of rational covariant Hessians. It is independent of external Local/PolynomialRank and of our scalar agent's GraphPencil model intersection proof.

Index columns by Fin r ⊕ (Fin n ⊕ Unit), the first r fixed Hessians, n symmetric products ξ⊙e_i and final b; use an explicit equivalence with Sym2(Fin n) to select a square row basis. The symmetric products may use twice ξ⊙η, which scales the n middle columns by 2 and does not change the coefficient kernel; this normalization is explicit.

Prove the determinant is linear in b, evaluates to the actual matrix determinant, and kills the span of the first r columns. Over the coefficient ring of polynomial H entries, take its ξ coefficients on scalar basis vectors; prove evaluation at H=B gives the coefficient matrix for B. The union of the universal basis-column supports is a fixed finite coefficient index set. This supplies actual polynomial entries to rank-minor transfer; nonzero model minor, rational covariant-Hessian substitution, and generic kernel conclusion are separate forthcoming connections, not premises hidden inside the definition.
