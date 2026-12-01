# Scalar rigidity in the statement's one-coordinate Euclidean target

Namespace GenericRigidity. H=EuclideanSpace ℝ (Fin 1), e=(OrthonormalBasis.singleton (Fin 1) ℝ).repr.symm : H ≃ₗᵢ[ℝ] ℝ. Use the published Whitney.postcomposeLinear for f'=e∘f. No existing module path or concurrent ownership found. The source model E may be any real normed vector space, including EuclideanSpace ℝ (Fin n).

* directionalColumn_comp_linearIsometryEquiv (Q : F ≃ₗᵢ[ℝ] G) (d : E ⊕ E × E) (h : E → F) (x : E) : directionalColumn d (Q ∘ h) x = Q (directionalColumn d h x).
* euclideanScalar_motion_of_spanning_derivatives [PreconnectedSpace M] (f g : C∞(M,H)) (hfg : pullbackMetric f = pullbackMetric g) (hspan : ∀ p : M, Submodule.span ℝ (range (fun d => directionalColumn d ((f : M→H) ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤) : ∃ (Q : H ≃ₗᵢ[ℝ] H) (b : H), ∀ x, g x = Q (f x)+b.

The proof must derive equality of both real-valued pullbacks by isometric postcomposition and the real span by mapping the given span under e. Conjugation e⁻¹Qe and the translated vector e⁻¹b transport the motion back. Empty and noncompact sources stay covered. Open-dense existence of the premise and q>1 are independent questions.
