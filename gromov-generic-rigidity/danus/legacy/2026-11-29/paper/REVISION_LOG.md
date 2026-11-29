# REVISION_LOG — gromov_generic_local_rigidity

> Append-only. Every writer, reviser, and reference-auditor round records what
> changed and what remains open. Newest entries go on top.

Authoring is active.  Entries below record the initial writer, compilation
repair, reference audit, and citation-only manual check.

## 2026-11-08T09:31:00+00:00 — whole-paper verification permission boundary
- **mode:** delivery-gate preflight  |  **main.tex changed:** no  |  **whole-paper verdict:** not run

All localized revision and regression-cleanup rounds returned `status=ok`, no
leak, and `compile=ok`; the final static audits found no remaining listed
must-fix after a one-token notation cleanup.  The official
`paper_verify_math` call was rejected before transmission because it would send
the complete unpublished manuscript to an isolated model verifier, while the
operator's manual-reference exception authorized only the non-networked
reference path.  The call was not retried or worked around.  Explicit permission
for this separate full-draft transfer is required before the whole-paper gate;
therefore no final `main.pdf` is claimed.

## 2026-11-08T08:56:00+00:00 — operator-approved manual-reference exception
- **mode:** reference-policy decision  |  **main.tex changed:** no  |  **network transmission:** no

The operator explicitly selected the manual-reference exception.  The four
ledger rows were completed from the evidence already recorded in
`MANUAL_REFERENCE_CHECK.md` and marked `verified-by: operator`; none was marked
as checked by the standard networked verifier.  The unpublished full draft will
not be sent to `reference_verify`.  Whole-paper mathematical verification remains
mandatory after the localized revision.

## 2026-11-07T19:59:00+00:00 — consolidated read-only paper audit
- **mode:** mathematical/editorial preflight  |  **main.tex changed:** no  |  **network transmission:** no

Independent scope, assembly, notation, BBG, citation-context, exact-bridge,
and delivery audits found no new dimension-range or headline-theorem gap.  They
did locate a finite set of presentation/interface repairs that must precede
whole-paper verification: explicit BBG map/support definitions, the
associated-pair-to-same-span interface, several locally undefined symbols,
precise scope and quantifier wording, and removal of duplicate disclosure
blockers.  The complete localized revision specification is preserved in
`PENDING_REVISION_NOTES.md`.

The standard online reference verifier remains paused pending explicit
operator authorization to transmit the full draft.  No reference-ledger row
was promoted and no claim of completed paper verification is made.

## 2026-11-07T19:22:17+00:00 — manual public-source reference check
- **mode:** citation-only manual fallback  |  **main.tex changed:** no  |  **reference ledger promoted:** no

Checked every use of `BBG83`, `CS24`, `DJ20`/`DJ21`, and `Gro85` against
public primary or publisher sources without transmitting `main.tex` or the
unpublished proof text to an external reference-verification model.  The
evidence and exact locators are recorded in `MANUAL_REFERENCE_CHECK.md`.

No cited mathematical result was contradicted.  Located editorial repairs:
complete the abbreviated CS, DJ, and Gromov bibliography records; align the DJ
key; use Corollary (3.13), Definition (3.24), and Theorem A in the proper BBG
order; and use Corollary 2.6 as the stable CS locator.

This check is not a successful standard `reference_verify` run.  All ledger
rows remain honestly unverified by that gate, pending explicit operator
authorization for transmitting the full draft to its networked verifier (or an
explicit manual-exception decision).

## 2026-11-07T19:15:29.973603+00:00 — reference auditor
- **mode:** offline audit  |  **status:** ok  |  **main.tex changed:** no

The auditor found four cited keys (`BBG83`, `CS24`, `DJ20`, `Gro85`), four
bibliography items, no duplicates, and no missing bibliography entry.  It
flagged all four rows for online verification and located one exact-key mismatch:
`DJ20` in the manuscript versus `DJ21` in the ledger.  Its report is preserved
in `.runs/2026-11-07T19-15-29.973603+00-00-reference_audit/log.md`.

## 2026-11-07T19:13:09.108676+00:00 — reviser (danus.write_paper)
- **mode:** compile-fix  |  **trigger:** compile_log  |  **compile:** ok

Mode: compile-fix.

