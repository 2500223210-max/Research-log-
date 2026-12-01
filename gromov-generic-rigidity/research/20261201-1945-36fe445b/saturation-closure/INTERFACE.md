# Frozen saturation certificate interface

Namespace GenericRigidity.Exceptional.SaturationClosure. For variable type σ, index types ι,κ and A=MvPolynomial σ ℝ:

* regularZero (F : ι → A) (S : A) : Set (σ → ℝ) := {z | (∀ i, eval z (F i) = 0) ∧ eval z S ≠ 0}.
* closure_regularZero_subset_of_mem_span F S P m (h : S^m * P ∈ Ideal.span (Set.range F)) : closure (regularZero F S) ⊆ {z | eval z P = 0}.
* closure_regularZero_subset_of_certificate [Fintype ι] F S P m H (h : S^m * P = ∑ i, H i * F i) : closure (regularZero F S) ⊆ {z | eval z P = 0}.
* product_certificate_of_patches [Fintype κ] (T : κ → Set (σ → ℝ)) (P : κ → A) (hne : ∀ j, P j ≠ 0) (hvan : ∀ j, T j ⊆ {z | eval z (P j) = 0}) : (∏ j, P j) ≠ 0 ∧ closure (⋃ j, T j) ⊆ {z | eval z (∏ j, P j) = 0}.
* product_certificate_of_saturated_patches [Fintype κ] (F : κ → ι → A) (S P : κ → A) (m : κ → ℕ) (hne : ∀ j, P j ≠ 0) (hcert : ∀ j, S j ^ m j * P j ∈ Ideal.span (Set.range (F j))) gives the same product conclusion for T j=regularZero (F j) (S j).

Remote branch inventory and current local coordination files disclosed no existing SaturationClosure namespace/file at assignment. The goal is soundness of supplied certificates. The paper's bad fiber uses an ordinary topological closure in jet coordinates; the paper's separate semialgebraic closure dimension theorem is outside the interface.
