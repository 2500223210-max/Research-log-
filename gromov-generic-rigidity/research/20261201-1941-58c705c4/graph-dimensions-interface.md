# Coordinate reindexings in the manuscript dimensions

In GenericRigidity.Graph,
```lean
theorem graph_index_cards (n : ℕ) (hn : 2 ≤ n) :
    let k := n-2
    let N := n*(n+1)/2-1
    Fintype.card (Var k) = n ∧ Fintype.card (Vertical k) = N-n ∧
      Fintype.card (Var k ⊕ Vertical k) = N

theorem exists_model_dimensions (n : ℕ) (hn : 2 ≤ n) :
    let k := n-2
    let N := n*(n+1)/2-1
    ∃ (e : Var k ≃ Fin n) (ν : Vertical k ≃ Fin (N-n)) (τ : (Var k ⊕ Vertical k) ≃ Fin N),
      Nonempty (Local.PencilIndex (N-n) n ≃ Sym2 (Fin n))
```
Individual definitions also give the four equivalences as terms. The last equivalence in this dimensions module may use any enumeration of the symmetric entries. GraphPencilKernel supplies the separate geometric ordering modelPencilEntries e ν. No positivity assumption on N-n is imposed.

The additional numerical bridge model_target_predecessor gives ∃ d, p−1=d+1 ∧ d+2=p under n≥2. This is the normalization needed to instantiate Exceptional.exists_combined_bad_family from the closed-fiber review.