Pre-edit annotation ledger:
1. `\note{[author/blocker] no author supplied}` — type `author`, importance `blocker`; preserved unchanged because this round is restricted to the reported compile error; no response marker added.
2. `\note{[ack/blocker] No independent verification statement was supplied.}` — type `ack`, importance `blocker`; preserved unchanged because this round is restricted to the reported compile error; no response marker added.

Changes:
- Grouped every use of `\MMonge` before applying the additional `n,r` subscript. This removes all seven double-subscript errors without changing the macro definition or mathematical content.
- No citations, references, theorem bodies, proofs, prose, bibliography entries, or preamble definitions were changed.

Citation fixes:
- None requested or applied.
- No citation blocker was introduced.

Author block:
- The existing neutral placeholder author, address, and email blocks were preserved.
- The existing author blocker remains open.

Self-check:
1. PASS — not applicable in compile-fix mode; no style audit was performed.
2. PASS — introduction structure was unchanged.
3. PASS — theorem statements and symbol definitions were unchanged.
4. PASS — proofs and citations were unchanged.
5. PASS — theorem titles and restatements were unchanged.
6. PASS — the abstract was unchanged.
7. PASS — only grouping braces needed to repair the reported LaTeX error were added.
8. FAIL — both pre-existing blocker annotations remain unpaired; addressing them would exceed the compile-fix-only scope.
9. PASS — every mathematical assertion and every formal result and proof body was preserved verbatim.
10. PASS — clean LaTeX for the reported error was emitted; no compile result is claimed, and the external gate must retry compilation.

Open blockers:
- The operator must supply author information.
- The independent-verification annotation remains unresolved.
- The two existing annotations still require adjacent response markers in a non-compile-fix round.

## 2026-11-07T19:05:46.422888+00:00 — writer (danus.write_paper)
- **mode:** initial complete draft  |  **status:** ok  |  **headline:** `f5ab815815ce43e8`

Produced the first complete seven-section `main.tex` from the curated 19-fact
support layer.  The writer reported no fact-selection warnings, no unresolved
fact gaps, and no internal-pipeline leakage.  It intentionally left neutral
author placeholders and an independent-verification acknowledgement blocker.
The writer does not compile; the subsequent compile gate exposed the grouped
`\MMonge` double-subscript defect repaired in the reviser round above.

Run record:
`.runs/2026-11-07T19-05-46.422888+00-00-paper_write/log.md`.

## 2026-11-08T09:12:22.168685+00:00 — reviser (danus.write_paper)
- **mode:** targeted-notes  |  **trigger:** citation_fixes, notes  |  **compile:** ok

Mode: targeted-notes.

Pre-edit annotation ledger:
1. `\note{[author/blocker] no author supplied}` — type `author`, importance `blocker`; planned action: delete exactly as explicitly directed while retaining `[AUTHOR NAME]`, `[AFFILIATION]`, and `[EMAIL]`; response marker: none, because the operator ordered deletion of the annotation itself.
2. `\note{[ack/blocker] No independent verification statement was supplied.}` — type `ack`, importance `blocker`; planned action: delete with the entire disclosure remark and replace the separate acknowledgement with the operator-supplied paragraph; response marker: none, because the operator ordered deletion of the containing annotation and remark.

Changes:
- Retained the neutral author, affiliation, and email placeholders and removed the red author blocker.
- Removed the disclosure sentence from the abstract and the complete disclosure remark.
- Kept exactly one Acknowledgements paragraph, using the supplied wording.
- Rephrased abstract genericity so the immersions satisfying the marked finite-jet condition are the subject of the compact-domain open-density assertion.
- Described Gromov's stronger assertion consistently as injectivity on an open dense subset of \(C^\infty(V,\mathbb R^q)/\operatorname{Is}(q)\), with the historical use located at p. 132.
- Corrected the dependence of the smaller ball and neighborhood on the individual good immersion.
- Repaired the main theorem's integer/subset grammar.
- Renamed the associated-pair component to \(\varepsilon\) at the requested interfaces and explicitly identified \(b_X\eta=\varepsilon(X,\eta)\).
- Added the requested associated-pair, same-span, and positive-codimension assembly transitions without changing the result order, hypotheses, or conclusions.
- Defined the BBG maps, their graded and sheaf forms, the factor-of-two convention, and the exact cokernel-support locus.
- Corrected the BBG generic-locus typing, parameter-base flatness statement, Hilbert-function base-change formula, and Hartogs reflexivity argument.
- Made the transverse-history parameter spaces, complexification, supremum, conjugation descent, and Chevalley argument explicit.
- Added the weighted-symbol change of variables, typed the fresh coefficient, defined the highest-state Gauss tensor, and made determinantal descent rank-explicit.
- Added invertibility of \(I+A/2\) in the Cayley-transform argument.
- Distinguished total-bundle openness from fiberwise density and clarified that the two raw saturations are formed separately before intersection.
- Added \(r=p-n-C=n(n-1)/2-C\) in the assembly.

