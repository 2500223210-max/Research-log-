# Concurrent jet interfaces: aggregate import compatibility

**Finding.** The three bundles cannot be imported into a single Lean environment unchanged. The seven local files have distinct paths from both other branches' new files, but the local declarations have twelve public name clashes with the 1941 branch and two with the 1946 branch. The two other branches also assign different sources to the same module path and share one public declaration name in that module.

## Fixed inputs and procedure

| Label | Exact ref read | Records read at that ref |
|---|---|---|
| 1941 | origin/lean-jet-algebra-20261201-1941-58c705c4 at 87df046f42e62460684752d3eba177b4ca66ab14 | danus/workers/20261201-1941-58c705c4/{SESSION.json,TASK.md,HANDOFF.md}; handoff identifies its code checkpoint 051c0bf39cb3e888c8a4df2e1ee64739193cf2dc and draft PR #1 |
| 1946 | origin/lean-jet-bridges-20261201-1946-1b6d799e at 7794e3850f926349770c6c008b3801dd0138f04f | danus/workers/20261201-1946-1b6d799e/{SESSION.json,TASK.md,HANDOFF.md}; handoff text remains the registration snapshot even though the branch tree contains source |
| Here | local registered 20261201-1945-36fe445b, draft PR #2 stage 1 a14665f9279663657b4a04e735eb835655d1db75 plus current fixed source hashes below | Jets/Ordinary, MetricPolynomial, MetricJet, FiniteDeterminacy; Algebra/ScalarModel, ScalarDimension, FiniteJetKernel |

I read the branch files with git show without checking out, merging, or editing any sources. I compared explicit public declaration names using their enclosing namespace, then checked the colliding signatures and definitions against the source. Compared 1941's jets Basic, Taylor, Dimension, Metric, PolynomialDetermination, PolynomialRelation, RelationDerivative and scalar ScalarModel/ScalarJet; compared 1946's Coordinates, Metric, RelationDimension and ScalarKernel. The common baseline ScalarWeights source is one shared module, not a new independent declaration. Names of unrelated global topology/gluing/padding files are outside this inventory. Private names are module-qualified in the kernel; the local private coeff_euler therefore does not collide with 1941's public GenericRigidity.ScalarModel.coeff_euler. No branches' proofs are treated as this team's proof or independently verified by this inventory.

Local source SHA256 list:

```
3da70b958f9edbeac16d38dc81af3ce312585c93dc3609f6659648706a793fb7  Jets/Ordinary.lean
3f8d71afd102ce4dc46037ffaccd468fd02c02d0e3cd648a22f5b69ba0a1f6c7  Jets/MetricPolynomial.lean
ded16905ad4ab8cd52eae44ea47e1d5922bd4dbdb762f863c9469aa27b2a90f3  Jets/MetricJet.lean
96c876f6dfaf5536dba3f46594166f8d1e5a5f709b205eec16c29d266fffd3e8  Jets/FiniteDeterminacy.lean
57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5  Algebra/ScalarModel.lean
aae91997b4d4ea0b2db7e7256fff4b80af85863326d161607a136390acde0888  Algebra/ScalarDimension.lean
13d3ad8b51f1dd463061e7b846e862c7bde45f4b803016ec6a91f4f5231dc0fc  Algebra/FiniteJetKernel.lean
```

## Twelve public name collisions with 1941

First seven names are in **GenericRigidity.Jets**. Let I denote our bounded coordinate function subtype, and T the 1941 bounded Finsupp subtype named JetIndex. Both represent the same mathematics over different underlying types.

