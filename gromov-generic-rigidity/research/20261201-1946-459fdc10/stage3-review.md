# Stage 3: local motion, metric coordinates and generic matrix rank

This is a completed checked checkpoint inside an active session. The user asked
for continued work until full formalization or a stop instruction; the session
does not terminate at this checkpoint. The full generic rigidity theorem is
still open.

## Exact checked input and scope

The coordinator foundation is 1010705ba72f34279b16ed3fb4cb489eb26f80db, merged
unchanged into this branch at 6fb1fe4aab0981b4e6c2e67a4199220dd0b5a970. The
paper is publication 98f2a08cd9771f65dffec2af562e912dc3ec6385, TeX blob
00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Lean is 4.36.0 and mathlib is
fc4f59e577feb1a4956671bc04ac18aaaf8cd842. No dependency update was performed.

`sources-stage3.json` fixes fourteen implementation source blobs: the six
previous Globalization sources and eight new LocalRigidity sources. The new
bundle imports seven proof modules. It contributes thirty public declarations,
including definitions. The combined audit covers fifty-eight declarations.

| Module | Proved result | Remaining paper input |
| --- | --- | --- |
| CoefficientConstancy | A differentiable field matching the first three actual derivative tensors has zero derivative when the first/second derivative columns span; it gives a constant affine formula on an open preconnected set | Produce the pointwise derivative matches from the scalar equations |
| SpanningNeighborhood | A spanning family in a finite-dimensional target remains spanning under continuous variation near its center; specialize to actual derivative columns | Generic full rank everywhere |
| Orthogonality | A constant affine comparison with equal tangent Gram values has orthogonal linear part on a nonempty open full-span patch; C2 regularity suffices | No new jet-genericity conclusion |
| FromJets | Pointwise choices matching actual three-jets produce a C1 matching field by fixed-frame recovery, hence an actual local Euclidean motion; rank is needed only at the center | No regularity of the original choices is assumed, but their existence remains upstream |
| Charts | Actual shared pullbackMetric equality gives coordinate Gram equality by the manifold chain rule; chartwise local motion and dense-to-global wrappers use that same metric | Produce the matching neighborhoods on a dense set |
| MetricSecondOrder | Genuine differentiated Gram/Koszul identity, comparison of Hessian–tangent products for equal metrics, and a constructed common symmetric tangent correction | Common polynomial symbol and normal-Hessian membership |
| PolynomialRank | A model rank has an actual nonzero polynomial minor; independent known kernel vectors span generically; entrywise rational matrices are cleared by one polynomial denominator; finitely many independently witnessed conditions have simultaneous nonvanishing | Instantiate the true prolonged E_f matrix and prove its model kernel and affine-family hypotheses |

The strongest new composed theorem is
`LocalRigidity.exists_global_motion_of_dense_matches_charts`. It quantifies
over bundled smooth f and g and uses the project's standard continuous
bilinear pullback field. Given dense neighborhoods with actual pointwise
matching three-jets, and full derivative rank witnessed in a smooth chart at
every point, it produces one global LinearIsometryEquiv and translation.
The source is PreconnectedSpace, so noncompact and empty sources are allowed.
There is no closeness, immersion, generic-comparison or reparametrization
restriction in this composed implication. Immersion appears only in the
separate metric tangent-correction lemma where the paper uses it.

## Mathematical correspondence

The FromJets argument removes a potentially invalid choice shortcut: it never
infers regularity of arbitrary pointwise linear witnesses. It selects a finite
frame of first/second derivative columns at the center, constructs its inverse
on an open neighborhood, and uses uniqueness to identify the constructed C1
field with each witness. Only then does it differentiate the matching identities.
Their second/third orders cancel the product rule terms. Restriction to a ball
provides the preconnected domain for the mean-value constancy result.

The orthogonality proof differentiates the constant symmetric bilinear defect
on pairs of tangent columns, uses Hessian symmetry to get the mixed terms,
and uses full span. Its second differentiation acts on first derivative
fields, so C2 is enough. The nonempty patch used here is produced from the
marked center; no arbitrary coefficient on an empty patch is inferred to be
orthogonal.

