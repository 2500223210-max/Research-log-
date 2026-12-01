# Compiled jet algebra checkpoint

Session 20261201-1941-58c705c4. Code commit: **59ba311c7bb3be04ffbfd0d0c1c51c0a70f379e6**. Integration branch: `lean-jet-algebra-20261201-1941-58c705c4`; draft PR #1 targets `lean-formalization-20261201`.

## Fixed inputs and actual checks

The implementation starts from coordination commit b52eb4c8b694dd35e5acd546be7b85e9e52b7b56. Main was refreshed at c713617e4980869f8d6fe55b5250f2b26b25518d. The mathematical input is the complete paper at publication 98f2a08cd9771f65dffec2af562e912dc3ec6385, TeX blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Its complete proof and the current coordination records were read. The relevant scalar and jet statements are in Sections 1 and 2.

Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 were used. No dependency update was run. `lake build GenericRigidity.JetAlgebra` succeeded. A fresh audit imported that bundle and checked **85 exported declarations**, including definitions and abbreviations, with `#check` and `#print axioms`. Every reported axiom belongs to `{propext, Classical.choice, Quot.sound}`. There is no accepted placeholder or additional axiom.

The public bundle imports all seven new files. In an isolated worktree containing the same module blobs, the proposed `public import GenericRigidity.JetAlgebra` was added to the actual project entry and plain `lake build` succeeded. The coordinator-owned entry in the shared branch was not edited. The one-line import still needs coordinator integration. Existing GitHub CI, before that import is merged, must not be cited as checking these new modules; the local entry-build log is the actual evidence.

Evidence: `checks/manifest.json` contains each exact Git blob and all declaration axiom sets; `checks/bundle-build.log`, `checks/entry-build.log`, `checks/axioms.log` and `checks/axiom-commands.lean` contain the actual commands/output. `checks/entry-import.patch` records the import proposal against the fixed base. These compile checks are separate from statement correspondence below.

## Mathematical correspondence

| Module | Proved content | Scope |
| --- | --- | --- |
| Jets/Basic | Finite ordinary multiindices and `finrank_ordinaryJet = q * choose(n+s,n)` | Includes derivative order zero; all natural n,q,s |
| Jets/Taylor | Factorial-normalized polynomial of degree at most s; all direction words recover prescribed coordinates; actual Fréchet derivatives; `exists_contDiff_jetAt_eq` | Fixed Euclidean coordinates, centered at zero; a genuine smooth map realizes each finite jet |
| Jets/Metric | Ordinary multi-index Leibniz polynomial, input order s+1, symmetry, homogeneity of degree two, polynomial-input identification | The symmetric output index is `Sym2 (Fin n) × JetIndex n s`, without duplicated mixed components |
| Jets/Dimension | Exact equivalence between the source/target count gap and s+1>nN | Arithmetic proof, valid even beyond the manuscript range |
| Jets/PolynomialRelation | Nonzero formal metric-jet relation for n≥2, N=n(n+1)/2−1, witnessed at s=nN; its evaluation vanishes on every input coordinate table | Proves existence; not least-order minimality or nonzero highest-order symbol |
| ScalarModel | Polynomial joint kernel of all pure second derivatives and L; explicit graph-monomial span; dimension (k+2)(k+3)/2=N+1 | Every k≥0; k=0 gives 1,A,B. Does not yet identify the prolonged finite-jet system |

The polynomial-dependence step uses the already formalized transcendence degree of a multivariate polynomial ring. This proves the same elementary dependence conclusion used in the paper, through a different algebraic proof. The input family is the implemented metric polynomial map, not an assumed metric relation. The count uses each symmetric metric component once, so the nonzero relation is not merely a duplication identity.

The scalar operator is an actual polynomial differential operator. Its ordinary mixed terms sum ordered unequal pairs; each unordered pair occurs twice. The two distinguished-variable terms have the signs and coefficients of the paper. The graph exponent family is injective, the support restriction equals its monomial span, and the resulting basis gives the exact finite dimension.

Root read the declarations and their scope against the paper. The ordinary-jet worker separately inspected the metric polynomial interface; the scalar worker inspected the dimension threshold; both ordinary and metric workers inspected the relation specialization. These are recorded teammate reviews with exact file versions. They are not external refereeing or a new Danus fact admission.

## Failures and corrections

1. Ordinary shell Git push had no credential helper. The authorized GitHub connector created the tree and commit and updated only this branch with an expected-head check and `force=false`; local Git then fetched the exact published tree. No force push occurred.
2. Standalone Lean files initially compiled in legacy import mode, but the module-mode public bundle could not import them. Their owners migrated them to `module`, `public import` and exposed public sections, then rebuilt. A standalone pass alone was insufficient evidence for integration.
3. A simplification in the relation proof unfolded the product output index before its specialized cardinality theorem could fire. Rewriting `card_metricVariable` first fixed the proof; the final relation now compiles.
4. A scratch extension of ScalarModel used a private helper in an exposed public definition. The actual module build rejected it. The helper was made public, the module rebuilt, and the resulting kernel/span/dimension proofs were re-audited. Error-recovery terms from that failed elaboration are not present in the accepted code.

## Remaining obligations and next stage

The finite jet criterion at the all-ones graph point is still missing. Stage 2 will prove polynomial determination at an arbitrary center from derivatives through the degree bound and use it to identify the D=n+2 polynomial representative kernel. The equivalence with the rational eliminated system E_F, the general-jet rank-minor step and the local geometric equations remain later obligations.

For the metric relation, the generic polynomial relation must still be chosen at least order, shown to have a suitable highest-order partial derivative, and connected to the metric jet of every smooth chart map. Existence of a polynomial realization by itself does not prove the smooth compatibility statement. The subsequent common symbol, Hessian intersection, closed bad-set dimensions, open dense avoidance and global gluing have not been proved here.

No result in this checkpoint changes or claims the main theorem's dimension range, arbitrary smooth comparison map, noncompact source, strong Whitney topology, or open-dense conclusion. No blueprint completion flag was edited. The imported `JetAlgebra` bundle is a collection of intermediate proofs, not the rigidity theorem.
