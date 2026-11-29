# Localized revision record — completed

This file is a resumability aid and historical checklist.  The localized edits
below have been applied; do not replay them blindly.  This is not a verifier
verdict.

## Current gate

- The theorem is verifier-closed at headline fact `f5ab815815ce43e8`.
- Read-only mathematical audits found no new dimension-range or theorem-level
  gap in the seven-section draft.
- `reference_audit` completed. On 2026-11-08 the operator explicitly selected
  the manual-reference exception, so `reference_verify` was not run.
- `MANUAL_REFERENCE_CHECK.md` supplies the citation-only evidence.  The ledger
  rows are marked `verified-by: operator`; they must never be relabeled
  `verified-by: verifier`.
- The operator subsequently authorized transmission of the complete unpublished
  draft to the isolated whole-paper mathematical verifier. Three whole-paper
  attempts are recorded in `VERIFY_LEDGER.md`; after two localized gap-fill
  revisions, the terminal row is `status: correct`, with zero `must-fix` and
  zero `ignorable` findings and `deliver_ok=true`.
- The localized revisions passed the leak gate and their in-tool compile checks.
  The final standalone `compile_verify.sh` run also passed with no LaTeX errors
  and no undefined citations or references, producing `main.pdf`.
- The only remaining editorial blocker is the neutral author/affiliation/email
  placeholder. No publication, push, or external release has been authorized.

## Completed revision scope (historical; do not reapply)

The following was the binding localized revision specification.  It has already
been applied while preserving theorem/equation labels, cross-references, section
order, and proof architecture.

### Front matter and scope

1. Keep `[AUTHOR NAME]`, `[AFFILIATION]`, and `[EMAIL]`, but remove the red
   author blocker after `\maketitle`.
2. Remove the Danus sentence from the abstract and delete the standalone
   disclosure remark. Keep exactly one acknowledgement:

   > The main result of this paper was obtained with the assistance of the
   > Danus system, an automated proof-search and verification system. At the
   > present draft stage, no claim of independent verification is made.
   > Because automated systems have limitations, related references may have
   > been missed; comments from experts are welcome.

3. Say that Gromov's stronger conjecture concerns the quotient smooth-map
   space `C^infinity(V,R^q)/Is(q)`, not a quotient immersion space. Synchronize
   both negative boundary statements.
4. Replace the paragraph suggesting one common smaller domain by the correct
   quantifier order: for each good immersion `f`, there is a smaller connected
   ball `U_f` and a neighborhood of `f|_{U_f}`; both may depend on `f`, while
   the Euclidean motion is one constant motion on `U_f`.
5. In the abstract, say that the immersions satisfying the marked finite-jet
   condition form a compact-domain `C^infinity`-open dense set.

### Associated pairs and the same-span interface

6. In Theorem `thm:dj` and Proposition `prop:normal-gauge`, rename the
   associated pair's second component from `E` to `\varepsilon`. State the
   converse for a pair `(\beta,\varepsilon) != (0,0)`, with `\beta` symmetric
   and `\varepsilon` normal-skew.
7. Keep `b` for a metric-connection variation in Proposition
   `prop:same-span`, explicitly identifying
   `\varepsilon(X,\eta)=b_X\eta` when the proposition is applied to an
   associated pair.
8. In part 2 of Proposition `prop:skew-triviality`, introduce the associated
   pair `(\beta,\varepsilon)`, define `b_X\eta=\varepsilon(X,\eta)`, and then
   define `s=a+a^*`, `c=Da+b`. At the start of its proof, invoke
   `prop:same-span` to obtain equations (G)--(R).
9. In the final assembly, explicitly introduce `(\beta,\varepsilon)`, `b`,
   `s`, and `c`; use `prop:same-span` before applying
   `thm:same-span-elimination`, and then apply `prop:skew-triviality`.

### BBG maps and sheaves

10. State that the algebraic BBG constructions use complex vector spaces
    `T,W` and a nondegenerate symmetric complex-bilinear form on `W`. For data
    from a real immersion, set
    `T=T_xM tensor_R C`, `W=N_{f,x}M tensor_R C`, and extend all data
    complex-bilinearly.
11. For scalar symmetric forms define

    ```tex
    \Gamma_h(b)(X,Y,Z,U)
    =h(X,Z)b(Y,U)+b(X,Z)h(Y,U)
     -h(X,U)b(Y,Z)-b(X,U)h(Y,Z).
    ```

    Let `\tau_h:K(T)^* -> S^2T` be the dual of
    `b -> \Gamma_h(b)`. For
    `H=sum_mu e_mu tensor h_mu`, define
    `\Phi_H^(0)(\lambda)=sum_mu e_mu^flat tensor
    \tau_{h_mu}(\lambda)` and obtain `\Phi_H^(q)` by homogeneous
    multiplication. Define the graded map and its sheafification
    `\phi_H:K(T)^* tensor O_X -> W^* tensor O_X(2)` on
    `X=Proj(Sym T)=P(T^*)`.
12. Record the normalization
    `sum_mu \Gamma_{h_mu}(b_mu)=2\gamma(H,B)`: `\Phi_H^(q)` is the
    transpose of `2\gamma_H^(q)`. Do not alter the later triangular formulas.
13. Prove the fiber criterion compactly: the transpose of
    `\phi_H|_[\xi]` maps `w` to `\Gamma_{h_w}(\xi^2)`, and
    `\Gamma_h(\xi^2)=0` iff `h|_{S^2 ker \xi}=0`. Hence
    `Supp(coker \phi_H)` is exactly the locus where
    `H|_{S^2 ker \xi}` is nonsurjective.