| Name | Here | 1941 |
|---|---|---|
| MultiIndex | (n s : ℕ) ↦ {α : Fin n → ℕ // ∑ i, α i ≤ s} | (n : ℕ) ↦ Fin n →₀ ℕ; no order cutoff |
| OrdinaryJet | (n q s : ℕ) ↦ Fin q → I n s → ℝ | (n q s : ℕ) ↦ Fin q → T n s → ℝ, T defined using a Finsupp sum |
| finrank_ordinaryJet | (n q s : ℕ) → finrank ℝ of our OrdinaryJet = q·choose(n+s,n) | Same displayed equation on their OrdinaryJet |
| multiFactorial | I n s → ℕ | (Fin n →₀ ℕ) → ℕ |
| taylorPolynomial | OrdinaryJet n q s → Fin q → MvPolynomial (Fin n) ℝ, using exponent α | Same output on their OrdinaryJet, using α.val |
| coeff_taylorPolynomial | For J,a,α:I, coeff (exponent α) = J a α / ↑(multiFactorial α) | For u,a,α:T, coeff α.val = u a α / ↑(multiFactorial α.val) |
| contDiff_eval | For p : MvPolynomial (Fin n) ℝ, ContDiff ℝ ∞ (fun x => eval x p) | Identical mathematical statement on the same polynomial type |

Remaining five names are in **GenericRigidity.ScalarModel**:

| Name | Here | 1941 |
|---|---|---|
| Var | (k : ℕ) ↦ Fin k ⊕ Bool | Same |
| Poly | (k : ℕ) ↦ MvPolynomial (Var k) ℝ | Same |
| Exp | (k : ℕ) ↦ Var k →₀ ℕ | Same |
| weight | Exp k → ℤ with d=degreeX, exponents at A,B | Exp k → ℤ, same formula using ordinaryDegree and explicit inr false/true |
| weight_eq_zero_iff | (m : Exp k) → squarefree m → (weight m = 0 ↔ graphIndex m) | (m : Exp k) → Squarefree m → (weight m = 0 ↔ GraphMode m) |

The two polynomial operators implement the manuscript by distinct expressions: here L uses XᵢXⱼ∂ᵢ∂ⱼ; 1941's operator uses composed Euler derivatives on distinct pairs. They can be compared via their distinct-index product rule. Our finiteGraphResidual is a linear map with an actual bounded ordinary-jet domain; the 1941 prolonged_scalar_equations_iff statement addresses a degree-bounded polynomial representative. The same conceptual role does not make the two submodules or linear maps definitionally equal. The source spelling GraphIndex on 1941 denotes a Type of family choices, while graphIndex here is a predicate on exponents. Those two names do not collide because Lean is case-sensitive.

## Two public name collisions with 1946

Both are in **GenericRigidity.Jets**:

| Name | Here | 1946 |
|---|---|---|
| metricJetPolynomial | (α : I n s) → Fin n → Fin n → MvPolynomial (Fin q × I n (s+1)) ℝ | (R : Type*) [CommSemiring R] → (Fin n → ℕ) → Fin n → Fin n → MvPolynomial ((Fin n → ℕ) × Fin q) R |
| eval_metricJetPolynomial | For K : (Fin q × (Fin n →₀ ℕ)) → ℝ, α:I n s,i,j, eval (K ∘ ordinaryCoordinateInclusion) of the finite polynomial = eval K (metricDerivative (directions α) i j) | For jet : (Fin n → ℕ) → Fin q → R, arbitrary α,i,j, eval (fun x => jet x.1 x.2) of the full polynomial = metricJet jet α i j |

The 1946 type GenericRigidity.MultiIndex n s is a bounded coordinate function subtype with the same underlying defining expression as ours. Its namespace is **GenericRigidity**, and its Taylor operations live under **GenericRigidity.JetCoordinates**, so the spellings do not create more exact public name clashes. Fully qualified references avoid identifier resolution surprises. Its factorial is real-valued, with the local factorial in ℕ then cast. Its scalar kernel uses a Finset model of squarefree monomials and a coefficient formula rather than the graph's polynomial submodule. Comparing the two metric formulae requires specializing to ℝ, exchanging order/component indexing, matching Finsupp and ordinary functions, and proving the recursive binomial splitting agrees with iterating our total derivations. No such comparison is certified by this inventory.

## Collision between the other two branches

Both supply `GenericRigidity/Jets/Metric.lean` with different Git **blobs**: 1941 `1791c2a56c410770b4356f6760c0483c4acd5dc3`; 1946 `0e54078428e2916bf5c94ba22332c57328d22500`. Imports by module path can resolve only one file. Even if one file is moved, both export **GenericRigidity.Jets.metricJet**. The 1941 function accepts its bounded real jet, i,j, then α : JetIndex n s. The 1946 function accepts a semiring-valued all-order array, α : Fin n → ℕ, then i,j. Their source types and argument order differ. The similarly worded polynomial-dependence theorems are GenericRigidity.Jets.exists_polynomial_relation (1941) and GenericRigidity.exists_polynomial_relation (1946); different names. The 1941 relation and surviving-partial declaration in that source do not furnish the manuscript's surviving *highest*-order partial automatically.

## Integration consequence

A blanket root import of the three unmodified bundles is invalid. Even identical definitions from different modules fail: using the pinned Lean 4.36.0 executable I compiled two temporary modules that independently declared `def SharedDecl := Nat`. A third module importing both failed with `environment already contains 'SharedDecl' from BranchA`. This was a small independent compiler probe. No combined three-branch build or external proof review is claimed.

The coordinator can choose a single canonical ordinary-jet representation and single canonical scalar model, then reuse the shared scalar aliases/weight and smooth polynomial-evaluation theorem from their defining module. If retaining both API families without refactoring, put one branch's overlapping declarations under distinct namespaces, update its dependent modules, move one of the two remote Metric.lean files to a distinct module path, and update that branch's imports. Merely renaming the files or wrapping imports in a namespace does not rename compiled constants. To share proofs across the jet models, use an explicit equivalence I≃T induced by Finsupp.equivFunOnFinite plus the finite-sum identity, transport the finite coordinate arrays, and prove the intended Taylor/metric/derivative equalities after transport. Remaining work includes comparing ordinary derivative-on-coordinate-line with Fréchet derivative applied to a coordinate vector, and relating the two descriptions of the metric Leibniz polynomial. Dimensional/genericity theorems must retain their actual hypotheses. Run a common pinned build and axiom audit once an owner-authorized integration choice has been made.

## Coordinator decision after this audit

The owner of the local branch has selected a namespace-only migration. The public declarations of this branch's Ordinary, FiniteDeterminacy, MetricJet and Algebra/FiniteJetKernel will move under `GenericRigidity.Jets.Ordinary`; those of Algebra/ScalarModel and ScalarDimension will move under `GenericRigidity.Algebra.ScalarModel`. Module paths stay fixed. MetricPolynomial already has the distinct namespace `GenericRigidity.Jets.MetricPolynomial` and keeps it. Dense and frame modules also keep their namespaces. Old unqualified aliases will not be exported because they would reintroduce the diagnosed clashes. This change is planned and owned by the coordinator; the fixed-version tables above describe the pre-migration sources, without a claim that the migration has compiled. The two external Metric.lean files and their shared metricJet name still need a separate decision between their respective owners before a three-way import.