The coordinate bridge uses mvfderiv_comp_apply and the genuine tangent-space
identification in normed spaces. It does not replace pullbackMetric by an
unrelated coordinate predicate or assume positive definiteness. The global
wrapper is a direct composition with the previously audited chart-choice
gluing theorem.

PolynomialRank computes a minor by selecting independent row and column
subfamilies. It handles model rank zero with the empty determinant. The kernel
statement uses rank-nullity and an explicit independent contained family.
The rational version forms a product over every entry denominator and proves
the scaled evaluated matrix identity. The product condition need not be
witnessed at one common model point in advance; polynomial funext over the
infinite real field supplies simultaneous nonvanishing. This is not yet the
paper's E_f instantiation, and its model-kernel premise is labeled accordingly.

Actual cross-author reviews are recorded in local-analytic-review.md,
polynomial-analytic-review.md and local-charts-review.md. They name the exact
reviewed blobs and scopes. They are independent authors within this registered
session, not fictitious external referees or a new Danus fact admission.

## Machine evidence

An isolated copy adds only these imports to the coordinator-owned root:

```
public import GenericRigidity.Globalization
public import GenericRigidity.LocalRigidity
```

Ordinary pinned `lake build` passed there, **5918 jobs**. This actually builds
the new modules through the project entry. The persistent shared root is not
overwritten; entry-import-stage3.patch is the exact tested change for the
coordinator. The same declared sources remain byte-identical to this compiled
snapshot. The fifty-eight `#print axioms` commands pass with only propext,
Classical.choice and Quot.sound (some definitions use fewer). Every public
signature is also printed. After removing Lean comments, the source placeholder
scan finds no sorry, admit or custom axiom.

The final audit and signature files use Lean's module/public-import mode and
direct pinned Lean with an explicit dependency LEAN_PATH and one thread. They
exit 0 in 45.35 and 32.08 seconds respectively. Original logs, exact source hashes
and command results are stored in build-stage3.log, axioms-stage3.log,
signatures-stage3.log, sources-stage3.json and validation-stage3.json.

This is local pinned evidence. Inherited remote CI still does not establish
coverage of this new bundle before coordinator root integration; no such CI
success is claimed.

## Actual failures and corrections

1. Importing MatchesThroughThreeOn initially prevented unfolding its public
   definition under the module system. Its author added `@[expose]`, preserving
   the type and mathematical meaning, then rebuilt and re-audited it. The two
   evaluation definitions in PolynomialRank received the same compatibility
   annotation before the frozen checkpoint.
2. One root build was launched from the repository directory rather than the
   Lean project and reported no lakefile. It performed no proof checking. The
   corrected project command and the later default entry command passed.
3. The chart chain-rule proof required the explicit ContinuousLinearEquiv
   coercion-application lemma before canceling the tangent-space equivalence.
   The final proof and cross-author probe both compile.
4. Legacy aggregate imports stalled without output under concurrent load.
   Two Lake audit/signature invocations and a longer direct retry were
   interrupted (exit130); a 60-second direct attempt timed out, and a 25-second
   Lake environment probe timed out. None is counted as passed evidence. The
   successful module-mode audits above replace those attempts. The legacy
   input files are preserved in checks/ for reproduction of the distinction.

## Ongoing work and coordination

Latest read main a0db9da assigns the coordinator new chart metric and variation
paths, and reports unpublished primary jet-algebra graph/Hessian work. Our
separately owned Local paths do not overwrite those sources. This potential
mathematical overlap is recorded, and their unpublished code is not a verified
dependency. The shared ordinary-jet pipeline uses the primary Finsupp API;
an explicit equivalence to the independently published function-indexed API
is being implemented before downstream combination.

The next checked stage will include actual scalar-span-to-vector matching,
normalized and cleared row elimination, the Gram inverse tangent lift and
two-family metric jet variation, and polynomial prolonged residuals. The
normal-Hessian intersection, pure-power symbol extraction, true prolonged
model identification, generic rank/pencil conditions and strong-topology
exceptional avoidance are still distinct obligations. The full theorem's
dimension range, arbitrary comparison map and strong open-dense conclusion
have not been replaced by these conditional statements.
