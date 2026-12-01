# Compactly supported scalar avoidance on one block

Fixed inputs are coordinator Whitney.TaylorPerturbation and own CoordinatorTaylorAdapter plus ScalarParameterAvoidance and the independently authored chartScalarJet. The LocallyFiniteApproximation global theorem takes one-block supported closure, openness and germ invariance as inputs. This application discharges one-block supported closure only. No exact path conflict found.

Namespace GenericRigidity.Jets.ScalarSupportedAvoidance. Write V n=EuclideanSpace ℝ (Fin n), A=primary scalar order-two jets, S=bundled smooth maps M→V 1. X is the standard ℓ² to coordinate-product equivalence; Y is its target inverse.

* dense_block_parameters (hn : 2 ≤ n) (C : CompactChartCover ι (V n) M) (i : ι) (f : S) (P : TaylorPerturbation C i X Y 2 f) : Dense {a : A | ∀ x∈C.block i, chartScalarJet (P.family a) (C.chart i) x ∉ critical n 2}.
* exists_supported_small (hn) C i f (P) (δ : ℝ) (hδ : 0<δ) {N : Set S} (hN : N∈nhds[strongTopology ...] f) : ∃ a : A, ‖a‖<δ ∧ P.family a∈N ∧ (∀ x∈C.block i, chartScalarJet (P.family a) (C.chart i) x ∉ critical n 2) ∧ EqOn (P.family a : M→V 1) f (C.outer i)ᶜ.
* mem_closure_supported (hn) C i f : f ∈ closure[strongTopology ...] {g : S | (∀ x∈C.block i, chartScalarJet g (C.chart i) x ∉ critical n 2) ∧ EqOn (g : M→V 1) f (C.outer i)ᶜ}, under the coordinator cutoff existence hypotheses.

The second theorem will select a coefficient from the ball intersected with the actual strong-neighborhood preimage; the third instantiates the existing compact cutoff family. No global density conclusion.
