# Manual reference check

This is a public-source, citation-only check performed without sending
`main.tex`, the reference ledger, or any unpublished proof text to an external
reference-verification model.  It records evidence for a possible manual
fallback; it is **not** a successful run of the standard `reference_verify`
gate and therefore does not by itself promote any ledger row to
`verified-by: verifier`.

Checked against the citation contexts in `main.tex` on 2026-11-07.

## BBG83

- Eric Berger, Robert Bryant, and Phillip Griffiths, “The Gauss equations and
  rigidity of isometric embeddings,” *Duke Mathematical Journal* **50**(3)
  (1983), 803–892, DOI
  [10.1215/S0012-7094-83-05039-1](https://doi.org/10.1215/S0012-7094-83-05039-1).
- Primary text checked: the authors’/IAS-hosted scan,
  <https://publications.ias.edu/sites/default/files/gausseq.pdf>.
  Journal record:
  <https://projecteuclid.org/journals/duke-mathematical-journal/volume-50/issue-3/The-Gauss-equations-and-rigidity-of-isometric-embeddings/10.1215/S0012-7094-83-05039-1.full>.
- Theorem A gives the generic complex characteristic-variety dimension.
  Corollary (3.13) identifies that characteristic variety by failure of the
  restricted quadratic-form map to be surjective.  Definition (3.24) defines
  the proper exceptional algebraic subset used to make “general” precise.
  The Main Theorem (i)–(ii) states the finite-type / functional-dimension
  consequences.  These locators support both uses in `main.tex`.
- Minor wording note: `(3.24)` is a numbered **definition**, not an equation.
  The current citation should be reordered to match its three assertions:
  “Corollary (3.13), Definition (3.24), and Theorem A.”

## CS24

- Yairon Cid-Ruiz and Ilya Smirnov, “Effective generic freeness and
  applications to local cohomology,” *Journal of the London Mathematical
  Society* **110**(4) (2024), e12995, DOI
  [10.1112/jlms.12995](https://doi.org/10.1112/jlms.12995).
- Publisher record:
  <https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12995>.
  Primary arXiv text (v4): <https://arxiv.org/html/2302.08196v4>.
- The displayed “Generic Freeness Lemma” in the introduction states that for a
  Noetherian domain `A`, a finitely generated `A`-algebra `R`, and a
  finitely generated `R`-module `M`, some nonzero localization makes `M`
  free over the localized base.  Corollary 2.6 is the paper’s effective proof.
  Freeness implies the flatness used in `main.tex`; applying the lemma to a
  finite direct sum supplies one common localization for finitely many modules.
- Both manuscript uses should cite the stable locator `Corollary 2.6` rather
  than citing the introductory display once and giving no locator once.
- The bibliography should cite the published version, with the arXiv identifier
  optionally retained.

## DJ20 / DJ21

- Marcos Dajczer and Miguel I. Jimenez, “Infinitesimal variations of
  submanifolds,” *Bulletin of the Brazilian Mathematical Society, New Series*
  **52**(3) (2021), 573–589, DOI
  [10.1007/s00574-020-00220-x](https://doi.org/10.1007/s00574-020-00220-x),
  arXiv:1911.01863 (v4 dated 2020-07-14).
- Primary text checked: <https://arxiv.org/html/1911.01863v4>.
- Equation (5) is exactly the normal-skew compatibility condition.  Proposition
  2 gives equations (9), (10), and (11).  Proposition 5 characterizes trivial
  infinitesimal bendings by a skew normal endomorphism `C` with
  β = Cα and ℰ = −∇⊥C.  Theorem 6 is the converse/fundamental theorem on
  simply connected manifolds.  All cited locators and attributions in
  `main.tex` match the primary text.
- The current manuscript key `DJ20` reflects the final arXiv year, whereas the
  ledger key `DJ21` reflects the journal year.  There is only one work.  For a
  publication-oriented bibliography, the cleanest correction is to use
  `DJ21` consistently in the manuscript, bibliography, and ledger; retaining
  `DJ20` would also be technically valid if the key is explicitly treated as
  an arbitrary internal identifier.

## Gro85

- M. Gromov, “Isometric immersions of Riemannian manifolds,” in *Élie Cartan et
  les mathématiques d’aujourd’hui*, Astérisque, hors série **S131** (1985),
  129–133, Société Mathématique de France.
- Numdam landing page:
  <https://www.numdam.org/item/AST_1985__S131__129_0/>; primary scan:
  <https://www.numdam.org/item/AST_1985__S131__129_0.pdf>.
- On printed page 132, Gromov factors the metric-inducing operator through the
  quotient by Euclidean isometries and conjectures that, for
  `q<n(n+1)/2`, it is one-to-one on an open dense subset; the next sentence
  says the double-point set should be nowhere dense in the `C^infinity`
  topology.  This supports the historical statement and the manuscript’s
  explicit distinction between that global quotient-space claim and its own
  pointed local theorem.

## Operator-approved manual exception

No cited result was contradicted by the primary sources.  The public-source
check found two editorial repairs: complete the three abbreviated bibliography
entries (CS24, DJ20/DJ21, Gro85), and replace “equation (3.24)” by “Definition
(3.24).”  On 2026-11-08 the operator explicitly accepted the manual-reference
exception.  The corresponding ledger rows are therefore marked
`verified-by: operator`, not `verified-by: verifier`; the unpublished full draft
will not be sent to `reference_verify`.