14. In `thm:bbg-growth`, define
    `\Sigma_C subset W tensor S^2T^*` and state the condition as
    `H notin \Sigma_C`; do not re-complexify already complex `T,W`.
15. In the generic-freeness proof, make the universal image and cokernel flat
    over the localized parameter base, not over projective space. For the
    projective family `X times U -> U`, state constancy of the fiber Hilbert
    polynomial and recover the graded cokernel uniformly for `q>=q_1` by
    relative Serre vanishing and base change:
    `coker \Phi_H^(q) = H^0(X, \widetilde{Q}_H(q))`.
16. In the Hartogs proof, use that a normal Noetherian local domain is `S_2`.
    Dualizing a finite locally free presentation makes `I^vee` the kernel of
    a map of finite free modules with torsion-free image. The depth lemma gives
    torsion-free `S_2`, hence reflexive. Do not claim that `I` itself is
    reflexive.

### Pivot A, Pivot B, and exact/topological interfaces

17. Restrict the final claim of `prop:normal-gauge` to gauge-related
    coefficients: an orthogonal gauge change adds a skew-adjoint endomorphism
    to `a`, so `a+a^*` is invariant along that gauge rule. Do not claim
    independence among arbitrary representations when `h` is not surjective.
18. In `thm:transverse-history`, define `T=C^n`, `W=C^r`, and complexified
    histories; take `q>=max(e,1)`. Name the nonempty conjugation-stable common
    open locus `U`. Type the transverse tensor `D`, define the fibers
    `Z_{q-1}(boldsymbol b)` over `boldsymbol b in B`, replace `sup_b` by an
    explicitly ranged supremum, and change the final right inverse to
    `R:N_fM -> S^2TM`.
19. In Pivot A Step 3, use Chevalley's theorem for the constructible image and
    the displayed dimension inequality to show that the closure is proper.
    Then descend the construction to the real form and choose a nonempty real
    principal open. Do not call the projection closed merely because history
    variables were projectivized.
20. In Pivot B, complexify with `V=C^n`, `W=C^r` and the complex-bilinear
    normal metric. State that symmetrization of `D^jc` leaves its one-form slot
    separate. Identify the actual top symbol with the weighted symbol by
    `S_hat=S/2` and `A_hat_X=C_X-xi(X)S_hat`; use this identification, rather
    than a parallel informal vanishing proof, to invoke `thm:weighted-symbol`.
21. Type
    `H^(q)=Sym((D,nabla)^q h)_0 in W tensor S^(q+2)V^*`. Define
    `\Gamma_{h_0}(S_q)` explicitly as the tensor obtained by inserting the
    highest self-adjoint state tensor in the two `s`-slots of equation (G).
    Rename the fresh coefficient `D_0=s(0)h_0` if useful to avoid collision
    with Pivot A's history variable.
22. In determinantal descent, name the generic rank `a`, choose a nonzero
    `a`-minor of `A`, and use vanishing of every `(a+1)`-minor of `[A;e]` after
    clearing denominators to obtain the specialized kernel inclusion.
23. After proving `I-A/2` invertible in `thm:midpoint`, apply the same argument
    to `-A` to justify invertibility of `I+A/2` before computing `Q^*`.
24. State that raw saturation is open in the total manifold immersion-jet
    bundle (local normalization varies continuously with the base point and raw
    jet); density is fiberwise. Use the same wording in the main assembly.
25. In the assembly introduction and proof, say that the two normalized loci
    are separately lifted and saturated and that their raw saturations are then
    intersected. Do not identify this with saturating their normalized
    intersection. After `r=N-n`, `C=p-N`, display
    `r=p-n-C=n(n-1)/2-C`, and make the every-point hypothesis explicit when
    invoking the smooth conclusion of `thm:same-span-elimination`.

## Citation fixes under the operator-approved manual exception

Manuscript key `DJ20` and ledger row `DJ21` refer to one work.  Keep the existing
canonical `DJ21` row and do not create a duplicate. Before revision, check that
the ledger has exactly one `DJ21`, no `DJ20`, journal year 2021, complete
metadata, and `verified-by: operator`.

Apply the metadata and locator corrections documented in
`MANUAL_REFERENCE_CHECK.md`:

- Change all manuscript `DJ20` keys to `DJ21`, retaining the existing
  Proposition 2, Proposition 5, Theorem 6, and equation locators.
- BBG83: cite “Corollary (3.13), Definition (3.24), and Theorem A”; keep the
  Main Theorem (i)--(ii) citation. Complete the Duke bibliographic record.
- CS24: use `Corollary 2.6` at both uses and the published JLMS record, with
  arXiv:2302.08196 retained as an additional identifier.
- DJ21: use the published 2021 Bulletin of the Brazilian Mathematical Society
  record, retaining arXiv:1911.01863.
- Gro85: use printed page 132 at the historical assertion and the complete
  Astérisque/Numdam record.

The localized revisions returned `status=ok` and `compile=ok`; the authorized
whole-paper verification then returned `correct` with no findings, and the
standalone compile produced the final `main.pdf`. Do not replay this historical
checklist. Future work should be limited to operator-requested editorial changes,
most immediately replacing the neutral author placeholders. Any mathematical
change requires a renewed compile and whole-paper verification gate.