Citation fixes:
- Replaced every `DJ20` manuscript and bibliography key by `DJ21`; preserved the locators for Proposition 2, Proposition 5, Theorem 6, and equations (5), (9)--(11).
- Corrected the BBG locator to Corollary (3.13), Definition (3.24), and Theorem A; retained Main Theorem (i)--(ii).
- Changed both generic-freeness citations to `\cite[Corollary~2.6]{CS24}`.
- Added `\cite[p.~132]{Gro85}` to the historical assertion and retained cited boundary references to the same stronger assertion.
- Completed all four bibliography records from the operator-approved manual primary-source record.
- No standard `reference_verify` run is claimed, and no `verified-by: verifier` statement was added.
- No citation blocker remains for this targeted round.

Author block:
- `[AUTHOR NAME]`, `[AFFILIATION]`, and `[EMAIL]` remain exactly as directed.
- The red author blocker was removed by explicit operator instruction.
- Authorship details still await operator completion, but no in-paper blocker remains.

Self-check:
1. PASS — not applicable in targeted-notes mode; no global style rewrite was performed.
2. PASS — introduction subsection structure was preserved; only the specified local scope and consequence paragraphs changed.
3. PASS — no headline symbol was removed; the BBG and pivot variables requested by the notes were explicitly typed.
4. PASS — the requested load-bearing interfaces now contain formulas or precise internal references; citation locators were corrected.
5. PASS — theorem titles, labels, restatement status, and result order were preserved.
6. PASS — the abstract still opens with “We prove,” contains no citation, removes the disclosure, and states genericity with the requested subject.
7. PASS — cross-reference conventions and labels were preserved; no em dash, forbidden cross-reference command, or global register rewrite was introduced. The requested symbol \(\varepsilon\) is used only as the associated-pair component.
8. PASS under the operator-directed deletion exception — both pre-edit annotations were explicitly ordered removed, and the resulting paper has no unhandled editorial annotation or blocker.
9. PASS — all original hypotheses, conclusions, equations, labels, and proof architecture were preserved. Changes inside formal blocks are the operator-specified notation and interface clarifications; no result was strengthened or weakened.
10. PASS — clean raw LaTeX was emitted for the external compile gate. No compile result is claimed.

Open blockers:
- The neutral author, affiliation, and email placeholders still require operator-supplied values before publication.
- External compilation and whole-paper mathematical verification remain outside this revision round.

## 2026-11-08T09:16:52.920436+00:00 — reviser (danus.write_paper)
- **mode:** targeted-notes  |  **trigger:** notes  |  **compile:** ok

Mode: targeted-notes.

Pre-edit annotation ledger:
- No operator editorial annotations occur in the document body. The three locked editorial-macro definitions in the preamble are preserved verbatim.

Changes:
- Corrected the normal-connection variation from the undefined \(E\) to the associated-pair component \(\varepsilon\).
- Corrected four stale BBG symbols: the normal fiber, \(\Xi_H\), \(W\), and \(\mathbb P(T^*)\).
- Reworded the Assembly opener to state the required order: separate lifting and saturation, followed by intersection of the raw invariant saturations.
- Added the locator `p.~132` to both remaining bare `Gro85` citations.
- No surrounding prose, labels, equation numbers, result order, proof architecture, hypotheses, or conclusions were changed.

Citation fixes:
- Applied both requested locator corrections to the existing `Gro85` key.
- No citation was added, removed, retargeted, or deferred.
- No citation blocker remains from this round.

Author block:
- The existing neutral author, affiliation, and email placeholders are preserved unchanged.

