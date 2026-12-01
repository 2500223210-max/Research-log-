# Finite scalar jet checkpoint

Session 20261201-1941-58c705c4. Code commit **051c0bf39cb3e888c8a4df2e1ee64739193cf2dc** follows the first checked code checkpoint 59ba311c7bb3be04ffbfd0d0c1c51c0a70f379e6 and incorporates the coordinator's unchanged foundation commit a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497 through merge commit 3addad3db58912f3f4563bf22346e96ba47ea3c3. The last observed main was 1010705ba72f34279b16ed3fb4cb489eb26f80db. Its new coordinator HANDOFF, SESSION, events and CI evidence were read; no relevant revocation or ownership change was found.

## New mathematical content

### Polynomial determination at an arbitrary center

`Jets/PolynomialDetermination.lean` proves: for any finite variable type, any real polynomial P with total degree at most d, and any point x, if every ordinary partial derivative through order d vanishes at x, then P=0. The empty derivative word is included. Translation is an explicit polynomial algebra homomorphism with an explicit inverse. It does not increase total degree and commutes with all formal partial derivatives. Factorial normalization then turns the vanishing derivatives at zero into vanishing coefficients. The entire proof works at every center, including the all-ones graph point.

For variables indexed by Fin n, `coordinatePartials_eq_eval_derivativeWord` identifies these words with actual iterated coordinate Fréchet derivatives of polynomial evaluations. The generic finite-variable statement itself is algebraic. No manifold coordinate-change theorem is assumed.

### The finite-order scalar model

Let n=k+2 and D=n+2=k+4. `ScalarJet.lean` proves that, for any center x, the following subset of the real polynomial ring equals `graphSpace k`:

- total degree of U is at most D;
- every derivative through order D-2 of each pure second derivative U_II vanishes at x;
- every derivative through order D-2 of the explicit scalar operator LU vanishes at x.

The diagonal equations have degree at most D-2, so determination makes them identically zero. The polynomial U is then multiaffine, hence has degree at most n=D-2. The scalar operator preserves its degree bound, and a second determination argument gives LU=0. Conversely, every graph-space element satisfies the prolonged equations. The existing explicit basis and dimension theorem give dimension n(n+1)/2=N+1, including n=2. No assumption of the desired finite kernel was introduced.

This proves the finite-order calculation on polynomial representatives from Section 2 of the paper. It does not yet prove that the eliminated geometric system E_F is related to these equations by a smooth invertible matrix, nor that the resulting rank persists for the general system E_f. The complete generic finite-kernel blueprint lemma therefore remains open.

### A relation with a surviving derivative

`Jets/RelationDerivative.lean` proves that a nontrivial kernel of polynomial substitution over the reals contains a nonzero relation P with at least one partial derivative whose substitution is nonzero. The proof selects a relation of least total degree. Nonzero partial derivatives have smaller total degree; if all partial derivatives were zero, P would be a constant, which cannot be a nonzero relation. This uses actual polynomial algebra and requires no finite index assumption.

Applied to the previously constructed metric polynomial family, this supplies a surviving derivative in some metric variable. It does not show that the variable lies in the highest jet-order block. Least jet order and that highest-order condition remain necessary for the common-symbol argument. The distinction is present in the source docstrings and both teammate reviews.

## Compilation and axiom evidence

The public `GenericRigidity.JetAlgebra` bundle now imports all ten new modules (nine proof/interface files plus the bundle), totaling 1,129 Lean source lines. Under Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842:

1. `lake build GenericRigidity.JetAlgebra` passed.
2. All **108 exported declarations**, including definitions and abbreviations, were imported, checked and audited. Every axiom is among propext, Classical.choice and Quot.sound. There is no sorryAx or custom axiom.
3. A fresh isolated worktree contained both the latest foundation code and the exact ten module blobs. Adding the proposed public import to its actual `GenericRigidity.lean` entry and running plain `lake build` passed (6,102 jobs including cached dependencies). This exercised both teams' modules together.
4. Source blobs were checked before and after the audit to exclude a moving-file test. `checks2/manifest.json`, `axioms.log`, `axiom-commands.lean`, `bundle-build.log` and `entry-build.log` are the primary evidence.

The GitHub workflow still builds the coordinator-owned root without our import until integration. Its run status is recorded separately in checks2/ci-observation.json and is not used as evidence for these ten modules. No shared CI, root import, foundation module or blueprint was modified by this team. Upstream changes were merged without edits and with both parent histories preserved.

## Semantic review and failed routes

The root read all three new proofs and compared their statements to the manuscript. The ordinary-jet worker independently reviewed ScalarJet's exact D and D-2 bounds. The scalar worker independently reviewed arbitrary-center determination and the relation derivative proof. The metric worker checked the relation between polynomial differentiation and actual Fréchet partials. The reports give exact reviewed blobs and describe their limits. These are intra-session teammate reviews, not external refereeing or a Danus fact admission.

The implementation uses degree-preserving translation and coefficient support instead of importing a nonexistent multivariate Taylor-translation helper. PolynomialDetermination generalizes the variable type so the scalar model's Fin k plus two distinguished variables can use the theorem directly. The analytic bridge remains in Fin n coordinates, so a later smooth-jet connection must handle this finite coordinate identification explicitly.

The stage-one integration failures and corrections remain in PHASE1.md. All code accepted in this second checkpoint compiled without placeholder recovery. No version update, force push or historical paper edit was used.

## Next exact obligations

1. Prove that arbitrary smooth coordinate jets respect differentiation and multiplication, including the needed ordering/commutation lemmas. Polynomial realization alone is insufficient.
2. Choose the universal metric relation at least jet order and show a surviving partial in its highest-order block; then derive the common principal-symbol identity.
3. Identify the prolonged scalar model with E_F at the all-ones point, and formalize the rational jet matrices and rank-minor transfer to general map jets.
4. Continue with the Hessian intersection, closed exceptional jet sets and codimensions, the open dense avoidance result in the specified topology, and extension of local motions.

The full generic metric rigidity theorem is still unproved. This checkpoint changes none of its quantifiers, source hypotheses, target range, topology or open-dense requirement.
