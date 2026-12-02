module

public import GenericRigidity.Topology.Postcompose
public import GenericRigidity.Padding

/-! # Split linear projections on Whitney mapping spaces -/

@[expose] public section

open Set
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- A right inverse in the target lifts every bundled smooth map. -/
theorem surjective_postcomposeLinear {L : F →L[ℝ] G}
    (S : G →L[ℝ] F) (hS : Function.RightInverse S L) :
    Function.Surjective (postcomposeLinear (E := E) (M := M) L) := by
  intro g
  exact ⟨postcomposeLinear S g, ContMDiffMap.ext fun x => hS (g x)⟩

/-- The component of a smooth map in the kernel of a split target projection. -/
private def sectionOffset (L : F →L[ℝ] G) (S : G →L[ℝ] F)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ :=
  ⟨fun x => f x - S (L (f x)), f.contMDiff.sub (S.contMDiff.comp (L.contMDiff.comp f.contMDiff))⟩

private theorem project_section {L : F →L[ℝ] G} (S : G →L[ℝ] F)
    (hS : Function.RightInverse S L) (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯) :
    postcomposeLinear L (postcomposeAffine S (sectionOffset L S f) g) = g := by
  apply ContMDiffMap.ext
  intro x
  change L (S (g x) + (f x - S (L (f x)))) = g x
  rw [map_add, map_sub, hS, hS, sub_self, add_zero]

private theorem section_project (L : F →L[ℝ] G) (S : G →L[ℝ] F)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
    postcomposeAffine S (sectionOffset L S f) (postcomposeLinear L f) = f := by
  apply ContMDiffMap.ext
  intro x
  exact add_sub_cancel _ _

/-- A split target projection acts openly on the whole strong Whitney mapping space.
Its section through each specified lift is an affine operation with fixed offset. -/
theorem isOpenMap_postcomposeLinear_strong {L : F →L[ℝ] G}
    (S : G →L[ℝ] F) (hS : Function.RightInverse S L) :
    @IsOpenMap _ _ (strongTopology E M F) (strongTopology E M G) (postcomposeLinear L) := by
  let := strongTopology E M F
  let := strongTopology E M G
  apply isOpenMap_of_covering_sections (fun f => postcomposeAffine S (sectionOffset L S f))
    (fun f => continuous_postcomposeAffine_strong S _) (project_section S hS)
  exact fun f => ⟨f, section_project L S f⟩

/-- A split target projection also acts openly in the weak smooth topology. -/
theorem isOpenMap_postcomposeLinear_weak {L : F →L[ℝ] G}
    (S : G →L[ℝ] F) (hS : Function.RightInverse S L) :
    @IsOpenMap _ _ (weakTopology E M F) (weakTopology E M G) (postcomposeLinear L) := by
  let := weakTopology E M F
  let := weakTopology E M G
  apply isOpenMap_of_covering_sections (fun f => postcomposeAffine S (sectionOffset L S f))
    (fun f => continuous_postcomposeAffine_weak S _) (project_section S hS)
  exact fun f => ⟨f, section_project L S f⟩

end GenericRigidity.Whitney
