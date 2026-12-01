module

public import GenericRigidity.Local.PolynomialMotion
public import GenericRigidity.Gluing.FromOrdinaryJets

@[expose] public section
noncomputable section
universe u v w
namespace GenericRigidity.Local

open Jets Exceptional MvPolynomial Set
open scoped Topology Manifold ContDiff

/-- A fixed polynomial for each source dimension supplies the local motion germs
on the dense chart locus. Full first/second rank on the covering carriers glues
these germs to one isometry and translation. -/
theorem exists_maximalTarget_atlasMotionPolynomial (n : ℕ) (hn : 2 ≤ n) :
    let N := n*(n+1)/2-1
    let H := EuclideanSpace ℝ (Fin N)
    let t := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin N => ℝ)
    ∃ (s : ℕ) (R : MvPolynomial (JetVariable n N s) ℝ) (hs : 2 ≤ s+1),
      2+(n-2+2) ≤ s ∧ R ≠ 0 ∧
      ∀ {E : Type u} {M : Type v} {ι : Type w} [NormedAddCommGroup E] [NormedSpace ℝ E]
        [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M] [PreconnectedSpace M],
        ∀ (A : E ≃L[ℝ] (Fin n → ℝ)) (c : ι → Whitney.ChartTest E M),
          (∀ x : M, ∃ i, x ∈ (c i).carrier) →
          ∀ (f : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,H), H⟯),
            (∀ i x, x ∈ (c i).carrier →
              ¬ (Matrix.of (fun j a => jetAt (s+1) (fun y => t (f ((c i).chart.symm (A.symm y))))
                (A ((c i).chart x)) a (firstSecondSelector n hs j))).rank < N) →
            Dense (⋃ i, (c i).carrier ∩ {x | eval (Function.uncurry (jetAt s
              (fun y => t (f ((c i).chart.symm (A.symm y)))) (A ((c i).chart x)))) R ≠ 0}) →
            ∀ g : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,H), H⟯, pullbackMetric g = pullbackMetric f →
              ∃ Q : H ≃ₗᵢ[ℝ] H, ∃ b : H, ∀ x, g x = Q (f x) + b := by
  dsimp only
  obtain ⟨s,R,horder,hR,hmotion⟩ := exists_maximalTarget_localMotionPolynomial.{u,v} n hn
  have hs : 2 ≤ s+1 := by omega
  refine ⟨s,R,hs,horder,hR,?_⟩
  intro E M ι _ _ _ _ _ _ A c hcover f hr hd g hm
  apply Gluing.exists_global_motion_of_dense_local_motion_and_chartTest_rank hs A
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin (n*(n+1)/2-1) => ℝ)) f g c hcover hr hd
  intro x hx
  obtain ⟨i, hxi, hnonzero⟩ := mem_iUnion.mp hx
  exact hmotion A f g hm (c i).chart ((c i).subset_source hxi)
    (contMDiffOn_symm_of_mem_maximalAtlas (c i).compatible) hnonzero

end GenericRigidity.Local
