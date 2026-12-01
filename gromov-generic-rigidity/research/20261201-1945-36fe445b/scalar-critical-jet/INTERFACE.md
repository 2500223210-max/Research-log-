# Scalar critical coordinate splitting

Compared published heads main and coordinator 33b5523, primary 833c2b9, exceptional 6b73286 and gluing 5a283de; read the paper's rank-deficient row count and the published RankJet and RankFrameBridge. RankJet already enumerates the first/second slots and bounds Hausdorff dimension. This module addresses the exact linear kernel parametrization in the scalar case; it does not recreate its selector, its metric estimate or its chart bridge.

Namespace GenericRigidity.Jets.ScalarCriticalJet. A = OrdinaryJet n 1 s. Selected := {j : JetIndex n s // order j.val=1 ∨ order j.val=2}; Free := its complementary subtype. restriction : A →ₗ[ℝ] (Selected n s → ℝ) reads target component 0. critical := ker restriction.
* span_ne_top_iff_mem_critical J: span ℝ (range (restriction J)) ≠ ⊤ ↔ J ∈ critical n s.
* freeExtension n s : (Free n s → ℝ) →ₗ[ℝ] A is extension by zero on the selected slots; freeEquiv n s : (Free n s → ℝ) ≃ₗ[ℝ] critical n s and range_freeExtension identify its exact image.
* quotientEquiv n s : (A ⧸ critical n s) ≃ₗ[ℝ] (Selected n s → ℝ).
* selectedEquiv {s} (hs : 2≤s) : Fin n ⊕ Sym2 (Fin n) ≃ Selected n s via symmetric powers as exponents. This type-level equivalence records the repeated diagonal pair and each unordered pair for the quotient coordinate count.
* finrank_quotient hs = n+(n+1).choose 2 and codim_gt hs (hn : 2≤n). Test n=s=2, codimension 5.
