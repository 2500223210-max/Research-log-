# Ordinary jets, metric polynomials and the scalar model

- session_id: 20261201-1941-58c705c4
- task_key: lean-ordinary-jets-metric-polynomial-scalar-model
- task_type: implementation
- branch: lean-jet-algebra-20261201-1941-58c705c4
- fixed code base: b52eb4c8b694dd35e5acd546be7b85e9e52b7b56
- main observed: c713617e4980869f8d6fe55b5250f2b26b25518d
- paper commit: 98f2a08cd9771f65dffec2af562e912dc3ec6385
- paper blob: 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1
- environment: Lean 4.36.0; mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. No lake update.

## Scope and expected declarations

This team implements complementary algebra for Sections 1 and 2 of the fixed paper. The full paper and all current Lean coordination files were read before assigning work. No dependency on any unproved topology, local rigidity, transversality or codimension assertion will be introduced. This is not a proof of the main theorem.

1. Ordinary jets: finite multiindices with order bounded by s, ordinary derivative coordinates, factorial-normalized Taylor polynomials, exact polynomial realization and dimension results where proved. Proposed initial coordinates are Fin n →₀ ℕ, degree the sum of entries, and jets Fin q → {α // degree α ≤ s} → ℝ. Exact shared interface version will be recorded in ordinary-jets-interface.md before dependencies are used.
2. Metric jets: explicit universal polynomials giving the ordinary Leibniz formula for derivatives of ∑a (∂i fᵃ)(∂j fᵃ), with correct binomial factors and finite input order s+1. Prove evaluation/symmetry/quadratic properties; the smooth-derivative bridge is a separate obligation unless actually proved.
3. Scalar model: polynomial differential operator L from the graph, its monomial eigenvalues d(d−1)−ad+ab, and zero modes for every k=n−2 including k=0. Prove only the kernel statements actually obtained; do not label the D-jet prolongation or the smooth PDE bridge complete prematurely.

Each implementation starts with an owned interface note containing exact types and prerequisites. These definitions are independent of Whitney topology and the final rigidity predicate.

## File ownership within this team

- /root/ordinary_jets, gpt-6.2-astra: lean/GenericRigidity/Jets/Basic.lean, Jets/Taylor.lean; research/20261201-1941-58c705c4/ordinary-jets-interface.md and ordinary-jets-report.md.
- /root/metric_jets, gpt-6.2-astra: lean/GenericRigidity/Jets/Metric.lean; metric-jets-interface.md and metric-jets-report.md in the same research directory.
- /root/scalar_model, gpt-6.2-astra: lean/GenericRigidity/ScalarModel.lean; scalar-model-interface.md and scalar-model-report.md.
- Root: lean/GenericRigidity/JetAlgebra.lean (public import bundle), Jets/Dimension.lean (exact source/target dimension threshold), Jets/PolynomialRelation.lean (finite polynomial-dependence step), this session's Danus files, research/20261201-1941-58c705c4 build/audit logs, mathematical review and integration patch proposal.

All three are actual subagents sharing this session. They do not impersonate independent Danus workers. Root alone commits and pushes the owned file list.

Stage 2 extends ownership without changing the frozen first checkpoint: ordinary_jets owns Jets/PolynomialDetermination.lean and polynomial-determination interface/report; scalar_model owns ScalarJet.lean and scalar-jet interface/report; metric_jets owns Jets/RelationDerivative.lean and relation-derivative interface/report. Root continues to own the public bundle and the session's checkpoint/validation records.

## Coordination and dependencies

COORDINATION.md at b52eb4c assigns Topology, Pullback, Statement, Congruence, GenericRigidity.lean, CI/scripts and blueprint to the coordinator's team. None are owned here. We do not edit or commit those paths. The import proposal is `public import GenericRigidity.JetAlgebra`; the coordinator retains ownership of the shared import table. We will compile our public module with lake build and also test a temporary isolated copy of the project root including that import, without publishing an overwrite of the shared root. Final upstream integration remains the coordinator's action.

The latest 20261201-1931-3f6a109a SESSION/TASK/HANDOFF and plan, article handoff and verification, and legacy revocation log were checked at the above commits. The only recorded legacy revocations concern old citation endpoints, not the present algebraic inputs. No new fact admission is claimed. Refresh main and coordination, check related events and revocations before publication and reuse.

## Acceptance

Actual pinned compilation, explicit axiom reports excluding sorryAx and any custom axioms, exact correspondence review, and honest open gaps. Every stage records failed attempts and next steps. The reviewed paper's target scope remains all smooth maps, arbitrary comparison map, one global motion, noncompact sources, open dense strong Whitney topology. No weakened version will be reported as that target.