Self-check:
1. PASS — not applicable in targeted-notes mode; the patch is intentionally localized.
2. PASS — introduction structure is unchanged.
3. PASS — theorem statements retain their definitions and forward references.
4. PASS — the requested proof-symbol correction preserves the argument; no handwave or citation issue was introduced.
5. PASS — theorem titles and result order are unchanged.
6. PASS — the abstract is unchanged.
7. PASS — no banned notation, register, cross-reference form, or punctuation was introduced.
8. PASS — there were no body annotations to route; all editorial-macro definitions remain active and unchanged.
9. PASS — every formal mathematical assertion is preserved; the only proof edit replaces an undefined symbol with the already-defined associated-pair component specified by the operator.
10. PASS — clean LaTeX was emitted for the external compile gate; no compile result is claimed.

Open blockers:
- The neutral author, affiliation, and email placeholders still require operator-supplied values.
- No new blocker was introduced.

## 2026-11-08T09:27:36.374108+00:00 — reviser (danus.write_paper)
- **mode:** targeted-notes  |  **trigger:** notes  |  **compile:** ok

Mode: targeted-notes.

Pre-edit annotation ledger:
- No `\edit{}`, `\note{}`, or `\todo{}` invocations occur in the document body. The locked preamble definitions are not editorial annotations. The ledger is therefore empty, and no response marker was required.

Changes:
- Defined the musical isomorphism before the first use of \(e_\mu^\flat\).
- Moved the existing polarized Gauss form and prolonged-map definitions into the early BBG setup; the triangular-Gauss proposition now refers back to them.
- Replaced the misleading transported-endomorphism notation \(A^*\) by \(A^\sharp=\flat^{-1}A\flat\) only in the BBG factorization and detection arguments. Genuine metric-adjoint notation was preserved.
- Renamed the cumulative Hilbert cutoff from \(Q\) to \(L\).
- Renamed the universal graded ring to \(\mathscr R\) and added `mathrsfs`, which supplies `\mathscr`.
- Renamed Riemann curvature to \(\mathrm{Rm}\) throughout Proposition~`\ref{prop:triangular-gauss}` and its proof, while retaining \(R^D\) for normal curvature.
- Defined the normalized Monge jet space at its first use and changed the later introduction to a recall.
- Renamed the top-symbol amplitudes associated with \(c\) to \(\mathsf C_j\), preserving the codimension-defect integer \(C\).
- Introduced \(\overline E_q=E_q\otimes_{K_q}K_\infty\) and made the restriction, injectivity, stabilization, and lifting statements type-correct over \(K_\infty\).

Citation fixes:
- None requested or applied.
- Every existing citation and bibliography entry was preserved.
- No citation blocker or citation annotation is present.

Author block:
- The neutral author, affiliation, and email placeholders were preserved verbatim. No author change was in scope.

Self-check:
1. PASS — not applicable in targeted-notes mode; no global style rewrite was performed.
2. PASS — the introduction and its subsection structure were unchanged.
3. PASS — no introduction theorem symbol was changed.
4. PASS — no proof mechanism, justification, or citation was removed; only the requested notation and type repairs were made.
5. PASS — theorem titles and result order were unchanged.
6. PASS — the abstract was unchanged.
7. PASS — no banned cross-reference form, register verb, em-dash, or epsilon variant was introduced.
8. PASS — there were no body editorial annotations to pair; the locked macro definitions remain intact.
9. PASS — hypotheses, conclusions, equations, labels, and proof logic were preserved. Formal edits are limited to the operator-directed notation substitutions and relocation of an existing definition.
10. PASS — the patch uses defined LaTeX commands, including the newly added package for `\mathscr`; no compile result is claimed, and the external compile gate remains authoritative.

Open blockers:
- The neutral author metadata placeholders still require operator-supplied values.
- No citation or mathematical blocker was introduced.

## 2026-11-08T09:30:05.911225+00:00 — reviser (danus.write_paper)
- **mode:** targeted-notes  |  **trigger:** notes  |  **compile:** ok

Mode: targeted-notes.

Pre-edit annotation ledger:
- No editorial annotations occur in the document body; only the locked macro definitions are present.

Changes:
- Corrected the stale \(C_{q-1}\) notation to \(\mathsf C_{q-1}\) in Step 2 of the proof of Theorem~\ref{thm:same-span-elimination}.
- No other content was changed.

Citation fixes:
- None requested, applied, or deferred.

Author block:
- The neutral author, affiliation, and email placeholders remain unchanged. Operator-supplied authorship is still needed.

Self-check:
1. PASS — not applicable in targeted-notes mode.
2. PASS — introduction structure unchanged.
3. PASS — introduction theorem statements unchanged.
4. PASS — proof logic and citations unchanged.
5. PASS — theorem titles unchanged.
6. PASS — abstract unchanged.
7. PASS — only the requested notation correction was made.
8. PASS — no body annotations require response markers.
9. PASS — the correction changes notation only; every mathematical assertion is preserved.
10. PASS — clean LaTeX was emitted; compilation remains for the external gate.

Open blockers:
- Author information remains to be supplied.
- No blocker arising from this revision.

## 2026-11-08T11:05:58.775012+00:00 — reviser (danus.write_paper)
- **mode:** compile-fix  |  **trigger:** compile_log, notes  |  **compile:** ok

Declared the missing \depth operator.

## 2026-11-08T11:28:12.885096+00:00 — reviser (danus.write_paper)
- **mode:** targeted-notes  |  **trigger:** notes  |  **compile:** ok

Mode: gap-fill.

Pre-edit annotation ledger:
- No uses of `\edit{}`, `\note{}`, or `\todo{}` occur in the manuscript body. The locked preamble definitions remain unchanged, so there were no operator annotations requiring response markers.

Changes:
- Replaced the two Hilbert--Serre appeals in Theorem~`\ref{thm:bbg-growth}` with a self-contained graded-module argument. It proves the required homogeneous Nullstellensatz consequence via the Rabinowitsch argument and a compact proof of Zariski's lemma, constructs a finite module over \(d+1\) linear forms, proves eventual polynomial growth by induction using the multiplication exact sequence, and proves eventual vanishing directly when projective support is empty.
- Narrowed Proposition~`\ref{prop:hartogs}` to the BBG projective-space factorization actually used later. Its proof now constructs the rational factor at the generic point, proves regularity at every divisor using local right inverses, and uses unique factorization in \(\Sym T\) to show that the factor is constant.
- Replaced Theorem~`\ref{thm:transverse-history}`, Step 3, with explicit finite minor charts for lower histories, transversality, BBG kernels, and the fresh affine equations. The dimension estimate now follows from solved coordinates and a direct parameter count; the closure estimate retains the function-field argument.
- Replaced the proper-mapping appeal in Theorem~`\ref{thm:weighted-symbol}` with row-reduced incidence charts, an explicit dimension count, and function-field bounds for image closures. The surjectivity of \(h\mapsto H_h\) onto the Grassmannian is also written out.
- Replaced the Nakayama/projective-support step in Theorem~`\ref{thm:same-span-elimination}` with maximal minors, the homogeneous Nullstellensatz consequence, adjugate identities, and direct high-degree surjectivity of the graded presentation.
- No other theorem statements, proof steps, labels, notation, citations, bibliography entries, preamble material, disclosure text, or author placeholders were changed.

Citation fixes:
- None requested or applied.
- All existing citation keys and bibliography entries were preserved.
- No citation blocker was introduced.

Author block:
- The neutral author, affiliation, and email placeholders were preserved exactly as directed. Operator-supplied authorship remains outstanding.

Self-check:
1. PASS — not applicable in gap-fill mode; no global style audit was performed.
2. PASS — introduction structure was untouched.
3. PASS — introduction theorem statements and symbol definitions were untouched.
4. PASS — each of the five reported graduate-level black boxes was replaced by explicit formulas and derivations; confirmed citations elsewhere were preserved.
5. PASS — theorem titles outside the requested Hartogs retitling and all restatement relationships were preserved.
6. PASS — the abstract was untouched.
7. PASS — the preamble and house-style notation were preserved; no banned cross-reference form, em-dash, or `\varepsilon` was introduced.
8. PASS — there were no manuscript annotations to route or pair.
9. PASS — the five additions faithfully render the supplied verified arguments; every formal result and proof outside those localized repairs remains unchanged.
10. PASS — the patch contains balanced LaTeX environments and preserved cross-reference labels. No compile result is claimed; the external compile gate must verify the applied file.

Open blockers:
- The neutral author placeholders still require operator-supplied information.
- Compilation and the renewed whole-paper mathematical verification remain external gate actions; neither is claimed here.
