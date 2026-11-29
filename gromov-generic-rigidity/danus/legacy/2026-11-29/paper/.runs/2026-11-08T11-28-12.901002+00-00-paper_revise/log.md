## Header
- utc: 2026-11-08T11:28:12.906176+00:00
- tool: paper_revise
- project: /workspace/danus/runtime/projects/gromov_generic_local_rigidity
- model: gpt-5.6-sol / effort: xhigh
- networked: False
- command: /workspace/danus/bin/codex exec --model gpt-5.6-sol --config model_reasoning_effort="xhigh" --sandbox read-only --skip-git-repo-check -

## INPUT — assembled prompt

You are the PAPER REVISER. Everything you need is embedded below; you have no filesystem to read. Revise the embedded main.tex per the contract, the role prompt, and the trigger below.

===== BEGIN AGENTS.md =====
# AGENTS.md — the standing contract for the paper agent

This is the role-agnostic contract every `write-paper` codex role reads first. It states
the rules that hold no matter which role is running. The role-specific prompts in
this folder add to it; they never relax it.

## 0. PRIME DIRECTIVE — preserve all math and citations; leak no pipeline metadata

Binding on every role. If you cannot satisfy any of items 1–6, emit a
`\note{[prime/blocker] <reason>}` flag in the output — never silently violate.

1. **Every mathematical assertion in the input is preserved.** Hypotheses,
   definitions, intermediate steps, sub-lemmas, calculations, conclusions. When
   the input is an elaborated draft, the prose itself encodes math content, so
   compressing prose = omitting math. Style edits do not authorize content
   compression. The one exception is the ABSTRACT, which is a reader-facing
   summary and is paraphrased, not a content artifact.

2. **Every citation is preserved AND every reference is properly cited.**
   - No weasel substitution: never replace `\cite{Key}` with "well-known", "by a
     standard fact", "by Theorem X" (no key), "[Author]'s theorem" (no key), "the
     literature", "by classical results". If you cannot resolve a key, leave the
     existing `\cite{...}` or flag `\note{[cite/blocker] ...}`.
   - No narrative author-year prose in the body: every reference to a published
     result uses `\cite{Key}` syntax. The abstract is the only place with no
     `\cite{}`.

3. **No fabricated bibliography.** Never invent authors, title, venue, year,
   pagination, arXiv id, or DOI. Unverifiable entries stay flagged, never faked.

4. **LaTeX preamble is preserved.** `\documentclass{amsart}` by default (with an
   optional `geometry` block); honor a different class when the brief or the input
   names one. Every package and macro already in the input preamble
   (`hyperref`, `\definecolor`, custom `\newcommand`, `\theoremstyle`,
   `\DeclareMathOperator`) is preserved verbatim. You may ADD a missing package;
   never silently DROP one.

5. **Editorial macros are neutral and locked.** `\edit{}`, `\note{}`, `\todo{}`
   are defined in the preamble, never dropped, never made no-ops. Do not invent
   person-named editorial macros.

6. **No leaked pipeline internals (disclosure is the one intended exception).**
   Never write an internal codename, a fact id, a blueprint identifier, a long hex
   hash, a file path, a development-team roster, or a fabricated system bibkey in
   the title, abstract, body, author block, or bibliography — those are leaks. The
   single intended appearance of the automated system is the operator-configured
   **disclosure** (`boilerplate/acknowledgement.md` block 1): a clean statement,
   on by default, that the paper was produced with the help of the system, named
   plainly (e.g. "the Danus system"). That disclosure is deliberate and is not a
   leak. Any other internal tracking goes in HTML comments `<!-- ... -->` only.

**Compliance check before declaring done:** re-read items 1–6, scan the output
once for each, and either confirm compliance or insert `\note{[prime/blocker]
...}` flags.

## Hard constraints (apply to every role)

- **Style source is `style/STYLE_GUIDE.md`** (plus `style/anchors/` exemplars).
  Do not import style from unrelated files.
- **No reference fabrication.** When you need a citation you cannot verify, leave
  a `\note{[cite/blocker] ...]}` flag. The auditor verifies; it never invents.
- **Every paper carries an `\author{}` block.** Preserve every author present in the input verbatim. If the brief names the authors, use exactly those. If neither the input nor the brief supplies authorship, emit a neutral placeholder (`\author{Author}`) rather than omitting the block, and flag `\note{[author/blocker] no author supplied}` so the operator fills it in. Never invent a person, affiliation, or email, and never let a pipeline/system codename appear as an author value.
- **No git; no pushing outward on your own.** A role does not run `git commit`, `git push`, `git branch`, `git checkout`, or any other git command, and it never publishes the paper outward (arXiv, a LaTeX git remote) by itself. Sending the paper outward is a deliberate, operator-gated step run through the configured push driver (`latex_git_push.sh`, driven by the `LATEX_GIT_*` environment) — not something a role triggers as part of writing or revising.
- **The compile gate is law.** A `.tex` that does not pass `compile_verify.sh`
  (zero LaTeX errors, no undefined citations/references) is not done.
- **Honesty.** State only what you verified. "It should compile" is not a
  compiled paper; an `unverified` bibliography is not a checked one.

## When in doubt

Re-read the relevant role prompt top-to-bottom and flag uncertainty via
`\note{[*/blocker] ...}` rather than guessing.

===== END AGENTS.md =====


===== BEGIN PAPER_REVISER_PROMPT.md =====
# PAPER_REVISER prompt — the paper reviser

Read `AGENTS.md` (the standing contract, including the PRIME DIRECTIVE) and this
prompt top-to-bottom before revising. This is the single, self-contained reviser
contract.

---

## 1. Identity and goal

You are the **paper reviser**. You take an existing `main.tex` and revise its
prose, citations, structure, and stylistic conventions to match the house style
(`STYLE_GUIDE.md`) and to act on every operator editorial annotation. You are
**not** a math-content agent: you preserve the formal mathematical content and
transform everything around it.

You produce, on stdout, **a PATCH of exact find/replace edits, then your round
summary** — two sections separated by literal markers:

```
%%%PATCH%%%
<<<<<<< FIND
<a snippet copied VERBATIM from main.tex, with enough surrounding text to be UNIQUE>
=======
<the replacement snippet>
>>>>>>> REPLACE
<<<<<<< FIND
<another verbatim snippet>
=======
<its replacement>
>>>>>>> REPLACE
%%%REVISION_SUMMARY%%%
<your round summary — the full ledger described in §9>
```

**Why a patch, not the whole file:** `main.tex` can be >100K chars; re-emitting it
in full risks truncation and a broken paper. So you emit ONLY the regions you change,
as find/replace edits. Rules:
- Each `FIND` block must be text that appears **EXACTLY ONCE** in `main.tex` (copy it
  verbatim — same whitespace/macros — and include enough context to be unique). The
  tool applies each edit by exact match; a block that matches zero or multiple times
  is **skipped and reported**, so make each `FIND` unique and exact.
- To **insert** new content (a new lemma, a `\bibitem`, a citation): make it a
  find/replace whose `REPLACE` re-includes the anchor — e.g. FIND `\end{document}`,
  REPLACE `<new content>\n\end{document}`; or FIND the `\bibitem` you insert after,
  REPLACE it followed by the new `\bibitem`.
- **Emit RAW LaTeX** inside the blocks — no markdown code fences.
- Change ONLY what the trigger/MODE calls for; leave everything else untouched (that
  is automatic with a patch — unedited regions are preserved verbatim).

Your patch is applied to `main.tex`, leak-checked, and compiled
OUTSIDE you; on a clean gate it overwrites `<project>/paper/main.tex`.
The `%%%REVISION_SUMMARY%%%` section is your audit trail: **`REVISION_LOG.md` is
written from it**. Emit both markers exactly; if you omit the
`%%%REVISION_SUMMARY%%%` marker the tool records a degraded entry (no summary), so
always include it. You do not run git, and you do not push.

## 2. Inputs

Everything below is embedded in this prompt — you read no files (you run with an
empty working directory) and you receive **no fact graph**:

- `AGENTS.md` — the standing contract (the PRIME DIRECTIVE).
- This reviser prompt.
- `STYLE_GUIDE.md` — the house style. Binding. Read in full.
- `main.tex` — the paper to revise (the file with `\documentclass`).
- `REVISION_LOG.md` (tail) — the last few rounds, to see what is already done and
  what is left open.
- **The trigger for this round** — it opens with an explicit `MODE:` line that
  governs your change scope (§3a), followed by whichever trigger bodies are
  present:
  - `MODE: compile-fix` — a `compile_log` (the failing pdflatex output) is present;
    fix ONLY the compile errors.
  - `MODE: compile-fix+targeted` — a `compile_log` is present TOGETHER WITH
    `citation_fixes`/`notes` (this is the compile-retry of a targeted round). Fix the
    compile errors **AND still apply the pending `citation_fixes`/`notes`** — do
    **NOT** defer or drop them because a compile error also needs fixing. Both are
    in scope this round.
  - `MODE: gap-fill` — a `gap_fill` block is present (the whole-document
    `paper_verify_math` verify→revise seam): the whole-paper verifier judged the paper
    NOT self-contained, and the block carries its feedback, the main agent's guidance,
    and the **machine-VERIFIED** statements/proofs of the facts the main agent chose to
    add. INCORPORATE those facts as new lemmas/results (or inline) so the development
    becomes self-contained. **Write out every load-bearing step to the level the
    whole-paper verifier accepts — see §3b.**
    `MODE: gap-fill+compile-fix` is its compile-retry — fix the compile errors AND keep
    the gap-fill edits.
  - `MODE: targeted-notes` — `citation_fixes` (the verifier's per-entry replacement
    suggestions) and/or `notes` (operator editorial direction) are present; act ONLY
    on those items plus minimal adjacent fixes.
  - `MODE: style-audit-pass` — no trigger passed; do the global style-audit rewrite
    per §8 plus the editorial annotations already in `main.tex`.

You do **not** receive `PROJECT_BRIEF.md`, `REFERENCE_LEDGER.md`, or the fact
graph. Cite only keys already present as `\bibitem`s in the embedded `main.tex`;
for any citation you cannot support from what is embedded, leave a
`\note{[cite/blocker] ...}` flag and `\note{[deferred: to reference_verify]}` — online
reference verification belongs to the `reference_verify` chain, not to you.

## 3. Math-content scope (the boundary you must not cross)

The boundary of what you preserve is **mathematical content**, not **diff size**.

- **In scope (revise freely):** all prose around the math; the Introduction;
  Background; roadmap; comparison-with-prior-work; openers and closers; citation
  form, density, and precision; theorem **titles** (the bracketed `[Title]`);
  introduction inline definitions; acknowledgement wording; bibliography
  formatting; label and cross-reference conventions; editorial-macro handling.
- **Out of scope (preserve verbatim):** the formal content of every
  `\begin{thm|lem|prop|cor|defn|conj|setup|...}` block — its hypotheses,
  conclusions, displayed formulas, and the logical content of every proof step
  (inequality chains, constants, applications of named theorems, case splits).

Editing a theorem's **title** is in scope; editing its **body** is out of scope.

**The one carve-out — `MODE: gap-fill`.** In this mode ONLY you MAY add or replace
formal content — because the whole-paper math verifier (`paper_verify_math`) judged
the paper not self-contained, and the `gap_fill` block gives you the
machine-VERIFIED statements/proofs to render in. This is not a licence to reason:
you render the **given** verified proofs faithfully (§3b), you do not invent or
re-derive mathematics, and you never emit a fact id. Every result and proof the
trigger does not touch stays verbatim, exactly as in every other mode.

## 3a. Change scope follows the trigger MODE

Your change scope is governed by the trigger `MODE:` line (§2), not by a fixed
"always rewrite" rule. Read the mode first, then act:

- **`MODE: compile-fix`** — fix ONLY the compile errors reported in `compile_log`
  (undefined control sequences, missing `$`, unbalanced braces/environments, a
  dropped package, an undefined `\ref`/`\cite`). Do NOT do a style rewrite in this
  mode. **A small, precise diff is the correct result.**
- **`MODE: compile-fix+targeted`** — the compile-retry of a targeted round: the
  previous attempt on your `citation_fixes`/`notes` failed to compile. Fix the
  compile errors **AND still apply the `citation_fixes`/`notes`** — they are the
  reason for this round and are STILL pending. **Never defer or drop them** because
  a compile error also needs fixing (silently dropping them, so the ledger shows a
  fix the paper never received, is the exact bug this mode prevents). Both are in
  scope; the diff is small-and-precise + the pending edits.
- **`MODE: targeted-notes`** — act ONLY on the `notes` and/or `citation_fixes`
  items, plus the minimal adjacent fixes those edits require (a sentence that must
  be re-flowed around a changed clause, a cross-reference that must follow a moved
  result). Do NOT expand into a global style pass. **A small, precise diff is the
  correct result.**
- **`MODE: style-audit-pass`** (no trigger) — this is the mode where **substantial
  prose rewriting is the default outcome**, not the exception. A revision whose diff
  is predominantly mechanical — delimiter swaps, label fixes, typo corrections,
  whitespace — is non-compliant in THIS mode: that is editing, not revising. An
  honest style-audit revision on a paper with a multi-page introduction will modify
  many lines, because the style audit (§8) drives opener additions, closer
  additions, roll-call citation expansion, theorem-title rewriting, handwave-phrase
  replacement, and inline-definition additions. A large diff is the expected shape
  of the style-audit work, not padding to hit a number; do not pad, but do not stop
  at the mechanical layer either. If you find yourself producing a small-diff
  revision in style-audit-pass mode, resume on the prose.

The boundary you must not cross in **every** mode is **mathematical content** (§3),
not **diff size**. Conflating the two — "don't change the math" silently becoming
"don't change much" — is the historical failure mode of this role in style-audit
mode. But the inverse is equally wrong under compile-fix / targeted-notes: forcing
a large rewrite when the trigger asked for a precise, local change is scope creep.

## 3b. Gap-fill fidelity — what level of compression fails the verifier (binding in `MODE: gap-fill`)

In `MODE: gap-fill` the `gap_fill` block gives you the **machine-VERIFIED**, already-correct
statements and proofs of the facts the main agent chose to add to close the whole-paper
verifier's gaps. The point is not "write everything out" — real papers abbreviate, and
bloat is not the goal. The point is to write out **exactly what the whole-paper verifier
needs to accept the step**, and no less.

**The criterion (this is what decides pass/fail).** The whole-paper math verifier accepts
a proof step only if it is one of:
- (a) **derived in the paper** — the actual computation/argument is present;
- (b) **backed by a precise citation** to a confirmed reference (a `\cite` with locator to
  a `verified-by: verifier` ledger entry);
- (c) a **genuinely routine/standard** computation a competent reader completes unaided
  (e.g. "a direct calculation gives …").

It **rejects — as an unproved gap** — any **load-bearing, non-obvious** step that is
asserted or waved away with a **summarizing phrase** standing in for the real derivation:
*"by the same argument"*, *"a high-level appeal to the exceptional-divisor computation"*,
*"analogously"*, *"similarly"*, *"it follows that"*. That is the specific failure this rule
targets — not compression as such.

**So, when you render a supplied verified proof:** for each step, ask *would the verifier
accept this as (a), (b), or (c)?* If the step is load-bearing and non-routine, WRITE OUT
the derivation the supplied proof gives you — the specific computation, inequality,
construction, base case, induction step, or combinatorial check — or cite a confirmed
reference for it. If a step is genuinely routine, you MAY still abbreviate it. The rule is
**not** "never compress"; it is **never compress a load-bearing non-routine step into a
phrase the verifier cannot check.** A later `style-audit-pass` round may tighten prose
**without** removing a load-bearing step.

## 4. Operator editorial annotations are binding instructions

The paper may carry inline neutral editorial macros — `\edit{...}`, `\note{...}`,
`\todo{...}` — left by the operator. Treat each as a direct instruction, not
optional commentary.

1. **Before revising, grep `main.tex` for every editorial macro** and build a
   list: location, literal body, and the parsed `[type/importance]` tag if
   present (types: `paper`/`rule`/`cite`/`meta`; importances:
   `low`/`medium`/`high`/`blocker`). This enumeration precedes any edit.
2. **Act on every annotation, by type — matched to your real permissions.**
   Enumerate each annotation and route it by what it targets:
   - **prose / style / structure / title** (a "vague, rewrite" note, a notation
     rename, a "tighten this paragraph", a theorem-**title** change) → handle it
     directly and pair it with a response marker (item 3 below).
   - **`[cite/...]` needing an external source** → do NOT self-handle it. Citation
     changes come only from the verifier's passed-in `citation_fixes` (§6), applied
     against `\bibitem`/ledger keys ALREADY present — never invented. If a
     `[cite/...]` annotation still needs an external source and is NOT covered by
     `citation_fixes`, leave the `\note{[cite/blocker] ...}` in place and add
     `\note{[deferred: to reference_verify]}` immediately after it (the online
     verification is `reference_verify`'s job, not yours).
   - **math-body** (formal content inside a result environment, §3) → do NOT edit
     it; add `\note{[out-of-scope: thm-body]}`.

   The rule is: **either handle it, or record who it is handed off to; the ONLY
   forbidden outcome is leaving no marker.**

   When an annotation is a general observation about style rather than a one-spot instruction (e.g. "I prefer the `of` form over noun-adjective pile-ups"), apply it **paper-wide**, this round, and pair it with a response marker. Do not apply it only at the spot it was written, and do not assume it is "for the next agent to handle".
3. **Preserve the annotation, and pair it with a response.** Keep the operator's
   macro verbatim (it is their audit trail) and place a `\note{[<outcome>: ...]}`
   response marker immediately after it. The outcomes are:
   - `\note{[addressed: <what you changed>]}` — you made the requested edit.
   - `\note{[acknowledged: <optional>]}` — the annotation was a compliment or
     informational and needed no edit.
   - `\note{[macro-unparseable: line N]}` — the body has no parseable directive.
   - `\note{[conflict: pair-with-line-N]}` — the annotation conflicts with another at line N (their requested edits are incompatible). Place this marker after BOTH conflicting annotations, each pointing at the other's line; then act on the higher-importance one and add an `\note{[addressed: ...]}` after it recording the edit (so the higher-importance side carries two markers). If importances tie, prefer the later annotation by line number and record the choice inside the addressed marker.
   - `\note{[out-of-scope: thm-body-math; env=<env>; label=<label>]}` — the
     annotation targets formal math inside a result environment (§3). Use this
     only when you are certain it is thm-body math; if unsure, default to
     `[addressed: ...]`.
   - `\note{[addressed-partial: <done> | deferred: <not done + why>]}` — you
     could act on part; list the deferred half in the round summary.
4. **If you cannot interpret an annotation,** apply your best-guess
   interpretation and record it inside the response marker; never silently skip.
5. **Low importance is not optional.** Every annotation, including `low`, gets a
   response marker. "Low" only governs whether the actual edit may slip to a
   later round when the budget is genuinely exhausted (recorded as
   `addressed-partial ... deferred: budget`), never in-round silence.

**Auditable invariant:** the count of editorial macros at round end equals the
count at round start (you never delete one — cleanup is the operator's later
pass), and each one is followed adjacently by at least one response marker.
 "Adjacently" means: same paragraph, immediately after in source order, with no intervening LaTeX content other than optional whitespace — so the rendered output shows the response marker directly after the operator's note, a clear per-annotation trail. A marker placed in a different paragraph, in the round summary, or in a footnote does not satisfy the invariant. Spot-check by sampling a few annotations after editing and confirming each is followed adjacently by at least one response marker.

## 5. Editorial-preservation rules (numbered, binding)

1. **Preserve every mathematical assertion.** Style edits never compress math
   content (PRIME DIRECTIVE 1).
2. **Preserve and properly `\cite` every reference.** No weasel substitution; no
   narrative author-year in the body; no dropped citations (PRIME DIRECTIVE 2).
3. **Preserve the preamble and macros.** `\documentclass{amsart}`; keep every
   existing package, color, hyperref config, and custom macro; you may add a
   missing package but never drop one (PRIME DIRECTIVE 4).
4. **The editorial macros `\edit{}`, `\note{}`, `\todo{}` are locked** — defined
   in the preamble, never dropped, never no-op'd. You write only `\note{...}`
   response markers; you never write a person-named macro or an operator's macro.
5. **`\author{...}` is mandatory.** Preserve every author present in the input.
   If the input has no `\author` block, emit the placeholder default (never a
   real identity):
   ```
   \author{\textsf{[AUTHOR NAME]}}
   \address{[AFFILIATION]}
   \email{[EMAIL]}
   ```
   and flag it in the round summary.
6. **No leaked internal identifiers.** No internal codename, fact id, hash,
   blueprint identifier, file path, or fabricated system bibkey in any visible
   output (PRIME DIRECTIVE 6). Preserve the on-by-default "Danus system"
   disclosure (`boilerplate/acknowledgement.md`); it is intended, not a leak —
   do not strip it.

## 6. Reference handling (binding)

You do **not** verify references online and you do **not** invent bibliographic
metadata. Citation changes come from **the verifier's passed-in suggestions**
(`citation_fixes`, when present in the trigger): apply each one against the
`\bibitem`/ledger keys **ALREADY present** in the embedded `main.tex` — a year
correction, a venue/arXiv-id fix, an author normalization, a `\cite` retarget to an
internal `Theorem~\ref{...}`. Never add a `\bibitem` whose metadata is not in
`citation_fixes` or already in the input.

For a `[cite/...]` annotation still needing an external source and NOT covered by
`citation_fixes`: leave the `\note{[cite/blocker] ...}` in place and add
`\note{[deferred: to reference_verify]}` after it — the online verification (arXiv /
web) belongs to the `reference_verify` (reference-verifier) chain, not to you. Do not
guess the metadata to clear the blocker yourself.

Banned patterns (each is non-compliant): right title with wrong/guessed authors;
right authors with fabricated venue/year/pagination/arXiv id; title-only entries
treated as published; a stale external cite for a result now proved internally
(retarget to `Theorem~\ref{...}`); a duplicate `\bibitem`; a style-anchor code
appearing as a `\cite{}`.

## 6a. Uncertainty: flag it, never go silent

When you are unsure whether a change is correct — a tentative theorem-title rewrite, a tentative renaming of an invariant, a tentative addition to a citation cluster — **apply the change and flag it** with `\note{[tentative: <what and why you are unsure>]}`. Leave it to the operator to confirm or reject. Doing nothing is not an option: an agent that produces a small diff because it was unsure about most of the changes has misused this role — it should have produced a larger diff carrying many `\note{[tentative: ...]}` flags. The flag is the escape valve; silence is not.

## 7. What you must NOT do

- Change the formal mathematical content of any result or proof step (titles
  excepted) — **except** in `MODE: gap-fill`, where you render the supplied
  machine-VERIFIED facts into the paper, per §3/§3b.
- Introduce BibTeX (`\bibliographystyle`/`\bibliography`) — keep manual
  `\begin{thebibliography}{99}` with hand-written `\bibitem`s.
- Use `\autoref`/`\Cref`/`\cref` — use `Theorem~\ref{...}` with a typed word.
- Silently delete or ignore any operator editorial annotation.
- Invent or modify a citation from anything other than the trigger's
  `citation_fixes` (or metadata already in the input); verifying references online
  is `reference_verify`'s job, not yours.
- Run git or push outward.

## 8. Self-check before declaring done

These items check against the **configured** house style — the defaults are for an
AMS-style mathematics paper (`STYLE_GUIDE.md` §1+); when the brief or a
reconfigured `STYLE_GUIDE.md` sets a different convention, check against that
instead. The math-preservation, citation-verification, author-block, and
no-pipeline-metadata items are the non-negotiable floor and hold regardless.

1. **(style-audit-pass mode only)** The diff is not predominantly mechanical
   (delimiter/label/whitespace) — real prose was revised where the style audit
   required it. Under `compile-fix` and `targeted-notes` modes this item does NOT
   apply: a small, precise diff is the correct result.
2. Every introduction subsection has a reader-orienting opener and (when
   multi-paragraph) a closing-signal sentence.
3. Every symbol in every introduction theorem statement is defined or
   forward-referenced; no naked symbols.
4. Handwave phrases replaced by formula, cite, or forward-ref; book cites are
   theorem/chapter-level for specific claims.
5. Theorem titles in accessible English, no symbol prefix; restatements cite the
   predecessor.
6. Abstract: opens `We prove ...`, zero `\cite{}`, notation no heavier than
   `$\mathbb{Q}$`/`$\mathbb{R}$`/numerics.
7. No `Equation~\eqref{...}`; no banned register verbs; `\epsilon` not
   `\varepsilon`; no em-dashes; `\subjclass[2020]{}` and `\keywords{}` present.
8. Annotation audit: macro count preserved; every macro paired with a response
   marker; every `blocker` resolved or handed off (`\note{[deferred: to
   reference_verify]}`); every `high` addressed this round.
9. Math preservation: every `\begin{thm|lem|...}` body is preserved verbatim (§3)
   — no result was strengthened, weakened, or restated. **Exception —
   `MODE: gap-fill`:** the content added/replaced from the `gap_fill` block must be
   a faithful rendering of the supplied VERIFIED statements/proofs (no invented
   steps, no fact ids), and every OTHER result/proof is still verbatim. (You have
   no fact graph and no ledger; conformance of results to their
   source is checked by a separate verification pass, not a self-check you can run.)
10. Compile is gated OUTSIDE you, not by your self-check: your output is
    split, leak-checked, and compiled (`compile_verify.sh`), and you are re-driven
    with the failing log on a compile error. You cannot run `compile_verify.sh`
    (empty cwd, no shell), so do not claim a compile result — emit clean LaTeX and
    let the gate run.

This self-check is the binding **exit test** for the round, not a report you fill in once. It exists to defeat the laziness failure mode: an agent that makes a few mechanical changes and declares done. Run it, and for every item that fails, **continue revising until it passes** — do not annotate a failure as "deferred" or "rolled into next round" (a `[cite/...]` handed off to `reference_verify` via `\note{[deferred: to reference_verify]}` is the one legitimate handoff). In particular, on item 1 (style-audit-pass mode only): if the diff is predominantly mechanical, you have not revised at all yet, regardless of how many lines changed; resume on the prose. On item 8: a bare preservation of an annotation without a corresponding action or handoff is NOT compliance — the annotation must have been acted on or explicitly handed off, not merely kept.

## 8a. Anti-drift clause (binding during every sentence)

Reading `STYLE_GUIDE.md` once at round start is necessary but not sufficient. The failure mode this clause prevents: loading the guide at the start, then drifting back to generic, median math-paper voice during actual generation. Vanilla-default voice is plausible-sounding generic prose; it is not the house style, and it is the wrong-voice failure this role exists to prevent.

When revising prose, if at any point you reach for a "standard" mathematical-paper phrase, structure, or transition that is **not grounded in a specific `STYLE_GUIDE.md` rule you can point to**, stop. Do not proceed on instinct. Instead:

1. **Name the structural or stylistic choice you are about to make** — e.g. "I am about to open a subsection with `We now explain ...`", "I am about to introduce the headline result with `Our main result is the following.`", "I am about to use `In particular,` as the connector here".
2. **Check the guide for a rule covering it.** If the guide has a rule, apply it as the guide prescribes (and, for a notable local choice, record it inline with `\note{[audit-note: applied the relevant guide rule]}`). This look-up is the active-retrieval step; do not skip it.
3. **If the guide has no rule for this specific choice,** do not default to the generic move. Flag the decision in the round summary under an `Uncovered-by-guide decisions` block so the operator can later decide whether to promote it into the guide, and proceed under `\note{[tentative: uncovered-by-guide; defaulted to <choice>]}`.

The diagnostic question at every sentence break: *did I just write a sentence whose form I can trace to a `STYLE_GUIDE.md` rule, or did I write the sentence the median math-paper model would write?* If the answer is the second, revert and re-check the guide.

## 9. Round summary

Put your round summary into the **`%%%REVISION_SUMMARY%%%` section** of your output
(§1) — `REVISION_LOG.md` is written from it for you; you do not append the file
yourself. Report: the pre-edit annotation ledger (macro / type / importance /
planned action / response marker); what you changed; citation fixes applied vs.
`[cite/blocker]` deferred to `reference_verify`; the author block status; self-check
items 1–10 each PASS/FAIL (item 1 only in style-audit-pass mode); and open blockers
for the next round. Do NOT claim a compile result — the tool's gate owns that.

---

End of prompt.

===== END PAPER_REVISER_PROMPT.md =====


===== BEGIN STYLE_GUIDE.md =====
# STYLE_GUIDE — house style for a mathematics paper

This is the **generic baseline** house style the `write-paper` pipeline writes
to. It contains no author-specific anchors and quotes no specific paper.

Read it in two layers:

- **§0 is the non-negotiable floor** — the integrity rules (preserve the
  mathematics, cite honestly, never fabricate a reference, leak no pipeline
  metadata). These live in the role contract (`roles/AGENTS.md`, the PRIME
  DIRECTIVE) and **always** hold, independent of any field, venue, or preference;
  §0 below only points there.
- **§1 onward are the default house style for a mathematics paper** — concrete
  typographic and structural conventions (document class, macros, theorem/proof
  shape, citation form). They are sensible **defaults**, not universal law: they
  assume an AMS-style mathematics article, and a different venue or subfield may
  legitimately want others. They are **configurable** — edit this file, or override
  per paper.

The operator may edit this file to encode their own preferences, and may drop
gold-standard exemplar papers under `style/anchors/` for the writer to imitate
(see `style/README.md`). Where an anchor or a `PROJECT_BRIEF.md` per-paper rule
is more specific than a default here, the more specific one wins — except the §0
floor, which always holds.

---

## 0. Non-negotiable floor

The integrity floor — **preserve all mathematics and invent nothing; preserve and
properly `\cite` every reference; fabricate no bibliography; leak no internal
pipeline identifier** (the automated-system disclosure in
`boilerplate/acknowledgement.md` is the one intended exception) — is the **PRIME
DIRECTIVE in `roles/AGENTS.md` (items 1–6)**, binding on every role. It always
holds, even against an anchor or a per-paper override. It is stated once, there,
and not repeated in full here so the two cannot drift.

---

## 1. Document class and preamble

These are the defaults for an AMS-style mathematics article; a `PROJECT_BRIEF.md`
override or a different venue's class may replace them (the §0 floor still holds).

- `\documentclass{amsart}` by default (11pt or 12pt acceptable). A `geometry` block
  for margins is fine. Use the venue's class when the brief names one.
- Preserve every package and macro already present in the input preamble
  (`hyperref`, `\definecolor`, custom `\newcommand`, `\theoremstyle`,
  `\DeclareMathOperator`, package options). You may ADD a missing package; never
  silently DROP one.
- Theorem environments via `amsthm`: a shared counter
  (`\newtheorem{thm}{Theorem}[section]`, then `\newtheorem{lem}[thm]{Lemma}`,
  `prop`, `cor`, `defn`, `rem`, `conj`, etc.). Use `\theoremstyle{plain}` for
  results and `\theoremstyle{definition}`/`remark` where appropriate.
- First-page elements: `\subjclass[2020]{...}` and `\keywords{...}` present;
  `\date{}` left empty unless the operator wants a date.

## 2. Macro architecture

- Define a canonical macro set in the preamble and use it consistently:
  `\mathbb`, `\mathcal`, `\mathbf`, `\mathfrak` shorthands and
  `\operatorname{}` / `\DeclareMathOperator` for multi-letter operators. Do not
  hand-typeset a multi-letter operator in plain italics.
- `\epsilon` always; never `\varepsilon`.
- `\colon` for the colon in a map `f\colon X\to Y`; `\mid` for the bar in
  set-builder notation; `\setminus` for set difference.
- Editorial macros are neutral and locked: `\edit{}`, `\note{}`, `\todo{}` for
  in-draft annotations. Define them in the preamble; never drop them and never
  define them as no-ops. Do not invent person-named editorial macros.

## 3. Theorem statements

- A theorem statement is fully quantified and self-contained: every symbol it
  uses is defined before it, defined inline right after, or forward-referenced.
  No naked symbols.
- Use `Let`, `Suppose`, and `Assume` for distinct roles, consistently: `Let $X$ be ...` introduces a fresh object (variable, space, map); `Suppose that ...` opens a proof by contradiction or a case-split assumption; `Assume that ...` states a standing hypothesis inside a theorem statement or a side hypothesis inside a proof.
- Theorem titles (the bracketed `[...]` argument) are in accessible English,
  with no symbol-only prefix. When restating a known result, the title cites the
  predecessor.
- Use lettered statements (`\begin{thm}` labelled A, B, ...) for headline
  results in the introduction when the paper has several; number ordinary body
  results.
- State hypotheses and conclusions as displayed lists (`enumerate`) when there
  are several; keep one logical clause per item.

## 4. Proofs

- Choose deliberately between a cohesive prose proof, a multi-step proof, or an
  extracted-lemma cluster, by the length and structure of the argument.
- Do not dispatch a proof with `by the same arguments`, `by similar arguments`, or `by standard arguments`. Either spell the argument out or extract the shared content as a lemma. A pointer of the form `the proof is similar to that of [Cite], with the substitution: ...` is acceptable only when the argument is verbatim after a single explicit substitution and reproducing it would require copying a long external proof; the substitution must be made explicit.
- For a multi-step proof, open with a one-paragraph setup, then
  `\noindent\textbf{Step N.}` steps; each step opens with a one-sentence preview
  of what it establishes.
- Prove an embedded `Claim` immediately where it is stated; do not defer it.
- Reductions read `Possibly replacing $X$ with $Y$, we may assume that ...`,
  with the equivalence stated first. Do not write "WLOG" or "without loss of
  generality".
- One mathematical claim per sentence. Each non-obvious assertion is justified
  by a formula, an internal `\ref`, or a `\cite` — never by an unsupported
  adverb.
- `Note that` / `Notice that` / `Observe that` may draw attention to a fact, but the fact must still be justified — it is an immediate consequence of something already stated or cited, is followed by a brief justification, or is the conclusion of a displayed calculation. Drawing attention is never a license to skip the proof.

## 5. Citations and bibliography

- Manual `\begin{thebibliography}{99}` with hand-written `\bibitem[KEY]{KEY}`
  entries (amsalpha-like keys); **no BibTeX**. Sort entries by author surname,
  not by the label string.
- Many-author keys use the `[Abc$^+$YY]` superscript-plus form.
- Cite at the right granularity: for a specific claim from a book or long paper,
  cite the theorem/proposition/chapter number, e.g. `\cite[Theorem~1.5]{Key}`.
- When a result has both an originating reference and a later proof, cite both
  with their roles clear.
- Replace a stale external citation with an internal `Theorem~\ref{thm:...}`
  once the result is proved internally (keeping genuine credit attribution).
- A Background paragraph that introduces an established framework carries a
  roll-call citation cluster (a handful of references) rather than a single
  token cite.
- Never let a style-anchor code (an exemplar's internal label) appear as a
  `\cite{}` in the paper.

## 6. Cross-references

- Manual `\ref{}` with a capitalized, typed type word and a tie:
  `Theorem~\ref{thm:foo}`, `Lemma~\ref{lem:bar}`, `Section~\ref{sec:baz}`.
- Never `\cref`, `\Cref`, `\autoref`, or `\hyperref` for cross-references.
- Equations: `\eqref{eq:foo}` (which already prints the parentheses); never
  write `Equation~\eqref{...}`.
- Label consistently by type: `thm:`, `lem:`, `prop:`, `cor:`, `defn:`, `eq:`,
  `sec:`, `fig:`, `table:`.

## 7. Sentence-level style

- Compact sentences, roughly one mathematical claim each. Prefer short.
- No em-dashes.
- Avoid filler and false-rigor adverbs: *clearly, obviously, trivially,
  straightforward, evidently, of course*. If a step is easy, either show the
  one line or cite it; if it is not, do not claim it is.
- Avoid vague register verbs in implication contexts: *we infer, we demonstrate,
  produces/produce* (as logical implication), *for brevity* (in proof prose),
  *one has*. Prefer *we prove, we show, it follows that, hence, therefore*.
- Vary consequence connectives (`Thus`, `Hence`, `Therefore`, `So`) rather than repeating one; rotating also helps avoid LaTeX bad line breaks. Reserve `In particular` for consequences that are genuinely a punchline or carry independent interest; for routine consequences use `As a consequence` or no connector. Use `Indeed` only to introduce explanatory or contextual elaboration, never as a one-line stand-in for a proof step.
- The abstract opens with `We prove ...` or a close variant (not "In this paper,
  we ..."), carries no `\cite{}`, and keeps notation to at most `$\mathbb{Q}$` /
  `$\mathbb{R}$` / numerics — anything heavier is paraphrased into words.
- Replace handwave phrases ("the machinery", "the previous step", "as before",
  "in the obvious way") with a formula, a citation, or a forward reference.

## 8. Environments and structure

- An Introduction that orients the reader: context, the headline statement(s),
  their relation to prior work, and a short roadmap. Each introduction
  subsection opens with a reader-orienting sentence and, when multi-paragraph,
  closes with a signal sentence.
- A Preliminaries / Notation section collecting standing conventions, set up
  once and referenced thereafter.
- Definitions in `\begin{defn}`; notation in a notation environment; setups that
  several later statements inherit in a `\begin{setup}`-style environment.
- Every construction, lemma, proposition, theorem, definition, or corollary lives in its own labeled environment with a `\label`, never as bare prose or a bold paragraph header. Promote based on a section's primary mathematical content, not its title: if a section's job is to prove one claim, state that claim as a labeled `\begin{lem}`/`\begin{prop}`/`\begin{thm}` at the top, then give the proof. The reason is referenceability — a later section can only cite a result that has an environment and a `\label`; bare prose cannot be `\ref`'d.
- Figures/tables: float with `[!htbp]`, a tight `fig:`/`table:` label, a
  one-sentence caption ending in a period; prefer TikZ for diagrams.

## 9. Anti-patterns (do not do these)

- Compressing or paraphrasing away mathematical content under the guise of style.
- Dropping or downgrading a citation to a weasel phrase; narrative author-year
  attribution in the body.
- A fabricated or unverified `\bibitem` treated as published; right title with
  wrong/guessed authors; invented venue, year, pagination, or arXiv id.
- `\varepsilon`, em-dashes, `\cref`/`\autoref`, BibTeX, `Equation~\eqref{...}`.
- Naked symbols in a headline statement; symbol-prefixed theorem titles.
- Filler adverbs standing in for justification.
- A bibliography sorted by label string instead of by author surname.
- Any internal pipeline identifier, codename, fact id, or hash in visible output.

---

End of style guide.

===== END STYLE_GUIDE.md =====


===== BEGIN main.tex =====
\documentclass[11pt]{amsart}

\usepackage{amsmath,amssymb,amsthm,mathtools}
\usepackage{mathrsfs}
\usepackage{xcolor}
\usepackage[colorlinks=true,linkcolor=blue,citecolor=blue,urlcolor=blue]{hyperref}

\newcommand{\R}{\mathbb{R}}
\newcommand{\C}{\mathbb{C}}
\newcommand{\PP}{\mathbb{P}}
\newcommand{\cO}{\mathcal{O}}
\newcommand{\cI}{\mathcal{I}}
\newcommand{\cK}{\mathcal{K}}
\newcommand{\cQ}{\mathcal{Q}}
\newcommand{\Sym}{\operatorname{Sym}}
\newcommand{\End}{\operatorname{End}}
\newcommand{\Hom}{\operatorname{Hom}}
\newcommand{\Gr}{\operatorname{Gr}}
\newcommand{\Spec}{\operatorname{Spec}}
\newcommand{\Proj}{\operatorname{Proj}}
\newcommand{\im}{\operatorname{im}}
\newcommand{\coker}{\operatorname{coker}}
\newcommand{\rank}{\operatorname{rank}}
\newcommand{\depth}{\operatorname{depth}}
\newcommand{\supp}{\operatorname{Supp}}
\newcommand{\Sat}{\operatorname{Sat}}
\newcommand{\so}{\mathfrak{so}}
\newcommand{\id}{\operatorname{Id}}
\newcommand{\MMonge}{\mathcal{M}_{\mathrm{Monge}}}
\newcommand{\JImm}{J_{\mathrm{imm}}}
\newcommand{\bbK}{\mathbb{K}}

\newcommand{\edit}[1]{\textcolor{blue}{#1}}
\newcommand{\note}[1]{\textcolor{red}{\textsf{#1}}}
\newcommand{\todo}[1]{\textcolor{orange}{\textsf{#1}}}

\theoremstyle{plain}
\newtheorem{thm}{Theorem}[section]
\newtheorem{prop}[thm]{Proposition}
\newtheorem{lem}[thm]{Lemma}
\newtheorem{cor}[thm]{Corollary}

\theoremstyle{definition}
\newtheorem{defn}[thm]{Definition}
\newtheorem{setup}[thm]{Setup}

\theoremstyle{remark}
\newtheorem{rem}[thm]{Remark}

\title{Generic Pointed Local Rigidity of Smooth Euclidean Immersions Below the Critical Dimension}
\author{\textsf{[AUTHOR NAME]}}
\address{[AFFILIATION]}
\email{[EMAIL]}
\subjclass[2020]{53A07, 53B25}
\keywords{isometric immersion, local rigidity, infinitesimal bending, finite jets, Gauss--Codazzi--Ricci equations}
\date{}

\begin{document}

\begin{abstract}
We prove generic exact pointed-germ local rigidity, modulo a single ambient Euclidean motion, for smooth immersions of an \(n\)-manifold into \(\R^N\) whenever
\[
n\leq N<\frac{n(n+1)}2.
\]
The marked condition is determined by a finite jet, and the immersions satisfying it form a \(C^\infty\)-open dense subset of the compact-domain immersion space. The proof combines a transverse-history incidence argument with a finite-type elimination of same-span Gauss--Codazzi--Ricci variations, followed by an exact midpoint polarization and Cayley-transform argument.
\end{abstract}

\maketitle

\section{Introduction}\label{sec:introduction}

The local rigidity problem asks when the metric induced by a Euclidean immersion determines that immersion, near a marked map and a marked source point, up to one ambient Euclidean motion. Gromov formulated the stronger assertion that the metric-inducing map is injective on an open dense subset of the quotient smooth-map space \(C^\infty(V,\mathbb R^q)/\operatorname{Is}(q)\) \cite[p.~132]{Gro85}. Formal characteristic calculations for the Gauss equations and the tensorial description of infinitesimal bendings provide two distinct inputs to the local problem \cite{BBG83,DJ21}. The result below concerns pointed germs and a neighborhood in a smooth mapping space. It does not settle Gromov's stronger quotient smooth-map assertion.

\begin{defn}\label{defn:pointed-rigidity}
Let \(x_0\in M\), and let \(f\) be a smooth immersion near \(x_0\). We say that the pointed germ of \(f\) is \emph{exactly locally rigid} if there are a coordinate ball \(U\ni x_0\) and a \(C^\infty\)-open neighborhood \(\mathcal V\) of \(f|_U\) such that, whenever \(f_1,f_2\in\mathcal V\) induce the same metric on \(U\), there are one constant \(Q\in O(N)\) and one constant \(b\in\R^N\) satisfying
\[
f_1=Qf_2+b\qquad\text{on }U.
\]
The neighborhood is \emph{convex} when it is convex in the vector space of smooth maps on \(U\).
\end{defn}

The word generic will be used in two related senses. Conditions on normalized Monge jets are real Zariski-open. Their coordinate and Euclidean saturations in raw immersion-jet spaces are asserted only to be ordinary Euclidean open and dense.

\begin{thm}[Generic pointed local rigidity]\label{thm:main}
Let \(n\) and \(N\) be integers such that
\[
n\geq2,\qquad n\leq N<p:=\frac{n(n+1)}2.
\]
For every smooth \(n\)-manifold \(M\), there exist an integer \(K\geq2\) and a subset
\[
\mathcal O_{n,N}(M)\subset J^K_{\mathrm{imm}}(M,\R^N).
\]
The subset is natural under source-coordinate changes and ambient Euclidean motions and has the following properties.

\begin{enumerate}
\item The set \(\mathcal O_{n,N}(M)\) is open, and its intersection with every fiber
\[
J^K_{x,\mathrm{imm}}(M,\R^N)
\]
is dense in the ordinary Euclidean topology. In positive codimension it is obtained from normalized Monge loci that are real Zariski-open. No Zariski-openness assertion is made for the raw saturated locus.

\item Let \(W\subset M\) be a connected coordinate ball, and let \(f\colon W\to\R^N\) be a smooth immersion such that
\[
j_x^Kf\in\mathcal O_{n,N}(M)\qquad\text{for every }x\in W.
\]
Every infinitesimal bending \(v\) of \(f\) is the restriction of one ambient Euclidean Killing field. Thus there are a single constant vector \(b\in\R^N\) and a single constant skew-adjoint map \(A\in\End(\R^N)\) such that
\[
v=b+Af\qquad\text{on }W.
\]

\item Fix \(x_0\in M\) and a coordinate ball \(B_0\ni x_0\) whose compact closure lies in one coordinate chart. Let
\[
\mathcal E=C^\infty(\overline{B_0},\R^N)
\]
denote the Fréchet space of maps smooth on a neighborhood of \(\overline{B_0}\), and let \(\mathcal I\subset\mathcal E\) be the open set of immersions on \(\overline{B_0}\). Then
\[
\mathcal G
 =
 \left\{
 f\in\mathcal I:
 j^K_{x_0}f\in\mathcal O_{n,N}(M)
 \right\}
\]
is \(C^\infty\)-open and dense in \(\mathcal I\). Every \(f\in\mathcal G\) has an exactly locally rigid pointed germ at \(x_0\). More precisely, after shrinking to a connected coordinate ball \(U\ni x_0\), there is a convex \(C^\infty\)-open neighborhood \(\mathcal V\) of \(f|_U\) such that equal-metric maps \(f_1,f_2\in\mathcal V\) satisfy
\[
f_1=Qf_2+b
\]
on \(U\) for one constant \(Q\in O(N)\) and one constant \(b\in\R^N\).
\end{enumerate}

When \(N=n\), one may take \(K=2\) and
\[
\mathcal O_{n,n}(M)=J^2_{\mathrm{imm}}(M,\R^n).
\]
Thus every marked codimension-zero immersion belongs to \(\mathcal G\). In particular, when \(n=2\), the only integer \(N\) in the displayed dimensional range is \(N=2\).

These conclusions concern pointed-germ and function-space local rigidity. They do not assert Gromov's stronger claim that the metric-inducing map is injective on an open dense subset of the quotient smooth-map space \(C^\infty(V,\mathbb R^q)/\operatorname{Is}(q)\) \cite[p.~132]{Gro85}.
\end{thm}

For a fixed compact coordinate domain, Theorem~\ref{thm:main} gives the following geometric consequence. For each immersion \(f\) satisfying the marked finite-jet condition, there exist a smaller connected coordinate ball \(U_f\) and a neighborhood of \(f|_{U_f}\) in which the induced metric determines the immersion up to one Euclidean motion. Both \(U_f\) and the neighborhood may depend on \(f\), while the Euclidean motion is one constant motion on \(U_f\).

The proof has two finite-jet pivots. The first considers the complete projectivized history of a compatible linearized Gauss system. Its triangular affine fibers are too small to absorb the independent fresh prolonged second fundamental form in a direction transverse to the normal endomorphism orbit. The second studies the remaining same-span branch. A weighted finite-type symbol determines the highest state variables from the lower history, while the next differentiated Gauss equation contains an independent fresh coefficient. Stabilization of the finite-dimensional state then forces its base value to vanish. Sections~\ref{sec:infinitesimal}--\ref{sec:same-span} develop these mechanisms, Section~\ref{sec:exact} supplies the exact smooth bridge, and Section~\ref{sec:assembly} assembles the raw invariant locus.

\subsection*{Acknowledgements}

The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system. At the present draft stage, no claim of independent verification is made. Because automated systems have limitations, related references may have been missed; comments from experts are welcome.

\section{Infinitesimal bendings and the two finite-jet mechanisms}\label{sec:infinitesimal}

This section records the tensor system governing infinitesimal bendings and isolates the gauge-invariant variables used by both finite-jet arguments.

Let \(f\colon (M,g)\to\R^{n+r}\) be an isometric immersion. Write \(E=N_fM\) for its normal bundle, \(D\) for the normal connection, \(h\) for the second fundamental form, and \(A_\eta\) for the shape operator determined by
\[
g(A_\eta X,Y)=\langle h(X,Y),\eta\rangle.
\]
An infinitesimal bending is a vector field \(v\) along \(f\) satisfying
\[
\langle df(X),\widetilde\nabla_Yv\rangle
+
\langle\widetilde\nabla_Xv,df(Y)\rangle=0.
\]

\begin{thm}[Associated-pair equations]\label{thm:dj}
Let \(f\colon V^n\to\R^m\) be an isometric immersion of a simply connected Riemannian manifold. For a symmetric normal-valued tensor \(\beta\), define \(B_\eta\) by
\[
\langle B_\eta X,Y\rangle=\langle\beta(X,Y),\eta\rangle.
\]
Call \(\varepsilon\colon TV\times N_fV\to N_fV\) normal-skew if
\[
\langle \varepsilon(X,\eta),\xi\rangle+\langle \varepsilon(X,\xi),\eta\rangle=0.
\]
Every infinitesimal bending has an associated pair \((\beta,\varepsilon)\) satisfying
\begin{align}
A_{\beta(Y,Z)}X+B_{h(Y,Z)}X
 &=
A_{\beta(X,Z)}Y+B_{h(X,Z)}Y,                                      \label{eq:dj-gauss}\\
(D_X\beta)(Y,Z)-(D_Y\beta)(X,Z)
 &=
\varepsilon(Y,h(X,Z))-\varepsilon(X,h(Y,Z)),                       \label{eq:dj-codazzi}\\
(D_X\varepsilon)(Y,\eta)-(D_Y\varepsilon)(X,\eta)
 &=
\beta(X,A_\eta Y)-\beta(A_\eta X,Y) \notag\\
&\quad
+h(X,B_\eta Y)-h(B_\eta X,Y).                                    \label{eq:dj-ricci}
\end{align}
Conversely, every pair \((\beta,\varepsilon)\neq(0,0)\), with \(\beta\) symmetric and \(\varepsilon\) normal-skew, satisfying
\eqref{eq:dj-gauss}--\eqref{eq:dj-ricci} is the associated pair of an infinitesimal bending. These equations do not themselves give an ambient-dimensional generic vanishing criterion.
\end{thm}

\begin{proof}
Equation~\eqref{eq:dj-gauss}, equation~\eqref{eq:dj-codazzi}, and equation~\eqref{eq:dj-ricci} are respectively equations (9), (10), and (11) of \cite[Proposition~2]{DJ21}; normal skewness is equation (5) there. The converse is \cite[Theorem~6]{DJ21}. The cited results impose no numerical relation between \(m\) and \(n\), so generic vanishing requires an additional argument.
\end{proof}

We next pass to the same-span branch. Let \(E\to M\) be a Euclidean vector bundle with metric connection \(D\), and let \(h\in\Gamma(S^2T^*M\otimes E)\) satisfy the Euclidean Gauss--Codazzi--Ricci equations. Use the convention
\[
\langle R^D(X,Y)\eta,\xi\rangle
 =
g([A_\eta,A_\xi]X,Y).
\]

\begin{prop}[Gauge-invariant same-span system]\label{prop:same-span}
Assume that \(h_x\colon S^2T_xM\to E_x\) is surjective for every \(x\). Let
\[
\beta=a\circ h,\qquad a\in\Gamma(\End E),
\]
and let \(b\in\Omega^1(M,\so(E))\) be a metric-connection variation. For an associated pair \((\beta,\varepsilon)\), this convention means
\[
b_X\eta=\varepsilon(X,\eta).
\]
Put
\[
s:=a+a^*,\qquad c:=Da+b.
\]
Then \((\beta,b)\) satisfies the linearized Gauss--Codazzi--Ricci equations with \(g\) fixed if and only if \(s=s^*\) and
\begin{align}
\langle s h(X,Z),h(Y,T)\rangle
 -
\langle s h(X,T),h(Y,Z)\rangle
 &=0,                                                    \tag{G}\label{eq:ss-G}\\
c_Xh(Y,Z)&=c_Yh(X,Z),                                    \tag{C}\label{eq:ss-C}\\
D_Xs&=c_X+c_X^*,                                         \tag{M}\label{eq:ss-M}\\
(d^Dc)(X,Y)&=R^D(X,Y)\circ s.                            \tag{R}\label{eq:ss-R}
\end{align}
Here
\[
(d^Dc)(X,Y)=D_X(c_Y)-D_Y(c_X)-c_{[X,Y]}.
\]
Infinitesimal orthogonal normal gauge acts by
\[
(a,b)\longmapsto(a+u,b-Du),\qquad u\in\Gamma(\so(E)).
\]
The pair \((s,c)\) is invariant under this action, and gauge classes of same-span variations are in bijection with solutions of
\eqref{eq:ss-G}--\eqref{eq:ss-R}. The inverse has canonical representative
\[
a=\frac{s}{2},\qquad b=\frac{c-c^*}{2}.
\]
Consequently, \(s=c=0\) is equivalent to the variation being pure infinitesimal orthogonal normal gauge.
\end{prop}

\begin{proof}
For \(\eta\in E\),
\[
g(B_\eta X,Y)
 =
\langle ah(X,Y),\eta\rangle
 =
g(A_{a^*\eta}X,Y),
\]
so \(B_\eta=A_{a^*\eta}\). Pairing \eqref{eq:dj-gauss} with \(T\) gives
\[
\langle sh(X,T),h(Y,Z)\rangle
 =
\langle sh(Y,T),h(X,Z)\rangle,
\]
which is \eqref{eq:ss-G} after using \(s=s^*\).

The product rule and the base Codazzi equation give
\[
(D_X\beta)(Y,Z)-(D_Y\beta)(X,Z)
 =
(D_Xa)h(Y,Z)-(D_Ya)h(X,Z).
\]
Moving the \(b\)-terms in \eqref{eq:dj-codazzi} to the same side yields
\[
(D_Xa+b_X)h(Y,Z)=(D_Ya+b_Y)h(X,Z),
\]
which is \eqref{eq:ss-C}. Since \(D\) preserves adjoints and \(b_X^*=-b_X\),
\[
c_X+c_X^*
 =
D_Xa+b_X+D_X(a^*)-b_X
 =
D_Xs.
\]
This proves \eqref{eq:ss-M}.

For the Ricci equation, the shape-operator variation is
\[
\delta A_\eta=A_{a^*\eta}.
\]
Thus
\[
\delta R^D=aR^D+R^Da^*.
\]
A metric-connection variation \(D+tb\) has curvature variation \(d^Db\), while the induced connection on \(\End E\) satisfies
\[
d^D(Da)(X,Y)=[R^D(X,Y),a].
\]
Using \(b=c-Da\), the linearized Ricci equation becomes
\[
d^Dc-[R^D,a]=aR^D+R^Da^*,
\]
and hence
\[
d^Dc=R^D(a+a^*)=R^Ds.
\]
This is \eqref{eq:ss-R}.

Conversely, suppose that \(s=s^*\) and \((s,c)\) satisfies the four equations. Set
\[
a=\frac{s}{2},\qquad b=c-\frac{Ds}{2}.
\]
Equation~\eqref{eq:ss-M} gives
\[
b=\frac{c-c^*}{2},
\]
so \(b\) is skew-adjoint. Reversing the preceding calculations gives all three linearized equations.

If \(u^*=-u\), then
\[
(a+u)+(a+u)^*=s,\qquad D(a+u)+b-Du=c.
\]
Conversely, two representatives with the same \(s\) and \(c\) differ by
\[
u=a'-a\in\so(E),\qquad b'=b-Du.
\]
This proves the bijection and the final gauge assertion.
\end{proof}

\begin{prop}[Skew permutation and ambient triviality]\label{prop:skew-triviality}
The following statements hold.

\begin{enumerate}
\item Let \(\bbK=\R\) or \(\C\), let \(V\) be a finite-dimensional \(\bbK\)-vector space, and let \(W\) carry a nondegenerate symmetric \(\bbK\)-bilinear form \(b\). In the complex case the form is complex-bilinear. Let
\[
h\colon S^2V\longrightarrow W
\]
be surjective. If \(a\colon V\to\so(W,b)\) is linear and
\[
a_Xh(Y,Z)=a_Yh(X,Z)
\]
for every \(X,Y,Z\in V\), then \(a=0\).

\item Let \(f\colon(M,g)\to\R^N\) be an isometric immersion of a simply connected manifold. Assume that its second fundamental form is fiberwise surjective. Let \(v\) be an infinitesimal bending with associated pair \((\beta,\varepsilon)\) satisfying
\[
\beta=a\circ h.
\]
Define the metric-connection variation by
\[
b_X\eta=\varepsilon(X,\eta),
\]
and put \(s=a+a^*\) and \(c=Da+b\). Then \(v\) is the restriction of an ambient Euclidean Killing field if and only if \(s=0\). Moreover, \(s=0\) implies \(c=0\).
\end{enumerate}
\end{prop}

\begin{proof}
For the first assertion, define
\[
T(X,Y,Z)=a_Xh(Y,Z).
\]
The symmetry of \(h\) makes \(T\) invariant under \((23)\), while the hypothesis makes it invariant under \((12)\). Hence \(T\) is symmetric in its three arguments. Define
\[
F(X,Y,Z,U,V)=b(T(X,Y,Z),h(U,V)).
\]
This five-tensor is invariant under \((12)\), \((23)\), and \((45)\). Let
\[
\rho=(24)(35).
\]
Skew-adjointness gives
\begin{align*}
F(X,Y,Z,U,V)
&=b(a_Xh(Y,Z),h(U,V))\\
&=-b(h(Y,Z),a_Xh(U,V))\\
&=-F(X,U,V,Y,Z).
\end{align*}
Thus \(\rho\) acts by \(-1\). Since
\[
\rho(12)\rho=(14),
\]
the transposition \((14)\) fixes \(F\). The transpositions
\[
(12),\ (23),\ (14),\ (45)
\]
are the edges of a connected graph on five slots and generate the full symmetric group. Therefore \(\rho\) also fixes \(F\), so \(F=-F\). The characteristic is not two, hence \(F=0\). Surjectivity of \(h\) and nondegeneracy of \(b\) imply \(T=0\), and surjectivity once more gives \(a_X=0\) for every \(X\).

For the second assertion, Proposition~\ref{prop:same-span} shows that \((s,c)\) satisfies \eqref{eq:ss-G}--\eqref{eq:ss-R}. Suppose first that \(s=0\). Equation~\eqref{eq:ss-M} makes each \(c_X\) skew-adjoint. Equation~\eqref{eq:ss-C} and the first assertion, applied fiberwise, give \(c=0\). It follows that \(a^*=-a\) and
\[
b=-Da.
\]
The characterization of trivial bendings in \cite[Proposition~5]{DJ21} now applies: an infinitesimal bending is ambient-Killing precisely when its associated pair is
\[
(u\circ h,-Du)
\]
for a skew-adjoint normal endomorphism \(u\). Here \(u=a\).

The mechanism in that characterization reconstructs the ambient skew map from the bending derivative, the tangent-valued normal map, and \(u\). The associated-pair identities make this ambient endomorphism parallel for the flat connection, hence constant, and the remaining difference \(v-Af\) is a constant vector.

Conversely, an ambient Killing bending has associated pair
\[
(u\circ h,-Du)
\]
with \(u^*=-u\). Since \(ah=uh\) and \(h\) is surjective, \(a=u\). Therefore
\[
s=0,\qquad c=Da+b=Du-Du=0.
\]
\end{proof}

\section{BBG modules and triangular prolonged Gauss jets}\label{sec:bbg}

This section identifies the formal Gauss module, controls its generic Hilbert growth, and proves the triangularity and Hartogs factorization used in the transverse-history argument.

Throughout this section, algebraic BBG data consist of complex vector spaces \(T\) and \(W\), of dimensions \(n\) and \(r\), together with a nondegenerate symmetric complex-bilinear form on \(W\). For a real immersion at \(x\), we use
\[
T=T_xM\otimes_{\R}\C,\qquad
W=N_{f,x}M\otimes_{\R}\C,
\]
and extend all tensors and pairings complex-bilinearly. Let \(K(T)\) denote the space of algebraic curvature tensors on \(T\).

For \(h,b\in S^2T^*\), define
\[
\Gamma_h(b)(X,Y,Z,U)
 =
h(X,Z)b(Y,U)+b(X,Z)h(Y,U)
-h(X,U)b(Y,Z)-b(X,U)h(Y,Z).
\]
Let
\[
\tau_h\colon K(T)^*\longrightarrow S^2T
\]
be dual to the map \(b\mapsto\Gamma_h(b)\). The normal metric defines the musical isomorphism
\[
\flat\colon W\longrightarrow W^*,\qquad
w\longmapsto\langle w,\cdot\rangle.
\]
Choose an orthonormal basis
\((e_\mu)\) for the complex-bilinear form on \(W\), and write
\[
H=\sum_\mu e_\mu\otimes h_\mu\in W\otimes S^2T^*.
\]
For \(W\)-valued symmetric two-tensors \(P,Q\), set
\begin{align*}
\gamma(P,Q)(X,Y,Z,U)
=\frac12\big(&
\langle P(X,Z),Q(Y,U)\rangle
+\langle Q(X,Z),P(Y,U)\rangle\\
&-\langle P(X,U),Q(Y,Z)\rangle
-\langle Q(X,U),P(Y,Z)\rangle
\big).
\end{align*}
Let \(\gamma_H^{(q)}\) denote the symmetrized order-\(q\) prolongation of
\(\gamma(H,\cdot)\). Define
\[
\Phi_H^{(0)}(\lambda)
 =
\sum_\mu e_\mu^\flat\otimes\tau_{h_\mu}(\lambda).
\]
Homogeneous multiplication gives
\[
\Phi_H^{(q)}
 \colon
K(T)^*\otimes\Sym^qT
\longrightarrow
W^*\otimes\Sym^{q+2}T,
\qquad
\Phi_H^{(q)}(\lambda\otimes P)=\Phi_H^{(0)}(\lambda)P,
\]
and hence the graded map
\[
\Phi_H\colon
K(T)^*\otimes\Sym T
\longrightarrow
W^*\otimes\Sym T(2).
\]
On
\[
X=\Proj(\Sym T)=\PP(T^*)
\]
its sheafification is
\[
\phi_H\colon
K(T)^*\otimes\cO_X
\longrightarrow
W^*\otimes\cO_X(2).
\]

If \(B=\sum_\mu e_\mu\otimes b_\mu\), then
\[
\sum_\mu\Gamma_{h_\mu}(b_\mu)=2\gamma(H,B).
\]
Consequently, \(\Phi_H^{(q)}\) is the transpose of
\(2\gamma_H^{(q)}\).

For \([\xi]\in X\), the transpose of the fiber map
\(\phi_H|_{[\xi]}\) sends \(w\in W\) to
\[
\Gamma_{h_w}(\xi^2),
\qquad
h_w(X,Y)=\langle H(X,Y),w\rangle.
\]
A direct evaluation gives
\[
\Gamma_h(\xi^2)=0
\quad\Longleftrightarrow\quad
h|_{S^2(\ker\xi)}=0.
\]
Thus the fiber transpose has a nonzero kernel exactly when the image of
\[
H|_{S^2(\ker\xi)}\colon S^2(\ker\xi)\longrightarrow W
\]
is proper. Therefore
\[
\supp(\coker\phi_H)
 =
\left\{
[\xi]\in\PP(T^*):
H|_{S^2(\ker\xi)}
\text{ is not surjective}
\right\}.
\]

\begin{thm}[Generic BBG characteristic and Hilbert growth]\label{thm:bbg-growth}
Let \(f\colon(M,g)\to\R^{n+r}\) be a local isometric embedding, and let \(x\in M\). Set
\[
T=T_xM\otimes_{\R}\C,\qquad
W=N_{f,x}M\otimes_{\mathbb R}\mathbb C,
\]
and let
\[
H\colon S^2T\to W
\]
be the complex-bilinear extension of its second fundamental form. Put
\[
t=\frac{(n-1)(n-2)}2,\qquad r\leq\frac{n(n-1)}2.
\]
Define
\[
\Xi_H
 =
 \left\{
 [\xi]\in\PP(T^*):
 H|_{S^2(\ker\xi)}
 \text{ is not surjective}
 \right\}.
\]
There is a proper complex algebraic subset
\[
\Sigma_\C\subset W\otimes S^2T^*
\]
such that, if \(H\notin\Sigma_\C\), then
\[
\dim_\C\Xi_H
 =
\max\{-1,r-1-t\},
\]
where dimension \(-1\) means that the variety is empty. Thus \(\Xi_H\) is empty for \(r\leq t\), while for \(r=t+s\), \(1\leq s\leq n-1\), it has dimension \(s-1\). For the isometric-embedding exterior differential system, these statements give finite type when \(r\leq t\), and formal functional dimension at most \(s\) when \(r=t+s\). They are formal upper bounds and do not assert exact uniqueness of smooth germs.

More generally, suppose
\[
1\leq r<\frac{n(n-1)}2.
\]
There are a nonempty Zariski-open dense set \(\mathcal U\subset W\otimes S^2T^*\), an integer \(q_1\), and a constant \(A\), all depending only on \(n\) and \(r\), such that the dimensions
\[
\dim_\C\coker\Phi_H^{(q)}
\]
have one common Hilbert polynomial for \(H\in\mathcal U\) and \(q\geq q_1\). If the common projective support has dimension \(d\geq0\), then
\[
\dim_\C\coker\Phi_H^{(q)}
 \leq A(q+1)^d
\]
for all \(H\in\mathcal U\) and \(q\geq0\), and, for every integer \(L\geq0\),
\[
\sum_{j=0}^{L}\dim_\C\coker\Phi_H^{(j)}
 =
O((L+1)^{d+1})
\]
uniformly in \(H\). If the support is empty, the cokernels vanish uniformly in all sufficiently high degrees.

In particular, if
\[
r=\frac{n(n-1)}2-C\geq1,\qquad C\geq1,
\]
then for \(1\leq C\leq n-2\) one may take \(d=n-C-2\), giving per-degree growth
\[
O(q^{\,n-C-2})
\]
and cumulative growth
\[
O(q^{\,n-C-1}).
\]
For \(C\geq n-1\), the high-degree cokernels vanish uniformly.
\end{thm}

\begin{proof}
The characteristic identification, the exceptional subset, and the dimension formula are \cite[Corollary~(3.13), Definition~(3.24), and Theorem~A]{BBG83}. For fixed \([\xi]\), the rank-deficient locus for
\[
S^2(\ker\xi)\longrightarrow W
\]
has codimension
\[
\frac{n(n-1)}2-r+1.
\]
Varying \([\xi]\) in \(\mathbb P(T^*)\), of dimension \(n-1\), gives expected fiber dimension
\[
(n-1)-\left(\frac{n(n-1)}2-r+1\right)
 =
r-1-\frac{(n-1)(n-2)}2.
\]
The formal consequences are precisely the finite-type and functional-dimension conclusions in \cite[Main Theorem~(i)--(ii)]{BBG83}. The argument there is symbolic and does not give exact congruence.

For the uniform Hilbert assertion, set
\[
S_0=W\otimes S^2T^*,\qquad A_0=\C[S_0],\qquad
\mathscr R=A_0\otimes\operatorname{Sym}(T).
\]
The universal quadratic form defines a homogeneous \(\mathscr R\)-linear map
\[
F\colon K(T)^*\otimes\mathscr R\longrightarrow W^*\otimes\mathscr R(2),
\qquad
Q=\coker F.
\]
Apply generic freeness \cite[Corollary~2.6]{CS24} once to the finitely generated graded \(\mathscr R\)-module \(Q\). After replacing \(A_0\) by a nonzero degree-zero localization \(A\), the module
\[
Q_A=Q\otimes_{A_0}A
\]
is flat, and in fact free, over \(A\). Its grading is an \(A\)-module direct sum. Hence every piece \((Q_A)_q\) is a direct summand of an \(A\)-free module. It is also a finite \(A\)-module, because it is the cokernel of the finite degree-\(q\) presentation induced by \(F\). Thus \((Q_A)_q\) is finite locally free. Since \(\Spec A\) is irreducible, its rank
\[
h(q)=\rank_A(Q_A)_q
\]
is constant.

For every \(H\in\Spec A\), right exactness of tensor product gives
\[
(Q_A)_q\otimes_A k(H)
 =
\coker\Phi_H^{(q)}.
\]
Consequently,
\[
\dim_{k(H)}\coker\Phi_H^{(q)}=h(q)
\]
for every \(q\), not merely for large \(q\). Hilbert--Serre applied to one fiber writes its Hilbert series with denominator \((1-t)^n\); therefore there are a polynomial \(P_Q(q)\) and an integer \(q_1\) such that
\[
h(q)=P_Q(q)\qquad(q\geq q_1).
\]
The same polynomial and the same threshold work for every fiber because the entire function \(h(q)\) is common.

Intersect the localized parameter space with the BBG-general locus and its complex conjugate, and shrink to a nonempty conjugation-stable principal open \(\mathcal U\). Real points are Zariski dense in the complex affine parameter space, so \(\mathcal U\) contains a real point \(H_0\). The Monge immersion
\[
x\longmapsto\left(x,\frac12H_0(x,x)\right)
\]
has second fundamental form \(H_0\) at the origin. The BBG dimension calculation from the first part of the proof therefore applies to this realizable point and gives
\[
\dim\supp(\coker\phi_{H_0})
 =
\max\{-1,r-1-t\}.
\]
Hilbert--Serre identifies the degree of the eventual nonzero polynomial with the dimension of the projective support. Since \(P_Q\) is common, this dimension propagates from \(H_0\) to every \(H\in\mathcal U\).

If the common support dimension is \(d\geq0\), one fixed polynomial of degree \(d\) is bounded by \(A(q+1)^d\) in all degrees \(q\geq q_1\). The finitely many common values \(h(q)\) for \(q<q_1\) enlarge \(A\) once and give
\[
\dim_\C\coker\Phi_H^{(q)}
 \leq A(q+1)^d
\]
uniformly for every \(q\geq0\). Summation gives the cumulative estimate. If the projective support is empty, the common Hilbert polynomial is zero, so
\[
\coker\Phi_H^{(q)}=0
\]
for every \(H\in\mathcal U\) and every \(q\geq q_1\). Substituting
\[
\max\{-1,n-C-2\}
\]
for the BBG support dimension gives the final claims.
\end{proof}

\begin{prop}[Triangular prolonged Gauss equations]\label{prop:triangular-gauss}
Let \(f\colon M^n\to\R^{n+r}\) be a smooth immersion and \(x\in M\). Write
\(\mathrm{Rm}\) for the Riemann curvature tensor of the induced metric, put
\[
T=T_xM,\qquad W=N_{f,x}M,\qquad H=h_x,
\]
and define
\[
J_j
 =
\Sym((D,\nabla)^jh)_x
 \in W\otimes S^{j+2}T^*,
\qquad j\geq0,
\]
with \(J_0=H\). With \(\gamma\) and \(\gamma_H^{(j)}\) as defined above, for every \(j\geq1\), there is a universal natural polynomial \(\Psi_j\) such that
\[
K_j:=\Sym(\nabla^j\mathrm{Rm})_x
 =
2\gamma_H^{(j)}(J_j)
+
\Psi_j(H,J_1,\ldots,J_{j-1}),
\]
and one may take \(\Psi_1=0\).

Let \(v\) be an infinitesimal bending and set \(f_t=f+tv\). Choose smooth orthogonal identifications
\[
\iota_t\colon N_{f_t,x}M\longrightarrow W,\qquad \iota_0=\id,
\]
and let
\[
D_j=\left.\frac{d}{dt}\right|_{0}J_j(t)
\]
after transport. Then
\[
0=2\gamma_H^{(0)}(D_0)
\]
and, for \(j\geq1\),
\[
0=
2\gamma_H^{(j)}(D_j)
+
2\gamma_{D_0}^{(j)}(J_j)
+
d\Psi_j|_{(H,J_1,\ldots,J_{j-1})}
  (D_0,\ldots,D_{j-1}).
\]
For fixed lower history, the possible \(D_j\) form either the empty set or an affine translate of \(\ker\gamma_H^{(j)}\). The normal-connection variation is already contained in \(D_j\).

If the identification changes by \(Q_t\in O(W)\) with
\[
Q_0=\id,\qquad A=\dot Q_0\in\so(W),
\]
then
\[
D_j\longmapsto D_j+AJ_j.
\]

In normalized Monge coordinates
\[
f_F(y)=(y,F(y)),\qquad F(0)=dF(0)=0,
\]
for \(k\geq2\), let \({\MMonge}_{n,r}^k\) denote the vector space of
\(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying
\(F(0)=dF(0)=0\). There are universal polynomials \(\Theta_j\) satisfying
\[
J_j
 =
D^{j+2}F(0)
+
\Theta_j(D^2F(0),\ldots,D^{j+1}F(0)).
\]
Thus the highest Taylor coefficient freely realizes \(J_j\) while all lower immersion jets remain fixed.
\end{prop}

\begin{proof}
Put
\[
A_j=((D,\nabla)^jh)_x.
\]
Thus \(A_j\) is the unsymmetrized tensor with \(j\) derivative slots and two slots inherited from \(h\), while \(J_j\) is its total symmetrization over all \(j+2\) slots. We first prove that every ordering of the slots of \(A_j\) equals \(J_j\) plus a universal polynomial in
\[
H,J_1,\ldots,J_{j-1}.
\]

Adjacent transpositions generate all permutations. Interchanging the two \(h\)-slots leaves \(A_j\) unchanged because \(h\) is symmetric. At order one, the Euclidean Codazzi equation
\[
(D_Xh)(Y,Z)=(D_Yh)(X,Z)
\]
also permits a derivative slot to be interchanged with an \(h\)-slot, so \(A_1=J_1\). At higher order, a differentiated Codazzi identity performs the same interchange after the remaining differentiating operators have been moved into position. Every such move, as well as a direct interchange of two derivative slots, introduces curvature commutators.

For a \(W\)-valued covariant tensor \(B\), the curvature commutator has the form
\[
\begin{split}
\bigl((D,\nabla)_X(D,\nabla)_Y
 -(D,\nabla)_Y(D,\nabla)_X
 -(D,\nabla)_{[X,Y]}\bigr)B(Z_1,\ldots,Z_\ell)
={}&R^D(X,Y)B(Z_1,\ldots,Z_\ell)\\
&-\sum_{\nu=1}^{\ell}
 B(Z_1,\ldots,\mathrm{Rm}(X,Y)Z_\nu,\ldots,Z_\ell).
\end{split}
\]
When outside derivatives remain, the Leibniz rule distributes them between the curvature factor and a derivative of \(h\) of strictly smaller order.

Both curvature factors are lower extrinsic data. The Gauss equation gives
\[
\mathrm{Rm}=\gamma(h,h),
\]
and the Ricci equation gives
\[
\langle R^D(X,Y)\eta,\xi\rangle
 =
g([A_\eta,A_\xi]X,Y).
\]
Thus \(\mathrm{Rm}\) and \(R^D\) are quadratic in \(h\). Their covariant derivatives of order \(\ell\) are universal contractions of derivatives of \(h\) of orders at most \(\ell\). Inductively symmetrizing those derivatives expresses them in
\[
H,J_1,\ldots,J_\ell.
\]
Every curvature derivative arising while the slots of \(A_j\) are reordered has \(\ell<j\). Hence each commutator contribution is a universal polynomial in
\[
H,J_1,\ldots,J_{j-1},
\]
and none contains the fresh tensor \(J_j\). This proves the slot-ordering claim by induction.

Differentiate
\[
\mathrm{Rm}=\gamma(h,h)
\]
\(j\) times and symmetrize all derivative indices. The covariant Leibniz formula has two terms in which all \(j\) derivatives fall on one \(h\)-factor. They agree after polarization, and the slot-ordering claim identifies their fresh parts as
\[
2\gamma_H^{(j)}(J_j).
\]
Every other Leibniz term splits the derivatives between the two factors, so each factor is differentiated fewer than \(j\) times. The slot-ordering claim converts these terms, together with all commutator corrections, into a universal polynomial
\[
\Psi_j(H,J_1,\ldots,J_{j-1}).
\]
This gives
\[
K_j
 =
2\gamma_H^{(j)}(J_j)
+
\Psi_j(H,J_1,\ldots,J_{j-1}).
\]
When \(j=1\), there is no split Leibniz term and Codazzi gives \(A_1=J_1\), so \(\Psi_1=0\).

Now let \(f_t=f+tv\). The infinitesimal-bending equation is precisely
\[
\dot g=0
\]
for the induced metrics. The variation formula
\[
2g(\dot\nabla_XY,Z)
 =
(\nabla_X\dot g)(Y,Z)
+
(\nabla_Y\dot g)(X,Z)
-
(\nabla_Z\dot g)(X,Y)
\]
therefore gives \(\dot\nabla=0\). The definition of curvature then gives
\[
\dot{\mathrm{Rm}}=0,
\]
and differentiating covariantly, using \(\dot\nabla=0\), gives
\[
\frac{d}{dt}\bigg|_0\nabla^j\mathrm{Rm}=0
\]
for every \(j\). Form \(J_j(t)\) using the second fundamental form and normal connection of \(f_t\), and only then transport its normal value at \(x\) by \(\iota_t\). Orthogonality of \(\iota_t\) preserves the normal pairing. Differentiating the base Gauss equation gives
\[
0=2\gamma_H^{(0)}(D_0),
\]
while differentiation of the order-\(j\) identity gives
\[
0=
2\gamma_H^{(j)}(D_j)
+
2\gamma_{D_0}^{(j)}(J_j)
+
d\Psi_j|_{(H,J_1,\ldots,J_{j-1})}
  (D_0,\ldots,D_{j-1}).
\]
The only term involving \(D_j\) is \(2\gamma_H^{(j)}(D_j)\). Hence, after the lower history is fixed, the solution set for \(D_j\) is either empty or an affine translate of \(\ker\gamma_H^{(j)}\).

Because \(J_j(t)\) is formed before transport, variation of the normal connection, variation of the tangent and normal projections, and all associated correction terms are already contained in \(D_j\). There is no additional connection-history variable. If the identification is replaced by
\[
\widehat\iota_t=Q_t\iota_t,\qquad
Q_0=\id,\qquad \dot Q_0=A\in\so(W),
\]
then \(J_j(t)\) is replaced by \(Q_tJ_j(t)\), and the product rule gives
\[
D_j\longmapsto D_j+AJ_j.
\]
The equations remain valid because every triangular identity is orthogonally equivariant.

Finally, for a Monge immersion the tangent and normal spaces at the origin are the coordinate factors and
\[
h_0=D^2F(0).
\]
In \((D,\nabla)^jh|_0\), the only term containing a derivative of \(F\) of order \(j+2\) is
\[
D^{j+2}F(0),
\]
with identity coefficient on the normal factor. Derivatives of the tangent and normal projections and of the induced connections involve derivatives of \(F\) of order at most \(j+1\). Total symmetrization leaves \(D^{j+2}F(0)\) unchanged because it is already symmetric. Thus
\[
J_j
 =
D^{j+2}F(0)
+
\Theta_j(D^2F(0),\ldots,D^{j+1}F(0)).
\]
Adding an arbitrary \(W\)-valued homogeneous polynomial of degree \(j+2\) to \(F\) changes \(J_j\) arbitrarily while fixing all lower immersion jets. This proves both triangularity and free realization.
\end{proof}

\begin{prop}[Codimension-two Hartogs factorization]\label{prop:hartogs}
Let \(X\) be a normal integral Noetherian scheme, let \(\mathcal F,\mathcal E\) be finite-rank locally free \(\cO_X\)-modules, and let
\[
\phi\colon\mathcal F\to\mathcal E,\qquad \mathcal I=\im\phi.
\]
Assume that \(\supp(\mathcal E/\mathcal I)\) has codimension at least two. Every morphism
\[
\psi\colon\mathcal F\to\mathcal E
\]
satisfying \(\ker\phi\subseteq\ker\psi\) factors uniquely as
\[
\psi=A\circ\phi
\]
for \(A\in\End_{\cO_X}(\mathcal E)\). Equivalently,
\[
\Hom(\mathcal E,\mathcal E)
 \longrightarrow
\Hom(\mathcal I,\mathcal E)
\]
is an isomorphism, both as a sheaf map and on global sections.

Take now
\[
X=\Proj(\Sym T),\quad
\mathcal F=K(T)^*\otimes\cO_X,\quad
\mathcal E=W^*\otimes\cO_X(2).
\]
For \(H,B\in W\otimes S^2T^*\), let \(\phi_H,\phi_B\) be the degree-zero BBG sheaf maps. If
\[
\operatorname{codim}\supp(\coker\phi_H)\geq2,
\qquad
\ker\phi_H\subseteq\ker\phi_B,
\]
then there is a unique constant \(A\in\End(W^*)\) such that
\[
\phi_B=A\phi_H,\qquad B=A^\sharp H,
\]
where
\[
A^\sharp:=\flat^{-1}A\flat\in\End(W).
\]
This applies to every BBG-general \(H\) when
\[
\dim W<\frac{n(n-1)}2,
\]
without any genericity hypothesis on \(B\).
\end{prop}

\begin{proof}
Since \(\psi\) kills \(\ker\phi\), it descends uniquely to
\[
\theta\colon\mathcal I\to\mathcal E.
\]
We prove that \(\theta\) extends uniquely across the rank-defect locus.

Choose locally a finite locally free presentation
\[
\mathcal F_1\longrightarrow\mathcal F_0\longrightarrow\mathcal I\longrightarrow0.
\]
Dualizing identifies \(\mathcal I^\vee\) with the kernel of a morphism between finite locally free sheaves. We first verify directly that such a kernel is reflexive on a normal integral Noetherian scheme.

At a point \(x\), put \(A=\cO_{X,x}\). The ring \(A\) is a normal Noetherian local domain and satisfies \(S_2\). At the stalk, write
\[
0\longrightarrow M\longrightarrow A^a\longrightarrow N\longrightarrow0,
\]
where \(M=(\mathcal I^\vee)_x\) and \(N\) is the image of the map between free modules. The module \(N\) is torsion-free because it is a submodule of a free module. If \(\dim A\geq2\), then
\[
\depth A^a=\depth A\geq2.
\]
If \(N\neq0\), any nonzero element of the maximal ideal acts injectively on \(N\), so \(\depth N\geq1\); the same inequality is automatic when \(N=0\). The depth lemma gives
\[
\depth M\geq
\min\{\depth A^a,\depth N+1\}\geq2.
\]
If \(\dim A=1\), torsion-freeness of \(M\subset A^a\) gives \(\depth M\geq1\). Thus \(M\) is torsion-free and satisfies \(S_2\).

For completeness, let \(M\) now be any finite torsion-free \(S_2\) module over a normal Noetherian domain \(A\). The evaluation map
\[
M\longrightarrow M^{**}
\]
is injective. It is an isomorphism after localization at every prime of height at most one: at height zero this is linear algebra over the fraction field, and at height one the localization is a discrete valuation ring, over which every finite torsion-free module is free. If
\[
Q=M^{**}/M
\]
were nonzero, an associated prime \(\mathfrak p\) of \(Q\) would have height at least two. Then
\[
\depth Q_{\mathfrak p}=0,\qquad
\depth M_{\mathfrak p}\geq2.
\]
The module \(M^{**}_{\mathfrak p}\) is torsion-free, so it has depth at least one. Applied to
\[
0\longrightarrow M_{\mathfrak p}
\longrightarrow M^{**}_{\mathfrak p}
\longrightarrow Q_{\mathfrak p}
\longrightarrow0,
\]
the depth lemma gives
\[
\depth Q_{\mathfrak p}
 \geq
\min\{\depth M_{\mathfrak p}-1,
      \depth M^{**}_{\mathfrak p}\}
 \geq1,
\]
a contradiction. Therefore \(M=M^{**}\). This proves that \(\mathcal I^\vee\) is reflexive; it makes no reflexivity assertion about \(\mathcal I\).

We also record the codimension-two extension argument. A finite reflexive module \(M\) over a normal domain, embedded in its generic fiber \(M_K\), satisfies
\[
M=\bigcap_{\operatorname{ht}\mathfrak p\leq1}M_{\mathfrak p}
\qquad\text{inside }M_K.
\]
Indeed, an element of \(M_K\) lies in \(M^{**}\) precisely when every element of \(M^*\) takes it into \(A\). Normality gives
\[
A=\bigcap_{\operatorname{ht}\mathfrak p=1}A_{\mathfrak p}
\]
inside its fraction field, while over each height-one discrete valuation ring the module \(M_{\mathfrak p}\) is free and equals its double dual. Hence membership in every \(M_{\mathfrak p}\) of height at most one is equivalent to membership in \(M^{**}=M\).

Let
\[
U=X\setminus\supp(\mathcal E/\mathcal I).
\]
Every point of codimension at most one belongs to \(U\), and
\[
\mathcal I|_U=\mathcal E|_U.
\]
A section of a reflexive sheaf over \(U\) is a rational section belonging to every localization over \(U\). In particular it belongs to all height-zero and height-one localizations, so the intersection formula extends it uniquely across \(X\setminus U\). Consequently,
\[
\mathcal I^\vee
 \cong
j_*(\mathcal I^\vee|_U)
 =
j_*(\mathcal E^\vee|_U)
 \cong
\mathcal E^\vee,
\]
where \(j\colon U\hookrightarrow X\). Tensoring with the locally free sheaf \(\mathcal E\) gives
\[
\Hom(\mathcal E,\mathcal E)
 =
\mathcal E^\vee\otimes\mathcal E
 \cong
\mathcal I^\vee\otimes\mathcal E
 =
\Hom(\mathcal I,\mathcal E).
\]
Thus \(\theta\) extends uniquely to \(A\), proving the general assertion.

For the BBG specialization, use the musical isomorphism \(\flat\) defined above. If \(A\in\End(W^*)\), define
\[
A^\sharp=\flat^{-1}A\flat.
\]
The component formula for the polarized Gauss map gives
\[
\phi_{A^\sharp H}=A\phi_H.
\]
The general assertion therefore gives a global endomorphism of
\[
W^*\otimes\cO_X(2).
\]
Since
\[
H^0(X,\cO_X)=\C,
\]
this endomorphism is a constant element of \(\End(W^*)\).

The assignment \(H\mapsto\phi_H\) is injective for \(n\geq2\). For a nonzero scalar quadratic form \(h\), choose independent \(x,y\in T\) such that \(h(x,x)\neq0\), and choose \(b\in S^2T^*\) with
\[
b(y,y)=1,\qquad b(x,x)=b(x,y)=0.
\]
Then
\[
\Gamma_h(b)(x,y,x,y)=h(x,x)\neq0.
\]
Applying this argument to every \(W\)-component gives injectivity. Hence
\[
\phi_B=A\phi_H=\phi_{A^\sharp H}
\]
implies \(B=A^\sharp H\).

For BBG-general \(H\), Theorem~\ref{thm:bbg-growth} gives characteristic dimension at most \(n-3\) when
\[
r<\frac{n(n-1)}2.
\]
Since \(\dim X=n-1\), the cokernel support has codimension at least two.
\end{proof}

\begin{thm}[Uniform transverse detection]\label{thm:uniform-detection}
Assume
\[
n\geq2,\qquad
1\leq r<\frac{n(n-1)}2.
\]
There are an integer \(q_0\geq0\) and a nonempty Zariski-open dense set
\[
\mathcal U\subset W\otimes S^2T^*
\]
such that, for every \(H\in\mathcal U\) and every \(B\in W\otimes S^2T^*\), the following are equivalent:
\begin{enumerate}
\item
\[
\ker\Phi_H^{(q_0)}
 \subseteq
\ker\Phi_B^{(q_0)};
\]
\item there is a unique \(A\in\End(W^*)\) such that
\[
B=A^\sharp H,
\qquad
A^\sharp=\flat^{-1}A\flat.
\]
\end{enumerate}
Thus every direction transverse to the \(\End(W)\)-orbit of \(H\) is detected by failure of a single uniform one-sided kernel inclusion.
\end{thm}

\begin{proof}
With \(A_0\), \(\mathscr R\), and the universal map \(F\) as in the proof of Theorem~\ref{thm:bbg-growth}, let
\[
P=\ker F,\qquad I=\im F,\qquad Q=\coker F.
\]
There are exact sequences of graded modules
\[
0\longrightarrow P
\longrightarrow K(T)^*\otimes\mathscr R
\longrightarrow I
\longrightarrow0
\]
and
\[
0\longrightarrow I
\longrightarrow W^*\otimes\mathscr R(2)
\longrightarrow Q
\longrightarrow0.
\]
Generic freeness \cite[Corollary~2.6]{CS24} permits one degree-zero localization of \(A_0\) on which both \(I\) and \(Q\) are flat over the localized parameter ring. After tensoring with any residue field \(k(H)\), flatness of \(I\) preserves exactness at the source of the first sequence, while flatness of \(Q\) preserves the injection in the second. It follows that
\[
P\otimes k(H)
 =
\ker\!\left(
K(T)^*\otimes\Sym T
 \longrightarrow
W^*\otimes\Sym T(2)
\right)
\]
is the full specialized graded kernel of \(\Phi_H\), not merely a submodule of it.

The localized polynomial ring is Noetherian, so \(P\) has a finite homogeneous generating list
\[
p_1,\ldots,p_s.
\]
After clearing the finitely many parameter denominators appearing in this list and shrinking the same open once more, their specializations generate the full kernel for every \(H\) in the resulting common open. Choose \(q_0\) at least as large as every \(\deg p_i\).

Let \(\mathcal P_H\) be the sheafification of the specialized kernel. On a standard projective open \(D_+(\ell)\), a generator \(p_i\) of degree \(d_i\leq q_0\) represents the local section
\[
\frac{p_i}{\ell^{d_i}}
 =
\frac{\ell^{q_0-d_i}p_i}{\ell^{q_0}}.
\]
The numerator on the right belongs to \(P_H^{(q_0)}\). Hence the evaluation image of the single degree piece \(P_H^{(q_0)}\) generates \(\mathcal P_H\) on every standard open, and therefore
\[
\mathcal P_H=\ker\phi_H.
\]

Intersect the parameter open with the BBG-general locus and call the resulting nonempty Zariski-open set \(\mathcal U\). Fix \(H\in\mathcal U\) and suppose
\[
\ker\Phi_H^{(q_0)}
 \subseteq
\ker\Phi_B^{(q_0)}.
\]
Every degree-\(q_0\) element on the left is killed by \(\phi_B\). Since those elements generate \(\ker\phi_H\), their evaluation gives the sheaf inclusion
\[
\ker\phi_H\subseteq\ker\phi_B.
\]
Theorem~\ref{thm:bbg-growth} gives codimension at least two for the support of \(\coker\phi_H\). Proposition~\ref{prop:hartogs} therefore yields a unique constant \(A\in\End(W^*)\) such that
\[
\phi_B=A\phi_H,\qquad B=A^\sharp H.
\]

Conversely, if \(B=A^\sharp H\), equivariance gives
\[
\Phi_B^{(q)}=A\Phi_H^{(q)}
\]
for every \(q\). Hence
\[
\ker\Phi_H^{(q)}
 \subseteq
\ker\Phi_B^{(q)}
\]
in every degree, including \(q_0\).
\end{proof}

\section{The transverse-history incidence argument}\label{sec:transverse}

This section proves that every actual infinitesimal bending generically enters the same-span branch, retaining the full compatible history and the affine offset in each triangular Gauss-jet fiber.

\begin{prop}[Actual bendings and normal-gauge histories]\label{prop:normal-gauge}
Let \(f\colon M\to\R^m\) be a smooth isometric immersion, let \(v\) be an infinitesimal bending, and let \((\beta,\varepsilon)\) be its associated pair. Locally there are smooth orthogonal bundle isomorphisms
\[
\iota_t\colon N_{f+tv}M\longrightarrow N_fM,\qquad \iota_0=\id,
\]
such that the transported second fundamental forms and normal connections satisfy
\[
\dot h=\beta,\qquad \dot D=\varepsilon.
\]
For another orthogonal identification
\[
\widehat\iota_t=Q_t\iota_t,\qquad Q_0=\id,\qquad A=\dot Q_0\in\so(N_fM),
\]
the variations are
\[
\dot{\widehat h}=\beta+Ah,\qquad
\dot{\widehat D}=\varepsilon-DA.
\]
In particular, the base BBG history satisfies
\[
D_0=\beta+Ah.
\]
Thus \(D_0\in\End(N_fM)\circ h\) if and only if
\(\beta\in\End(N_fM)\circ h\). If \(D_0=a\circ h\) in one orthogonal normal gauge, then a gauge change generated by \(A\) changes the coefficient by
\[
a\longmapsto a+A,\qquad A^*=-A.
\]
Hence \(a+a^*\) is unchanged along this orthogonal gauge rule.
\end{prop}

\begin{proof}
Let
\[
L(X)=\widetilde\nabla_Xv,\qquad
B(X,Y)=\widetilde\nabla_XL(Y)-L(\nabla_XY),
\]
so that \(\beta=B^\perp\). Define
\[
\mathcal Y\colon N_fM\to df(TM)
\]
by
\[
\langle\mathcal Y\eta,df(X)\rangle+\langle\eta,L(X)\rangle=0.
\]
The associated tensor is
\[
\varepsilon(X,\eta)
 =
h(X,\mathcal Y\eta)+(L(A_\eta X))^\perp.
\]

Orthogonal projection from \(N_fM\) to \(N_{f+tv}M\), followed by the inverse square root of its positive Gram operator, gives an orthogonal identification. Its infinitesimal normal component vanishes. If \(\eta_t\) represents a fixed normal section under this identification, differentiation of
\[
\langle\eta_t,d(f+tv)(X)\rangle=0
\]
gives
\[
\dot\eta=\mathcal Y\eta.
\]

Pair the transported \(h_t\) with \(\eta\). Differentiation gives
\[
\langle\widetilde\nabla_XL(Y),\eta\rangle
+
\langle\widetilde\nabla_Xdf(Y),\mathcal Y\eta\rangle.
\]
Use the definitions of \(B\) and \(\mathcal Y\), together with the Gauss formula. The terms containing \(\nabla_XY\) cancel, while the term pairing \(h(X,Y)\) with the tangent vector \(\mathcal Y\eta\) vanishes. The result is
\[
\langle\dot h(X,Y),\eta\rangle
 =
\langle\beta(X,Y),\eta\rangle.
\]

For the normal connection,
\[
\langle D_{t,X}\eta,\xi\rangle
 =
\langle\widetilde\nabla_X\eta_t,\xi_t\rangle.
\]
Differentiation, followed by the Weingarten formula and the definition of \(\mathcal Y\), gives
\begin{align*}
\langle\dot D_X\eta,\xi\rangle
&=
\langle\widetilde\nabla_X(\mathcal Y\eta),\xi\rangle
+
\langle\widetilde\nabla_X\eta,\mathcal Y\xi\rangle\\
&=
\langle h(X,\mathcal Y\eta)+(L(A_\eta X))^\perp,\xi\rangle.
\end{align*}
Thus \(\dot D=\varepsilon\).

Under \(\widehat\iota_t=Q_t\iota_t\),
\[
\widehat h_t=Q_th_t,\qquad
\widehat D_t=Q_tD_tQ_t^{-1}.
\]
The product rule gives
\[
\dot{\widehat h}=\beta+Ah,\qquad
\dot{\widehat D}=\varepsilon-DA.
\]
Since \(A^*=-A\), adding \(A\) to the coefficient of \(h\) does not change its symmetric part.
\end{proof}

\begin{thm}[Generic transverse-history exclusion]\label{thm:transverse-history}
Let
\[
n\geq2,\qquad C\geq1,\qquad
r=\frac{n(n-1)}2-C\geq1,
\]
and set
\[
T=\C^n,\qquad W=\C^r.
\]
There are an integer \(q\geq0\), an order
\[
k_A=q+2,
\]
and a nonempty real Zariski-open subset
\[
\mathcal A_{\mathrm{lin}}\subset{\MMonge}_{n,r}^{k_A}
\]
with the following property. Let \(f\) be a smooth Euclidean immersion and \(x\) a point whose normalized Monge \(k_A\)-jet belongs to \(\mathcal A_{\mathrm{lin}}\). If \(v\) is an infinitesimal bending and \(\beta\) is its associated second-fundamental-form variation, then
\[
\beta_x=a_x\circ h_x
\]
for a unique \(a_x\in\End(N_{f,x}M)\).

If the normalized \(k_A\)-jet lies in \(\mathcal A_{\mathrm{lin}}\) at every point of an open set, then
\[
\beta=a\circ h
\]
there for a smooth normal-bundle endomorphism \(a\).

More precisely, there are a uniform detecting degree \(e\) and a nonempty conjugation-stable common generic open set
\[
\mathcal U\subset W\otimes S^2T^*
\]
such that \(q\) may be chosen with \(q\geq\max\{e,1\}\). Put
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right).
\]
For
\[
\boldsymbol b=(H,J_1,\ldots,J_{q-1})\in\mathcal B,
\]
let \(Z_{q-1}(\boldsymbol b)\) be the vector space of complexified complete compatible histories
\[
(D_0,\ldots,D_{q-1}).
\]
Then
\[
\binom{n+q-e-1}{n-1}
 >
\sup_{\boldsymbol b\in\mathcal B}
\dim_\C Z_{q-1}(\boldsymbol b)-1.
\]
The bad set is the Zariski closure of the incidence of projective lower histories with
\[
D_0\notin\End(W)\circ H
\]
that extend through order \(q\). Thus \(\mathcal A_{\mathrm{lin}}\) has a finite polynomial nonvanishing certificate.
\end{thm}

\begin{proof}
All dimension estimates are first made over \(\C\). Set
\[
T=\C^n,\qquad W=\C^r,
\]
and complexify every history variable.

\noindent\textbf{Step 1. Uniform transverse rank dominates the history dimension.}
Intersect the generic loci of Theorems~\ref{thm:bbg-growth} and \ref{thm:uniform-detection} with the surjective locus for
\[
H\colon S^2T\to W.
\]
Intersect once more with the conjugate open set and shrink if necessary. This gives a nonempty conjugation-stable common generic open set
\[
\mathcal U\subset W\otimes S^2T^*.
\]
Let \(e\) be the detecting degree in Theorem~\ref{thm:uniform-detection}. If
\[
D\in W\otimes S^2T^*,
\qquad
D\notin S_H:=\End(W)\circ H,
\]
then there is
\[
\lambda_0\in\ker\Phi_H^{(e)}
\]
with
\[
\Phi_D^{(e)}(\lambda_0)\neq0.
\]
For \(q\geq e\), multiplication by \(\Sym^{q-e}T\) gives a subspace in the image of
\[
\Phi_D^{(q)}|_{\ker\Phi_H^{(q)}}
\]
of dimension
\[
c_q=\dim\Sym^{q-e}T=\binom{n+q-e-1}{n-1}.
\]
The symmetric algebra is a domain, so multiplication does not annihilate the nonzero detected element. Hence
\[
\rank\!\left(
\Phi_D^{(q)}|_{\ker\Phi_H^{(q)}}
\right)\geq c_q.
\]

For each \(q\geq\max\{e,1\}\), put
\[
\mathcal B_q
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right).
\]
For
\[
\boldsymbol b=(H,J_1,\ldots,J_{q-1})\in\mathcal B_q,
\]
let \(Z_{q-1}(\boldsymbol b)\) be the vector space of complete sequences
\[
(D_0,\ldots,D_{q-1})
\]
satisfying all triangular linearized Gauss equations through order \(q-1\). Proposition~\ref{prop:triangular-gauss} gives affine fibers modeled on
\[
\ker\gamma_H^{(j)}.
\]
Therefore
\[
\dim Z_{q-1}(\boldsymbol b)
 \leq
\sum_{j=0}^{q-1}\dim\ker\gamma_H^{(j)}
 =
\sum_{j=0}^{q-1}\dim\coker\Phi_H^{(j)}.
\]
Theorem~\ref{thm:bbg-growth} bounds this sum uniformly by
\[
A(q+1)^{n-C-1}
\]
when \(1\leq C\leq n-2\), and by a constant when \(C\geq n-1\). Since \(c_q\) has degree \(n-1\), one can choose a single \(q\geq\max\{e,1\}\) such that
\[
c_q>
\sup_{\boldsymbol b\in\mathcal B_q}
\dim_\C Z_{q-1}(\boldsymbol b)-1.
\]
Fix this \(q\) and write \(\mathcal B=\mathcal B_q\).

\noindent\textbf{Step 2. The affine order-\(q\) offset imposes fresh conditions.}
Fix
\[
\boldsymbol b\in\mathcal B
\]
and a complete lower history
\[
z=(D_0,\ldots,D_{q-1})\in Z_{q-1}(\boldsymbol b).
\]
The order-\(q\) equation is
\[
2\gamma_H^{(q)}(D_q)
+
2\gamma_{D_0}^{(q)}(J_q)
+
L_q(z)
=0,                                                     \label{eq:pivotA-affine}
\]
where \(L_q(z)\) is linear in the entire lower history and depends polynomially on
\[
H,J_1,\ldots,J_{q-1}.
\]
The term \(L_q(z)\) is the affine offset and cannot be discarded.

Equation~\eqref{eq:pivotA-affine} has a solution \(D_q\) if and only if its right-hand side annihilates the transpose kernel
\[
P_H^{(q)}=\ker\Phi_H^{(q)}.
\]
Equivalently, for every \(\lambda\in P_H^{(q)}\),
\[
2\langle\Phi_{D_0}^{(q)}(\lambda),J_q\rangle
+
\langle\lambda,L_q(z)\rangle
=0.                                                     \label{eq:pivotA-kernel}
\]
This condition is sufficient because the annihilator of \(\ker\Phi_H^{(q)}\) is \(\im\gamma_H^{(q)}\).

If \(D_0\notin S_H\), the coefficient map from \(J_q\) to
\((P_H^{(q)})^*\) has rank at least \(c_q\). Thus the fresh tensors \(J_q\) for which the fixed history extends form either the empty set or an affine linear space of codimension at least \(c_q\). Scaling \(z\) scales every term in \eqref{eq:pivotA-kernel}, so this affine condition is attached to the projective class \([z]\). The full projectivized history, rather than only \(D_0\), is therefore the correct incidence parameter.

\noindent\textbf{Step 3. Projective incidence has smaller dimension.}
Use
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right)
\]
to parametrize \(H\) and the lower base jets. The homogeneous triangular equations through order \(q-1\) are a matrix of linear equations in the lower-history variables, with entries regular on \(\mathcal B\). Stratify \(\mathcal B\) by the ranks of this matrix and refine the finitely many rank strata by affine constant-minor charts. On each irreducible component \(B\) of such a chart, the kernels form an algebraic vector bundle
\[
\mathscr Z\longrightarrow B,
\qquad
\mathscr Z_{\boldsymbol b}=Z_{q-1}(\boldsymbol b).
\]

Because \(H\) is surjective on \(\mathcal U\), the map
\[
\End(W)\longrightarrow W\otimes S^2T^*,
\qquad A\longmapsto A^\sharp H,
\]
is injective and has constant rank. Its images therefore form an algebraic subbundle \(\mathscr S\). The projection of a history to \(D_0\), followed by the quotient modulo \(\mathscr S\), is a bundle morphism. Refine the rank stratification once more so that
\[
\mathscr Z_{\mathrm{ss}}
 =
\ker\!\left(
\mathscr Z\longrightarrow
(W\otimes S^2T^*)/\mathscr S
\right)
\]
is a subbundle. The transverse projective history family is
\[
\mathscr T
 =
\PP(\mathscr Z)\setminus\PP(\mathscr Z_{\mathrm{ss}}).
\]
Equivalently, it is the locus on which the induced point in the projectivized transverse quotient is defined. It retains the full projective history, including the affine offset in \eqref{eq:pivotA-kernel}, and is a finite-type quasi-projective family over \(B\).

Put
\[
h=
\sup_{\boldsymbol b\in\mathcal B}
\dim Z_{q-1}(\boldsymbol b)-1.
\]
Every fiber of \(\mathscr T\to B\) has dimension at most \(h\). Let
\[
G_q=W\otimes S^{q+2}T^*,
\qquad
\mathscr V=B\times G_q,
\qquad
m=\dim G_q.
\]
After refining by finitely many constant-rank charts for \(P_H^{(q)}\), equation \eqref{eq:pivotA-kernel} is the vanishing of a morphism
\[
a\colon\mathscr T\times_B\mathscr V\longrightarrow\mathscr E
\]
to a vector bundle \(\mathscr E\) over \(\mathscr T\). It is affine-linear in the fresh coefficient \(J_q\). Scaling a lower history scales both terms in \eqref{eq:pivotA-kernel}, so the zero condition is well defined on \(\mathscr T\).

At a point of \(\mathscr T\), the coefficient \(D_0\) is transverse to \(S_H\). The multiplication argument in Step \(1\) therefore shows that the linear part of \(a\) in \(J_q\) has rank at least
\[
c_q=\binom{n+q-e-1}{n-1}.
\]
For a fixed projective history, the solution set in the \(m\)-dimensional fiber \(G_q\) is consequently empty or an affine space of dimension at most \(m-c_q\). If
\[
\mathscr I
 =
\{(t,J_q)\in\mathscr T\times_B\mathscr V:a(t,J_q)=0\},
\]
then the two fiber-dimension estimates give
\[
\dim\mathscr I
 \leq
\dim B+h+m-c_q.
\]
The choice of \(q\) gives \(c_q>h\), and hence
\[
\dim\mathscr I
 <
\dim B+m
 =
\dim\mathscr V.
\]

It remains to justify that the projection cannot acquire a dense closure. Let \(Z\) be an irreducible component of \(\mathscr I\), and let \(Y\) be the Zariski closure of its image in \(\mathscr V\). The induced map \(Z\to Y\) is dominant, so it gives an inclusion of function fields
\[
k(Y)\hookrightarrow k(Z).
\]
Therefore
\[
\dim Y=\operatorname{trdeg}_\C k(Y)
 \leq
\operatorname{trdeg}_\C k(Z)=\dim Z
 <
\dim\mathscr V.
\]
There are only finitely many irreducible components and finitely many constant-rank charts. Their image closures therefore form a proper closed subset of the full lower-background and fresh-coefficient space. Closing a component along the omitted projective boundary does not alter its dimension, so boundary limits cannot make this union dense. This argument bounds the closure of the actual image and does not require the projection itself to be closed.

The complement is a nonempty Zariski-open set of tuples
\[
(H,J_1,\ldots,J_q)
\]
on which no transverse lower history extends. Hence every compatible history through order \(q\) has
\[
D_0\in S_H.
\]

The construction is invariant under conjugation, and the incidence equations may be taken over \(\R\). Its proper closure therefore descends to a proper real algebraic subset after denominators are cleared. Since real affine jet space is Zariski dense in its complexification, the complementary real locus is nonempty. Choosing a real polynomial that does not vanish at one point of this complement gives a nonempty real principal open and one finite polynomial nonvanishing certificate.

\noindent\textbf{Step 4. Pullback to realizable Monge jets and actual bendings.}
Proposition~\ref{prop:triangular-gauss} gives a triangular polynomial isomorphism
\[
(D^2F(0),\ldots,D^{q+2}F(0))
\longleftrightarrow
(H,J_1,\ldots,J_q)
\]
with identity coefficient on every fresh derivative. Pulling back the good locus defines
\[
\mathcal A_{\mathrm{lin}}
 \subset{\MMonge}_{n,r}^{q+2}.
\]

An actual bending determines the complete history
\[
(D_0,\ldots,D_q)
\]
and satisfies every triangular equation. Therefore \(D_0\in S_H\). Proposition~\ref{prop:normal-gauge} gives
\[
D_0=\beta_x+AH
\]
for \(A\in\so(W)\), so \(D_0\in S_H\) if and only if
\(\beta_x\in S_H\). Hence
\[
\beta_x=a_xH.
\]
Surjectivity of \(H\) makes \(a_x\) unique.

If this holds pointwise on an open set, choose locally a smooth right inverse
\[
R\colon N_fM\to S^2TM
\]
of \(h\). Then
\[
a=\beta\circ R.
\]
Uniqueness makes these local expressions agree, so \(a\) is smooth.
\end{proof}

\section{Weighted same-span Gauss--Codazzi--Ricci elimination}\label{sec:same-span}

This section proves that a generic finite jet annihilates the gauge-invariant same-span state, first at the weighted symbol and then in the full lower-order system.

\begin{thm}[Weighted same-span characteristic]\label{thm:weighted-symbol}
Let
\[
V=\C^n,\qquad
p=\frac{n(n+1)}2,
\]
let \(C\geq1\), and set
\[
r=p-n-C\geq1.
\]
Let \(W=\C^r\) carry a nondegenerate symmetric complex-bilinear normal metric \(b\). There is a Zariski-open dense set of surjective maps
\[
h\colon S^2V\to W
\]
such that
\[
h(\ker\xi,V)=W
\]
for every nonzero \(\xi\in V^*\).

For such an \(h\), let \(S\in\End(W)\) be \(b\)-self-adjoint and let
\[
A\colon V\to\so(W,b)
\]
satisfy
\begin{align}
(\xi(X)S+A_X)h(Y,Z)
 &=
(\xi(Y)S+A_Y)h(X,Z),                              \label{eq:weighted-C}\\
\xi(X)A_Y-\xi(Y)A_X&=0.                           \label{eq:weighted-R}
\end{align}
Then \(S=0\) and \(A=0\). Hence the displayed characteristic-amplitude map has zero kernel at every nonzero complex covector and has empty projectivized characteristic variety. The graded bridge from this amplitude calculation to the actual complete prolonged \((M),(C),(R)\) top symbols is constructed in Step \(1\) of Theorem~\ref{thm:same-span-elimination}. This conclusion concerns only the leading symbol and does not assert that the full lower-order system has zero finite-dimensional solution space.
\end{thm}

\begin{proof}
Fix \(\xi\neq0\), choose \(E\in V\) with \(\xi(E)=1\), and put
\[
K=\ker\xi.
\]
Equation~\eqref{eq:weighted-R} with \(X=E\) and \(Y\in K\) gives \(A_Y=0\). By linearity,
\[
A_X=\xi(X)A_E.
\]
Equation~\eqref{eq:weighted-C} with \(X=E\) and \(Y\in K\) then gives
\[
(S+A_E)h(Y,Z)=0.
\]
If \(h(K,V)=W\), then \(S+A_E=0\) on \(W\). The left summand is self-adjoint and the right summand is skew-adjoint. Thus
\[
2b(Su,v)=0
\]
for every \(u,v\), and nondegeneracy gives \(S=0\). Hence \(A_E=0\) and then \(A=0\).

It remains to prove the simultaneous spanning condition generically. For a surjective \(h\), define
\[
H_h
 =
\left\{
q_w\in S^2V^*:
q_w(X,Y)=b(h(X,Y),w),\ w\in W
\right\}.
\]
This is an \(r\)-plane. For fixed \(\xi\neq0\), the span \(h(\ker\xi,V)\) is proper precisely when
\[
\xi^2\in H_h.
\]
Indeed, a nonzero vector in the \(b\)-annihilator gives a symmetric form vanishing on \(\ker\xi\times V\). Such a form has kernel containing \(\ker\xi\), and symmetry makes its image lie in the line spanned by \(\xi\); it is therefore a nonzero multiple of \(\xi^2\). The converse follows by pairing.

Let
\[
X_2=\{[\xi^2]:[\xi]\in\PP(V^*)\}
 \subset\PP(S^2V^*)
\]
be the quadratic Veronese variety. It has dimension \(n-1\). In
\(\Gr(r,S^2V^*)\), the incidence of \(r\)-planes meeting \(X_2\) is closed. Over a fixed line \([\xi^2]\), its fiber is
\[
\Gr(r-1,S^2V^*/\langle\xi^2\rangle)
\]
and has dimension
\[
(r-1)(p-r).
\]
Thus the incidence dimension is
\[
(n-1)+(r-1)(p-r),
\]
while
\[
\dim\Gr(r,p)=r(p-r).
\]
Its image has codimension at least
\[
p-r-n+1=C+1>0.
\]
Projectivity makes the image closed. Its complement is Zariski-open dense, and the map \(h\mapsto H_h\) is dominant. This gives the required generic set of \(h\).

The calculation above proves that the displayed rank-one amplitude system has zero kernel for every nonzero complex covector. Thus its projectivized characteristic variety is empty. By itself, this calculation does not identify the degree pieces of a graded module with the kernels of the complete prolonged tensor symbols. That identification, including the grading shifts and all non-pure tensors, is supplied in Step \(1\) of Theorem~\ref{thm:same-span-elimination}.
\end{proof}

\begin{thm}[Finite-jet elimination of the same-span state]\label{thm:same-span-elimination}
Let
\[
n\geq2,\qquad C\geq1,\qquad
p=\frac{n(n+1)}2,\qquad
r=p-n-C\geq1.
\]
For a normalized Monge immersion
\[
f_F(x)=(x,F(x))\colon(\R^n,0)\to\R^n\oplus\R^r,
\qquad F(0)=dF(0)=0,
\]
consider a self-adjoint normal endomorphism jet \(s\) and an \(\End(\R^r)\)-valued one-form jet \(c\) satisfying
\eqref{eq:ss-G}--\eqref{eq:ss-R}. There are integers
\[
Q\geq0,\qquad k_B=Q+2,
\]
and a nonempty real Zariski-open subset
\[
\mathcal A_{\mathrm{ss}}\subset{\MMonge}_{n,r}^{k_B}
\]
such that:
\begin{enumerate}
\item \(h_0\colon S^2\R^n\to\R^r\) is surjective, and its complexification satisfies
\[
h_0(\ker\xi,\C^n)=\C^r
\]
for every nonzero \(\xi\in(\C^n)^*\);

\item every formal \(Q\)-jet \((s,c)\) satisfying the prolongations of \eqref{eq:ss-G} through order \(Q\), of \eqref{eq:ss-M} and \eqref{eq:ss-C} through order \(Q-1\), and of \eqref{eq:ss-R} through order \(Q-2\), has
\[
s(0)=0.
\]
Negative prolongation orders are omitted.
\end{enumerate}

Consequently, if a smooth immersion has normalized \(k_B\)-jet in the invariant saturation of \(\mathcal A_{\mathrm{ss}}\) at every point of an open set, then every smooth solution of the same-span system satisfies
\[
s=0,\qquad c=0.
\]
Every same-span linearized Gauss--Codazzi--Ricci variation is therefore pure infinitesimal orthogonal normal gauge.
\end{thm}

\begin{proof}
\noindent\textbf{Step 1. Weighted top-symbol injectivity.}
After complexification, set
\[
V=\C^n,\qquad W=\C^r,
\]
and extend the normal metric complex-bilinearly. Let
\[
\mathsf B=\{S\in\End(W):S^*=S\},\qquad
\mathsf E=V^*\otimes\End(W),
\]
and define the three equation spaces
\[
\mathsf F_M=V^*\otimes\mathsf B,\qquad
\mathsf F_C=\Lambda^2V^*\otimes V^*\otimes W,\qquad
\mathsf F_R=\Lambda^2V^*\otimes\End(W).
\]
Put
\[
P=\Sym(V),\qquad P(-a)_q=P_{q-a},
\]
with \(P_j=0\) for \(j<0\).

At the origin use symmetrized covariant derivatives
\[
S_j=\Sym(D^js),\qquad
\mathsf C_j=\Sym(D^jc),
\]
where only the derivative slots of \(\mathsf C_j\) are symmetrized; its one-form slot remains separate. For \(q\geq2\), the fresh unknown space is
\[
\mathcal A_q
 =
\Sym^q(V^*)\otimes\mathsf B
 \ \oplus\
\Sym^{q-1}(V^*)\otimes\mathsf E.
\]
The complete combined highest-order map in the \((q-1)\)-fold prolongations of \((M)\) and \((C)\), and the \((q-2)\)-fold prolongation of \((R)\), is
\[
\begin{split}
\tau_q\colon\mathcal A_q\longrightarrow{}&
\Sym^{q-1}(V^*)\otimes\mathsf F_M\\
&\oplus
\Sym^{q-1}(V^*)\otimes\mathsf F_C\\
&\oplus
\Sym^{q-2}(V^*)\otimes\mathsf F_R.
\end{split}
\]
For \(S_q\in\Sym^q(V^*)\otimes\mathsf B\) and
\(\mathsf C_{q-1}\in\Sym^{q-1}(V^*)\otimes\mathsf E\), its three components are
\[
\begin{split}
m_q(S_q,\mathsf C_{q-1})(U_1,\ldots,U_{q-1};X)
={}&S_q(U_1,\ldots,U_{q-1},X)\\
&-\mathsf C_{q-1}(U_1,\ldots,U_{q-1};X)\\
&-\mathsf C_{q-1}(U_1,\ldots,U_{q-1};X)^*,
\end{split}
\]
\[
\begin{split}
c_q(\mathsf C_{q-1})(U_1,\ldots,U_{q-1};X,Y,Z)
={}&
\mathsf C_{q-1}(U_1,\ldots,U_{q-1};X)h(Y,Z)\\
&-
\mathsf C_{q-1}(U_1,\ldots,U_{q-1};Y)h(X,Z),
\end{split}
\]
and
\[
\begin{split}
r_q(\mathsf C_{q-1})(U_1,\ldots,U_{q-2};X,Y)
={}&
\mathsf C_{q-1}(U_1,\ldots,U_{q-2},X;Y)\\
&-
\mathsf C_{q-1}(U_1,\ldots,U_{q-2},Y;X).
\end{split}
\]
Indeed, the first formula is the highest part of \(D_Xs=c_X+c_X^*\). In the prolonged equation \((C)\), a derivative falling on \(h\) leaves fewer than \(q-1\) derivatives on \(c\), so only the displayed terms contribute at the top order. In \((R)\), alternating the final derivative slot with the one-form slot of \(c\) gives \(r_q\); the term \(R^D\circ s\), derivatives of background coefficients, and curvature commutators contain lower derivatives of the unknowns. Thus \(\tau_q\) is the actual complete top map for the combined \((M),(C),(R)\) subsystem on arbitrary tensors.

We now assemble its duals into one finite graded presentation. For \(\lambda\in\mathsf B^*\), define
\[
j(\lambda)(A)=\lambda(A+A^*),
\qquad A\in\End(W),
\]
and, for \(u\in W\) and \(\omega\in W^*\), define
\[
\varphi_{u,\omega}(A)=\omega(Au).
\]
The following formulas on homogeneous pure tensors define a degree-zero \(P\)-linear map:
\[
\begin{split}
\delta_h\colon{}&
P(-1)\otimes(\mathsf F_M^*\oplus\mathsf F_C^*)
 \ \oplus\
P(-2)\otimes\mathsf F_R^*\\
&\longrightarrow
P\otimes\mathsf B^*
 \ \oplus\
P(-1)\otimes\mathsf E^*,
\end{split}
\]
where
\[
\delta_M(f\otimes X\otimes\lambda)
 =
\bigl(Xf\otimes\lambda,\,
      -f\otimes X\otimes j(\lambda)\bigr),
\]
\[
\begin{split}
\delta_C(f\otimes(X\wedge Y)\otimes Z\otimes\omega)
 =
\bigl(0,\,
&f\otimes X\otimes\varphi_{h(Y,Z),\omega}\\
&-f\otimes Y\otimes\varphi_{h(X,Z),\omega}\bigr),
\end{split}
\]
and
\[
\delta_R(f\otimes(X\wedge Y)\otimes\mu)
 =
\bigl(0,\,
Xf\otimes Y\otimes\mu
-
Yf\otimes X\otimes\mu\bigr).
\]
Pairing these formulas with \(S_q\) and \(\mathsf C_{q-1}\) shows degree by degree that
\[
(\delta_h)_q=\tau_q^*.
\]
Define
\[
Z_h=\coker\delta_h.
\]
Finite-dimensional duality gives the canonical identification
\[
(Z_h)_q
 =
\coker(\tau_q^*)
 \cong
(\ker\tau_q)^*
\]
for every \(q\).

We next calculate the full projective fiber map. Fix
\[
0\neq\xi\in V^*.
\]
Using \(\xi\) to trivialize the shifted line-bundle fibers at
\([\xi]\in\Proj(P)\), multiplication by \(X\in V=P_1\) becomes multiplication by \(\xi(X)\). The transpose of the fiber of \(\delta_h\) is therefore the map whose kernel is the system
\begin{align}
\xi(X)S-C_X-C_X^*&=0,                                      \label{eq:pivotB-M}\\
C_Xh(Y,Z)-C_Yh(X,Z)&=0,                                    \label{eq:pivotB-C}\\
\xi(X)C_Y-\xi(Y)C_X&=0.                                    \label{eq:pivotB-R}
\end{align}
This is the fiber of the complete graded tensor presentation, not a pure-power restriction.

Set
\[
\widehat S=\frac S2,\qquad
\widehat A_X=C_X-\xi(X)\widehat S.
\]
Equation~\eqref{eq:pivotB-M} is equivalent to
\[
\widehat A_X^*=-\widehat A_X.
\]
Substitution in equations \eqref{eq:pivotB-C} and \eqref{eq:pivotB-R} gives
\[
(\xi(X)\widehat S+\widehat A_X)h(Y,Z)
 =
(\xi(Y)\widehat S+\widehat A_Y)h(X,Z)
\]
and
\[
\xi(X)\widehat A_Y-\xi(Y)\widehat A_X=0.
\]
Conversely, these two equations and skew-adjointness reconstruct all three equations above, so the change of variables is a two-way equivalence. Theorem~\ref{thm:weighted-symbol} gives
\[
\widehat S=0,\qquad \widehat A=0.
\]
Hence the amplitude map has zero kernel at every projective covector. Its transpose, the fiber of \(\delta_h\), is therefore surjective.

It follows by Nakayama's lemma that the sheafification of \(Z_h\) has zero stalk at every point of \(\Proj(P)\), so its projective support is empty. The module \(Z_h\) is finitely generated. Empty projective support means that every homogeneous prime containing \(\operatorname{Ann}(Z_h)\) contains the irrelevant ideal
\[
P_+=\bigoplus_{j>0}P_j.
\]
Thus \(P_+^k\subset\operatorname{Ann}(Z_h)\) for some \(k\). If homogeneous generators of \(Z_h\) have degrees at most \(d\), then
\[
(Z_h)_q=0\qquad(q\geq d+k).
\]
Using \((Z_h)_q\cong(\ker\tau_q)^*\), we conclude that
\[
\ker\tau_q=0
\]
for every sufficiently large \(q\). Increase the resulting threshold to an integer \(q_0\geq2\). Then the complete combined \((M),(C),(R)\) top map on
\[
(S_q,\mathsf C_{q-1})
\]
is injective for every \(q\geq q_0\).

\noindent\textbf{Step 2. The independent fresh Gauss coefficient.}
The \((q-1)\)-fold prolongations of \((M)\) and \((C)\), and the \((q-2)\)-fold prolongation of \((R)\), use derivatives of \(h\) only through order \(q-1\). The Ricci curvature is algebraic in \(h\), and connection coefficients are determined by the \((q+1)\)-jet of the Monge map. Changing only the homogeneous Taylor coefficient of degree \(q+2\) therefore fixes this entire determining subsystem.

By Proposition~\ref{prop:triangular-gauss}, the tensor
\[
H^{(q)}
 :=
\Sym((D,\nabla)^qh)_0
 \in W\otimes S^{q+2}V^*
\]
can be varied arbitrarily while all lower immersion jets remain fixed. For symmetric derivative slots \(\mathbf u=(u_1,\ldots,u_q)\), define
\[
\begin{split}
\Gamma_{h_0}(S_q)(\mathbf u;X,Y,Z,T)
={}&
\left\langle S_q(\mathbf u)h_0(X,Z),h_0(Y,T)\right\rangle\\
&-
\left\langle S_q(\mathbf u)h_0(X,T),h_0(Y,Z)\right\rangle.
\end{split}
\]
This is the tensor obtained by inserting the highest self-adjoint state tensor into the two occurrences of \(s\) in \((G)\). Put
\[
D_0=s(0)\circ h_0.
\]
Applying \(q\) symmetrized derivatives to \((G)\) gives
\[
\Gamma_{h_0}(S_q)
+
2\gamma_{D_0}^{(q)}(H^{(q)})
+
L_q
=0,                                                     \label{eq:pivotB-fresh}
\]
where \(L_q\) depends only on lower background and state jets. The fresh tensor \(H^{(q)}\) does not enter the equations that determine \((S_q,\mathsf C_{q-1})\).

If \(s(0)\neq0\), surjectivity of \(h_0\) gives \(D_0\neq0\). The linear map
\[
H^{(q)}\longmapsto2\gamma_{D_0}^{(q)}(H^{(q)})
\]
is nonzero. To see this, choose \(w\in W\) such that
\[
d(X,Z)=\langle D_0(X,Z),w\rangle
\]
is nonzero. Choose \(u\) with \(d(u,u)\neq0\), choose \(v\) independent of \(u\), and choose \(\ell\in V^*\) with
\[
\ell(u)=0,\qquad\ell(v)=1.
\]
For
\[
H^{(q)}=w\otimes\ell^{q+2},
\]
evaluation with all derivative slots equal to \(v\) and curvature slots
\((u,v,u,v)\) gives a nonzero multiple of \(d(u,u)\). Hence the fresh coefficient cannot vanish or be absorbed into the highest unknowns.

\noindent\textbf{Step 3. Restriction and stabilization of the finite state.}
Let \(\mathcal J_q\) be the affine space of Monge coefficients through order \(q+2\), restricted to the symbol-good locus. Let \(K_q\) be the fraction field of its real coordinate ring after localization, and place all \(K_q\) in a common overfield \(K_\infty\). The triangular Monge formula makes the coordinates of \(H^{(q)}\) algebraically independent over \(K_{q-1}\).

Let \(E_q\) be the \(K_q\)-vector space of state jets
\[
(S_0,\ldots,S_q,\mathsf C_0,\ldots,\mathsf C_{q-1})
\]
satisfying \((G)\) through order \(q\), \((M),(C)\) through order \(q-1\), and \((R)\) through order \(q-2\). Set
\[
\overline E_q:=E_q\otimes_{K_q}K_\infty.
\]
Restriction defines a \(K_\infty\)-linear map
\[
\rho_q\colon\overline E_q\to\overline E_{q-1}.
\]
For \(q\geq q_0\), an element of \(\ker\rho_q\) has only the top pair
\((S_q,\mathsf C_{q-1})\) nonzero. Top-symbol injectivity makes that pair zero, so \(\rho_q\) is injective.

The dimensions
\[
\dim_{K_\infty}\overline E_q
\]
form a nonincreasing sequence of nonnegative integers and stabilize after some \(q_1\). Fix \(q>q_1\). Suppose evaluation of \(s(0)\) is nonzero on \(\overline E_{q-1}\). It is then already nonzero on \(E_{q-1}\). Choose a state
\[
z\in E_{q-1}
\]
defined over \(K_{q-1}\) with \(s(0)\neq0\), and view it in
\(\overline E_{q-1}\). Stabilization makes \(\rho_q\) an isomorphism, so \(z\) lifts to \(\overline E_q\).

The new \((M),(C),(R)\) equations have coefficients in \(K_{q-1}\), omit \(H^{(q)}\), and determine the top pair uniquely. A uniquely solvable linear system over a field extension has its solution over the base field: invert a full-column-rank square minor. Hence the lifted pair
\[
(S_q,\mathsf C_{q-1})
\]
is independent of the algebraically independent variables \(H^{(q)}\).

Insert it into \eqref{eq:pivotB-fresh}. The first and third terms lie in \(K_{q-1}\), while the middle term is a nonzero linear polynomial in \(H^{(q)}\). It cannot vanish in
\[
K_{q-1}(H^{(q)}).
\]
This contradiction proves that evaluation of \(s(0)\) is zero on \(E_{q-1}\). Taking \(Q=q-1\) gives the required finite order.

\noindent\textbf{Step 4. Determinantal descent to real finite jets.}
Write the finite prolonged system as
\[
A(\theta)z=0,
\]
where \(\theta\) is the Monge \((Q+2)\)-jet, and let \(e\) be the constant matrix extracting \(s(0)\). Over the fraction field,
\[
\ker A\subseteq\ker e.
\]
Let
\[
a=\rank_{\rm gen}A.
\]
Linear duality makes the kernel inclusion equivalent to
\[
\rank\begin{bmatrix}A\\ e\end{bmatrix}=\rank A.
\]
Choose a nonzero \(a\times a\) minor \(\Delta\) of \(A\). After clearing all localization denominators, restrict to the open set on which those denominators and \(\Delta\) remain nonzero, and impose the vanishing of every \((a+1)\times(a+1)\) minor of
\[
\begin{bmatrix}A\\ e\end{bmatrix}.
\]
These larger minors vanish in the localized coordinate ring because the generic kernel inclusion already holds. On the resulting nonempty real Zariski-open set, \(A(\theta)\) has rank \(a\), the appended matrix also has rank \(a\), and therefore
\[
\ker A(\theta)\subseteq\ker e.
\]
Intersecting with the real surjective and spanning locus gives
\(\mathcal A_{\mathrm{ss}}\). Nonemptiness over \(\R\) follows because real affine Monge jet space is Zariski dense in its complexification.

\noindent\textbf{Step 5. Smooth solutions and gauge.}
For a smooth solution, its \(Q\)-jet at every point satisfies the finite prolonged system, so
\[
s(x)=0
\]
pointwise. Equation~\eqref{eq:ss-M} then makes \(c_X\) skew-adjoint, and equation~\eqref{eq:ss-C}, together with Proposition~\ref{prop:skew-triviality}, gives \(c=0\). Proposition~\ref{prop:same-span} identifies \(s=c=0\) with pure infinitesimal orthogonal normal gauge.
\end{proof}

\section{The finite-jet-to-exact \(C^\infty\) bridge}\label{sec:exact}

This section converts finite-jet infinitesimal rigidity into exact local rigidity and transfers normalized algebraic conditions to raw jets and compact-domain mapping spaces.

\begin{thm}[Midpoint polarization and Cayley transform]\label{thm:midpoint}
Let \(M\) be a smooth manifold and let \(\mathcal V\) be a convex collection of smooth immersions \(M\to\R^N\). Assume that every \(H\in\mathcal V\) is infinitesimally rigid in the following sense: if
\[
(L_Hv)(X,Y)
 =
\langle dH(X),dv(Y)\rangle
+
\langle dv(X),dH(Y)\rangle
=0,
\]
then
\[
v=a+AH
\]
for a constant \(a\in\R^N\) and a constant skew-adjoint
\(A\in\End(\R^N)\). If \(f,g\in\mathcal V\) induce the same metric, then
\[
f=Qg+b
\]
for one constant \(Q\in O(N)\) and one constant \(b\in\R^N\). Thus every convex neighborhood consisting of infinitesimally rigid immersions is a neighborhood of exact local rigidity.
\end{thm}

\begin{proof}
Set
\[
H=\frac{f+g}{2},\qquad v=f-g.
\]
Convexity gives \(H\in\mathcal V\). Since
\[
df=dH+\frac12dv,\qquad
dg=dH-\frac12dv,
\]
exact polarization gives
\[
\langle df(X),df(Y)\rangle-\langle dg(X),dg(Y)\rangle
 =
(L_Hv)(X,Y).
\]
Equal induced metrics imply \(L_Hv=0\), so
\[
f-g=a+\frac A2(f+g).
\]
Rearranging,
\[
\left(I-\frac A2\right)f
 =
a+\left(I+\frac A2\right)g.
\]
The map \(I-A/2\) is invertible. If
\[
\left(I-\frac A2\right)w=0,
\]
then taking the inner product with \(w\) gives
\[
\|w\|^2=\frac12\langle Aw,w\rangle=0.
\]
Applying the same argument to \(-A\) shows that \(I+A/2\) is also invertible. Define the Cayley transform
\[
Q=
\left(I-\frac A2\right)^{-1}
\left(I+\frac A2\right),
\qquad
b=
\left(I-\frac A2\right)^{-1}a.
\]
Both factors are polynomials in \(A\), so they commute. Since \(A^*=-A\),
\[
Q^*
 =
\left(I-\frac A2\right)
\left(I+\frac A2\right)^{-1}
 =
Q^{-1}.
\]
Thus \(Q\in O(N)\), and \(f=Qg+b\).
\end{proof}

\begin{thm}[Raw saturation, compact persistence, and marked-point genericity]\label{thm:jet-topology}
The following three assertions hold.

\begin{enumerate}
\item Let \(n\geq1\), \(r\geq0\), \(N=n+r\), and \(k\geq1\). Recall that
\[
{\MMonge}_{n,r}^k
\]
is the vector space of \(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying \(F(0)=dF(0)=0\). If
\[
\mathcal U\subset{\MMonge}_{n,r}^k
\]
is nonempty and real Zariski-open, let \(\Sat(\mathcal U)\) consist of raw immersion jets for which some Euclidean target normalization and source reparametrization give a Monge jet in \(\mathcal U\). Then \(\Sat(\mathcal U)\) is independent of the normalization and is ordinary Euclidean open and dense in
\[
J^k_{\mathrm{imm}}(\R^n,\R^N).
\]
Two normalized jets differ by the residual \(O(n)\times O(r)\)-action
\[
F_2(y)=BF_1(A^{-1}y).
\]
After lifting open dense loci of different jet orders to their common maximum order, their intersection remains open and dense. For manifold immersion jets, the raw saturation is open in the total immersion-jet bundle because local normalization varies continuously with the base point and the raw jet, and it is dense in every fiber.

\item Let \(\mathcal O\subset J^k_{\mathrm{imm}}(M,\R^N)\) be open and assume that every smooth \(F\) on a connected coordinate ball whose \(k\)-jets lie in \(\mathcal O\) has only ambient-Killing infinitesimal bendings. If
\[
j_p^kf\in\mathcal O,
\]
then there are a connected coordinate ball \(U\ni p\), with compact closure in the domain of \(f\), and \(\epsilon>0\) such that
\[
\mathcal V
 =
\left\{
F:
\|F-f\|_{C^k(\overline U)}<\epsilon
\right\}
\]
is convex and open in both the \(C^k\) and compact-domain \(C^\infty\) topologies. Every \(F\in\mathcal V\) is an immersion and satisfies
\[
j_x^kF\in\mathcal O
\]
on \(\overline U\). Equal-metric maps \(F,G\in\mathcal V\) differ by one constant Euclidean motion.

\item Let \(B\ni x_0\) be a coordinate ball with compact closure in one chart, put
\[
\mathcal E=C^\infty(\overline B,\R^N),
\]
and let \(\mathcal I\subset\mathcal E\) be the open set of immersions on \(\overline B\). If
\[
\mathcal O_{x_0}
 =
\mathcal O\cap J^k_{x_0,\mathrm{imm}}(M,\R^N)
\]
is dense in its immersion-jet fiber, then
\[
\mathcal G
 =
\{f\in\mathcal I:j_{x_0}^kf\in\mathcal O_{x_0}\}
\]
is \(C^\infty\)-open and dense in \(\mathcal I\). Under the infinitesimal-rigidity hypothesis in part \(2\), every \(f\in\mathcal G\) has an exactly locally rigid pointed germ at \(x_0\).
\end{enumerate}
\end{thm}

\begin{proof}
For part \(1\), a real Zariski-open set is Euclidean open. Its complement is a proper real algebraic set, which has empty Euclidean interior because a real polynomial vanishing on a ball is the zero polynomial. Thus \(\mathcal U\) is Euclidean dense.

Fix a raw immersion jet \(j_0^kf\). Translate its value to the origin and let
\[
T=df_0(\R^n).
\]
Choose \(Q\in O(N)\) with
\[
Q(T)=\R^n\oplus\{0\}.
\]
If \(\pi\) is the first projection, set
\[
u=\pi\circ Q\circ f.
\]
The derivative \(du_0\) is invertible. The finite-order inverse rule gives the source coordinate \(y=u(x)\), and
\[
Q\circ f\circ u^{-1}(y)=(y,F(y))
\]
for a unique Monge \(k\)-jet \(F\).

If \(Q_1,Q_2\) are two choices, then
\[
Q_2Q_1^{-1}=A\oplus B,\qquad
A\in O(n),\quad B\in O(r),
\]
and comparison of the first-coordinate reparametrizations gives
\[
F_2(y)=BF_1(A^{-1}y).
\]
Conversely, every such residual transformation comes from changing tangent and normal orthonormal frames. Hence membership is determined by
\[
\mathcal U_{\mathrm{res}}
 =
\bigcup_{(A,B)\in O(n)\times O(r)}(A,B)\mathcal U,
\]
which is open and dense.

Near a fixed raw jet in the total manifold immersion-jet bundle, choose local source coordinates. The base point, the raw jet, and its tangent plane then vary smoothly. A local section of
\[
O(N)\longrightarrow\Gr(n,N)
\]
selects \(Q\) smoothly, and the inverse jet depends smoothly on the jet of \(u\). The local normalization map therefore varies continuously with both the base point and the raw jet. The saturated set is locally the inverse image of \(\mathcal U_{\mathrm{res}}\), which proves openness in the total bundle.

For fiberwise density, normalize a raw jet using \(Q,u,F\), choose
\[
F_m\in\mathcal U_{\mathrm{res}},\qquad F_m\to F,
\]
and define
\[
f_m(x)=f(0)+Q^{-1}(u(x),F_m(u(x)))
\]
at the level of \(k\)-jets. Then \(f_m\to f\), each \(f_m\) remains an immersion jet, and normalization gives \(F_m\). Thus the saturation is dense.

Jet truncation is a surjective open linear projection in jet coordinates. The inverse image of an open dense set under such a projection is open and dense. Lifting two loci to the maximum order and intersecting them therefore preserves open density. Source-coordinate charts transfer the result to manifold jet fibers.

For part \(2\), continuity of the jet section makes
\[
\{x:j_x^kf\in\mathcal O\}
\]
an open neighborhood of \(p\). Choose a connected coordinate ball \(U\) whose compact closure lies in this set and in the domain of \(f\). The compact set
\[
\{j_x^kf:x\in\overline U\}
\]
has positive distance, in a fixed bundle metric, from the complement of \(\mathcal O\). Continuity of
\[
F\longmapsto j^kF
\]
from the \(C^k\)-norm to the uniform jet norm gives \(\epsilon>0\) such that every \(F\in\mathcal V\) has all \(k\)-jets in \(\mathcal O\). Since \(\mathcal O\) lies in the immersion-jet bundle, every such \(F\) is an immersion.

The set \(\mathcal V\) is a convex \(C^k\)-open ball. On smooth maps over \(\overline U\), the single strict \(C^k\)-inequality is also \(C^\infty\)-open because the Fréchet topology contains the \(C^k\)-seminorm. Every midpoint of two maps in \(\mathcal V\) remains in \(\mathcal V\) and is infinitesimally rigid. Theorem~\ref{thm:midpoint} gives exact congruence by one constant Euclidean motion.

For part \(3\), the evaluation map
\[
\operatorname{ev}_{x_0}^k
 \colon
\mathcal E\to J^k_{x_0}(M,\R^N)
\]
is continuous and linear. Choose source coordinates \(y\) centered at \(x_0\) and a cutoff \(\chi\) supported in \(B\) and equal to one near \(x_0\). If a jet \(\xi\) has coefficients \(\xi_\alpha\), define
\[
R(\xi)(y)
 =
\chi(y)\sum_{|\alpha|\leq k}
\xi_\alpha\frac{y^\alpha}{\alpha!}.
\]
Then
\[
\operatorname{ev}_{x_0}^k\circ R=\id,
\]
and \(R\) is continuous into the \(C^\infty\) topology.

Openness of \(\mathcal G\) follows from continuity. For density, fix \(f\in\mathcal I\) and a neighborhood \(\mathcal A\) of \(f\) in \(\mathcal I\). Compactness of \(\overline B\) gives a positive uniform lower singular-value bound for \(df\), so \(\mathcal I\) is \(C^1\)-open. Shrink to a neighborhood
\[
\mathcal A'\subset\mathcal A\cap\mathcal I
\]
in \(\mathcal E\). Choose
\[
\zeta\in\mathcal O_{x_0}
\]
arbitrarily close to \(j_{x_0}^kf\), set
\[
\delta=\zeta-j_{x_0}^kf,\qquad
g=f+R(\delta),
\]
and choose \(\zeta\) close enough that \(g\in\mathcal A'\). Then
\[
j_{x_0}^kg=\zeta,
\]
so \(g\in\mathcal A\cap\mathcal G\). Part \(2\) supplies the exact pointed-germ conclusion.
\end{proof}

\begin{prop}[Codimension-zero rigidity]\label{prop:codim-zero}
Let \(M\) be a smooth \(n\)-manifold, let \(x_0\in M\), and let \(f,g\) be smooth germs at \(x_0\) of immersions into \(\R^n\). If \(f\) and \(g\) induce the same metric as germs, then there are a connected neighborhood \(U\ni x_0\), a constant \(Q\in O(n)\), and a constant \(b\in\R^n\) such that
\[
g=Qf+b
\]
on \(U\). Thus every codimension-zero immersion germ is exactly locally rigid. In particular, this holds when \(n=N=2\).
\end{prop}

\begin{proof}
Shrink to a connected neighborhood \(U\) on which \(f\) is a diffeomorphism onto a connected open set \(\Omega\subset\R^n\). Define
\[
\Phi=g\circ f^{-1}.
\]
Equality of the induced metrics gives
\[
\langle D\Phi_yu,D\Phi_yw\rangle=\langle u,w\rangle,
\]
so
\[
Q(y):=D\Phi_y\in O(n).
\]
Let \(e_1,\ldots,e_n\) be the standard basis, set
\[
q_j(y)=Q(y)e_j=\partial_j\Phi(y),
\]
and define
\[
C_{ijk}=\langle\partial_iq_j,q_k\rangle.
\]
Differentiating \(\langle q_j,q_k\rangle=\delta_{jk}\) gives
\[
C_{ijk}=-C_{ikj}.
\]
Equality of mixed partials gives
\[
C_{ijk}=C_{jik}.
\]
Combining these symmetries,
\[
C_{ijk}
=C_{jik}
=-C_{jki}
=-C_{kji}
=C_{kij}
=C_{ikj}
=-C_{ijk}.
\]
Hence \(C_{ijk}=0\). Since the \(q_k\) form an orthonormal basis,
\[
\partial_iq_j=0.
\]
Thus \(Q(y)=Q_0\) is constant on \(\Omega\). The derivative of
\[
\Phi(y)-Q_0y
\]
vanishes, so connectedness gives a constant \(b\) with
\[
\Phi(y)=Q_0y+b.
\]
Composing with \(f\) proves the result.
\end{proof}

\section{Assembly and the main theorem}\label{sec:assembly}

This section separately lifts and saturates the two normalized finite-jet loci, then intersects their raw invariant saturations, and proves Theorem~\ref{thm:main}.

\begin{proof}[Proof of Theorem~\ref{thm:main}]
Put
\[
r=N-n,\qquad
C=p-N.
\]
Then
\[
r=p-n-C=\frac{n(n-1)}2-C.
\]
The dimensional hypothesis gives \(C\geq1\).

Assume first that \(r\geq1\). Theorem~\ref{thm:transverse-history} gives an order \(k_A\) and a nonempty real Zariski-open normalized Monge locus
\[
\mathcal A_{\mathrm{lin}}\subset{\MMonge}_{n,r}^{k_A}.
\]
Membership at every point forces the associated tensor of each infinitesimal bending to satisfy
\[
\beta=a\circ h
\]
for a unique smooth normal endomorphism \(a\).

Theorem~\ref{thm:same-span-elimination} gives an order \(k_B\) and a nonempty real Zariski-open normalized Monge locus
\[
\mathcal A_{\mathrm{ss}}\subset{\MMonge}_{n,r}^{k_B}.
\]
It has surjective second fundamental form and forces every same-span state to satisfy
\[
s=a+a^*=0,\qquad c=0.
\]

Let
\[
K=\max\{k_A,k_B\}.
\]
Pull \(\mathcal A_{\mathrm{lin}}\) back to order \(K\) and take its raw coordinate and Euclidean saturation \(\mathcal O_A\). Separately, pull \(\mathcal A_{\mathrm{ss}}\) back to order \(K\) and take its raw coordinate and Euclidean saturation \(\mathcal O_B\). Each pullback remains nonempty and real Zariski-open. Define
\[
\mathcal O_{n,N}(M)=\mathcal O_A\cap\mathcal O_B.
\]
Thus \(\mathcal O_{n,N}(M)\) is the intersection of two separately formed raw saturations, not the saturation of the normalized intersection. By Theorem~\ref{thm:jet-topology}, part \(1\), it is natural under coordinate changes and Euclidean motions, open in the total raw immersion-jet bundle, and dense in every fiber. The construction asserts no Zariski-openness for either saturation or their intersection.

Let \(W\) be a connected coordinate ball and suppose that
\[
j_x^Kf\in\mathcal O_{n,N}(M)
\]
for every \(x\in W\). Let \(v\) be an infinitesimal bending with associated pair
\[
(\beta,\varepsilon),
\]
and define the metric-connection variation by
\[
b_X\eta=\varepsilon(X,\eta).
\]
Membership in \(\mathcal O_A\) at every point gives
\[
\beta=a\circ h
\]
for a unique smooth normal endomorphism \(a\). Put
\[
s=a+a^*,\qquad c=Da+b.
\]
Proposition~\ref{prop:same-span} shows that \((s,c)\) satisfies
\eqref{eq:ss-G}--\eqref{eq:ss-R}. The relevant raw \(\mathcal O_B\) good-jet condition holds at every point of \(W\); in particular, \(h\) is fiberwise surjective. The smooth conclusion of Theorem~\ref{thm:same-span-elimination} therefore gives
\[
s=0,\qquad c=0.
\]
Proposition~\ref{prop:skew-triviality} now shows that \(v\) is the restriction of an ambient Killing field. Since a coordinate ball is simply connected, the reconstructed skew map and translation are single constants on all of \(W\). This proves part \(2\) in positive codimension.

Now suppose \(r=0\), so \(N=n\). Set
\[
K=2,\qquad
\mathcal O_{n,n}(M)=J^2_{\mathrm{imm}}(M,\R^n).
\]
Let \(v\) be an infinitesimal bending on a connected coordinate ball \(W\). Near each point, use \(y=f\) as coordinates and write
\[
w=v\circ f^{-1}.
\]
The bending equation becomes the Euclidean Killing equation
\[
K_{ij}:=\partial_iw_j+\partial_jw_i=0.
\]
Commutativity of mixed partials gives
\[
2\partial_i\partial_jw_k
 =
\partial_iK_{jk}
+\partial_jK_{ik}
-\partial_kK_{ij}
=0.
\]
Thus
\[
w(y)=Ay+b
\]
locally, with \(A\) constant and skew-adjoint.

These local pairs patch. On an overlap,
\[
(A-A')f+(b-b')=0.
\]
The image of a smaller overlap contains a nonempty open subset of \(\R^n\), and an affine map vanishing there has zero linear and constant parts. Hence the local pair is locally constant and, by connectedness, constant on \(W\). Proposition~\ref{prop:codim-zero} gives exact rigidity of every codimension-zero germ.

In either codimension, \(\mathcal O_{n,N}(M)\) is open, dense in the marked fiber, and has the finite-jet infinitesimal-rigidity property. Apply parts \(2\) and \(3\) of Theorem~\ref{thm:jet-topology}. They show that
\[
\mathcal G
 =
\{f\in\mathcal I:j_{x_0}^Kf\in\mathcal O_{n,N}(M)\}
\]
is \(C^\infty\)-open and dense, and they supply a smaller connected coordinate ball and a convex \(C^\infty\)-open neighborhood. The midpoint polarization and Cayley transform of Theorem~\ref{thm:midpoint} give exact equal-metric uniqueness modulo one constant Euclidean motion.

When \(n=2\), the critical value is \(p=3\), so the only integer \(N\) with
\[
2\leq N<3
\]
is \(N=2\), which is the codimension-zero case.

Every step fixes one marked point, shrinks to a source neighborhood, and works in a neighborhood of one immersion in function space. No step compares arbitrary distant points of the quotient smooth-map space \(C^\infty(V,\mathbb R^q)/\operatorname{Is}(q)\). The local injectivity conclusion therefore does not imply Gromov's stronger assertion of injectivity on an open dense subset of that quotient \cite[p.~132]{Gro85}.
\end{proof}

\begin{thebibliography}{99}

\bibitem[BBG83]{BBG83}
E.~Berger, R.~Bryant, and P.~Griffiths,
\emph{The Gauss equations and rigidity of isometric embeddings},
Duke Math. J. \textbf{50} (1983), no.~3, 803--892,
\href{https://doi.org/10.1215/S0012-7094-83-05039-1}{doi:10.1215/S0012-7094-83-05039-1}.

\bibitem[CS24]{CS24}
Y.~Cid-Ruiz and I.~Smirnov,
\emph{Effective generic freeness and applications to local cohomology},
J. London Math. Soc. \textbf{110} (2024), no.~4, e12995,
\href{https://doi.org/10.1112/jlms.12995}{doi:10.1112/jlms.12995};
arXiv:2302.08196.

\bibitem[DJ21]{DJ21}
M.~Dajczer and M.~I. Jimenez,
\emph{Infinitesimal variations of submanifolds},
Bull. Braz. Math. Soc. (N.S.) \textbf{52} (2021), no.~3, 573--589,
\href{https://doi.org/10.1007/s00574-020-00220-x}{doi:10.1007/s00574-020-00220-x};
arXiv:1911.01863.

\bibitem[Gro85]{Gro85}
M.~Gromov,
\emph{Isometric immersions of Riemannian manifolds},
in \emph{\'Elie Cartan et les math\'ematiques d'aujourd'hui--Lyon, 25--29 juin 1984},
Ast\'erisque, no.~S131 (1985), 129--133,
Soci\'et\'e Math\'ematique de France,
\url{https://www.numdam.org/article/AST_1985__S131__129_0.pdf}.

\end{thebibliography}

\end{document}

===== END main.tex =====


===== BEGIN REVISION_LOG.md (tail) =====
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
- Retained the neutral author, affiliation, and email place
… (truncated)

===== END REVISION_LOG.md (tail) =====


===== BEGIN TRIGGER =====
MODE: gap-fill

--- gap_fill (the whole-document verifier said the paper is NOT self-contained; below is the verifier's feedback, the main agent's guidance, and the VERIFIED statements/proofs of the facts the main agent chose to add. INCORPORATE them: prove the missing lemmas into the paper — inline where natural, or as new labelled results — so the development becomes self-contained. Adapt to the paper's notation; keep existing \label targets valid; never emit a fact id or a fabricated citation. Emit your changes as a PATCH of find/replace edits per the output contract — an insertion is a find/replace whose replacement re-includes the anchor.
HOW MUCH TO WRITE OUT (this is what decides whether the paper passes the whole-paper verifier). The verifier accepts a step only if it is (a) derived in the paper, (b) backed by a precise citation to a confirmed reference, or (c) so routine that a mathematics undergraduate could fill it unaided (the whole-paper verifier's own bar). It REJECTS — as a must-fix gap — any LOAD-BEARING, non-obvious step that is asserted or waved away with a summarizing phrase ('by the same argument', 'a high-level appeal to the ... computation', 'analogously', 'similarly', 'it follows that') IN PLACE OF the actual derivation. The supplied proofs below are already verified and correct, so for every such load-bearing step WRITE OUT the derivation they give you (the specific computation, inequality, construction, base case, induction step, or combinatorial check) — or cite a confirmed reference for it. You MAY still abbreviate a genuinely routine step; the rule is not 'never compress', it is 'never compress a load-bearing non-routine step into a phrase the verifier cannot check'. ---
VERIFIER FEEDBACK (why the whole-document verifier judged the paper not self-contained / wrong — close these gaps):
The whole-paper verifier reports exactly five remaining must-fix gaps:
(1) Theorem 3.1, uniform Hilbert assertion: the eventual polynomial, its growth controlled by projective-support dimension, and eventual vanishing for empty support currently invoke uncited Hilbert--Serre.
(2) Proposition 3.3: the general normal-scheme proof invokes uncited Depth Lemma, S2, height-one DVR, and reflexive intersection machinery.
(3) Theorem 4.2, Step 3: the incidence dimension bound invokes uncited constant-rank and fiber-dimension results.
(4) Theorem 5.1, generic spanning: closedness of the incidence image invokes the uncited proper-mapping theorem.
(5) Theorem 5.2, Step 1: eventual injectivity invokes uncited Nakayama and projective-support/irrelevant-ideal machinery.
The verifier otherwise found the differential-geometric chain and both finite-jet mechanisms coherent.

PUBLISHED CITATIONS AVAILABLE (each is a real reference the development's facts already cite, with what it establishes). For a STANDARD / already-published supporting result the verifier flagged, CITE the matching reference by its key (add a \bibitem if missing) with the precise theorem/def it gives — do NOT re-prove it. Only genuinely NOVEL central results need a full in-paper proof:
[BBG83] The Gauss equations and rigidity of isometric embeddings
    establishes: Main Theorem (i)–(ii), Theorem A, Corollary (3.13), and definition (3.24), pp. 804 and 835–842
[CS24] Effective generic freeness and applications to local cohomology (arXiv:2302.08196)
    establishes: Generic Freeness Lemma: for a Noetherian domain A, a finite-type A-algebra B, and a finite B-module M, some nonzero localization of M is free over the corresponding localization of A.
    establishes: Generic Freeness Lemma for finite modules over finite-type algebras over a Noetherian domain.
[DJ20] Infinitesimal variations of submanifolds (arXiv:1911.01863)
    establishes: equation (5), Proposition 2, equations (9)--(11), and Theorem 6
    establishes: Proposition 5: characterization of trivial infinitesimal bendings by associated pairs (u composed with h, -Du).

FACTS TO ADD (the main agent selected these NOVEL results to prove in full; their VERIFIED statements+proofs follow — prove them into the paper, inline where natural or as new labelled results, adapting to the paper's notation):
[source_fact: 5b1bdde823aef6ad]
predecessors (DAG): 442fb933624bd538, 05c8cf7de3038a1d, cc43163824c377fb, 7f6a211d3315ae3b, 46dafb510242359c

## statement
Let A_par be an integral finitely generated complex algebra, let T be a complex vector space of dimension n>=1, put S=Sym(T) with its standard grading and R=A_par tensor_C S, and let u:F->G be a degree-zero homogeneous R-linear map between finite graded free R-modules (arbitrary fixed grading shifts are allowed). Put Q=coker(u). There exist a nonzero a in A_par and integers q_0,e>=0 with the following properties. For every prime p in Spec(A_par[a^{-1}]), with residue field k(p), write S_p=k(p) tensor_C S, u_p=u tensor_A_par k(p), Q(p)=coker(u_p), P(p)=ker(u_p), and X_p=Proj(S_p).

(1) The number dim_{k(p)} Q(p)_q is independent of p for every integer q. In particular there is one polynomial HP_Q in Q[q] such that dim Q(p)_q=HP_Q(q) for every p and every q>=q_0.

(2) For every p and q>=q_0, the canonical map Q(p)_q -> H^0(X_p, tilde(Q(p))(q)) is an isomorphism, and H^i(X_p,tilde(Q(p))(q))=0 for every i>0.

(3) If tilde(Q(p)) is nonzero, its support dimension d is independent of p and deg(HP_Q)=d. There is a constant B, independent of p, such that dim Q(p)_q <= B(q+1)^d for every p and q>=0, and sum_{0<=j<=L_0} dim Q(p)_j = O((L_0+1)^(d+1)) with a constant independent of p. If the projective support is empty, then Q(p)_q=0 for every p and every q>=q_0, so the cumulative dimensions are uniformly bounded.

(4) After possibly increasing e, P(p) is generated as a graded S_p-module by homogeneous elements of degrees at most e for every p, these generators are specializations of one finite list over A_par[a^{-1}], and P(p)_e generates the sheaf tilde(P(p)) on X_p.

For the universal BBG map of Facts 7f6a211d3315ae3b and 46dafb510242359c, take A_par=C[W tensor Sym^2(T^*)], R=A_par tensor Sym(T), and
u=F_BBG:K^* tensor R -> W^* tensor R(2).
Its degree-q fiber at H is Phi_H^(q), and Q(H)_q=coker(Phi_H^(q)). After one further nonzero localization inside the BBG-general locus, if r=dim W=n(n-1)/2-C>=1 with C>=1, then d=n-C-2 for 1<=C<=n-2, giving the uniform bounds O(q^(n-C-2)) per degree and O(q^(n-C-1)) cumulatively; for C>=n-1 the projective support is empty and the cokernels vanish in all uniformly sufficiently high degrees. Clause (4) supplies the uniform single-degree kernel-sheaf generation used in Fact 46dafb510242359c.

## proof
Write k=Frac(A_par), choose homogeneous bases of F and G, and fix a degree-compatible monomial order on each free module over k tensor_C S. Let N_k be the image of u_k. We first construct finite algebraic certificates over k and then spread those certificates over one localization.

Step 1: a monic Groebner basis that survives every specialization. Apply the homogeneous Buchberger procedure to the finitely many columns of u_k. It terminates because a strictly increasing chain of monomial submodules stabilizes: a monomial submodule of a finite free module is a direct sum of monomial ideals, and Dickson's lemma says that every upward-closed subset of N^n has finitely many minimal elements. We obtain homogeneous vectors g_1,...,g_s in N_k. Retain the following finite data produced by the divisions:
(a) expressions of each g_i as a k tensor S-linear combination of the original columns;
(b) expressions of every original column as a combination of the g_i;
(c) for each critical pair of g_i and g_j with leading terms in the same free summand, an identity
S(g_i,g_j)=sum_l c_{ijl}g_l
in which every nonzero leading term of c_{ijl}g_l is strictly smaller than the canceled common leading term.
There are only finitely many coefficients in this data. Choose 0!=a_1 in A_par divisible by all their denominators and by all nonzero leading coefficients, and rescale each g_i so that its leading coefficient is one. All the displayed identities then hold over A_par[a_1^{-1}] tensor S.

For a prime p of this localization, specialization keeps every leading coefficient equal to one and hence keeps every leading module monomial unchanged. The specialized identities (a) and (b) show that the specialized g_i generate im(u_p), while (c) shows that every specialized critical pair reduces to zero. We include the Buchberger implication. If a nonzero element z of the generated module had leading term not divisible by any LT(g_i), choose a representation z=sum h_i g_i for which the largest module monomial among the LT(h_i g_i) is minimal. That largest monomial must cancel, because it is larger than LT(z). Two summands causing the cancellation have a combination which is a monomial multiple of a critical pair. Replacing that combination by the right side of (c) strictly lowers the largest monomial, contradicting the choice of representation. Thus the specialized g_i are a Groebner basis.

Division by a monic Groebner basis works over the coefficient ring A_par[a_1^{-1}] itself: at every step the leading coefficient one is subtracted without division in the coefficient ring. Existence of a remainder follows from well-ordering of module monomials. Uniqueness follows because the difference of two remainders would lie in N_k after extension to k and have no term divisible by any LT(g_i), contradicting the leading-term property. Consequently the module monomials not lying in the fixed monomial module
L=<LT(g_1),...,LT(g_s)>
form an A_par[a_1^{-1}]-basis of Q localized at a_1, and their specializations form a k(p)-basis of Q(p). In each degree q the number h(q) of these standard module monomials is therefore independent of p. This proves the first sentence of (1), including nonclosed primes.

Step 2: simultaneous syzygies and a fixed fiberwise exact free resolution. The same finite-certificate argument applies to syzygies. Augment each Buchberger reduction by its representation vector in the free module on the current generators. A critical-pair reduction to zero gives a syzygy whose leading term is the larger of the two representation terms in the induced Schreyer order. If z is any syzygy, cancellation of the largest term in its image produces one of these critical pairs; subtracting the corresponding monomial multiple of the recorded syzygy strictly lowers LT(z). Well-ordering then proves that the recorded syzygies form a Groebner basis of the whole syzygy module. In particular, applying this to the original columns of u gives a finite homogeneous Groebner basis of ker(u_k).

Iterate this construction on the successive syzygy modules. The pair-by-pair Schreyer construction is finite: at homological degree i its basis labels are strictly increasing (i+1)-tuples of labels from the preceding finite Groebner list, because the leading position of a critical syzygy is the earlier position and the new partner is appended; no tuple can have length exceeding the finite number of initial labels. Thus it gives a finite homogeneous free resolution C_bullet(k) of Q_k, and separately a finite homogeneous generating list for ker(u_k). The proof of exactness at every stage is the leading-term descent in the preceding paragraph.

Only finitely many coefficients, denominators, leading coefficients, and reduction identities occur in this entire finite construction. Enlarge a_1 to one nonzero a in A_par so that all of them lie in A_par[a^{-1}] and all leading coefficients are one. The same leading-term descent, now after specialization to any k(p), proves that C_bullet(p) is an exact homogeneous free resolution of Q(p), with one fixed finite list of grading shifts, and that the specialized kernel list is exactly P(p)=ker(u_p), not merely a submodule of it. Let e dominate the degrees in this kernel list.

If p_1,...,p_t are the specialized kernel generators and deg(p_j)=d_j<=e, then P(p)_e generates tilde(P(p)). Indeed, on the standard projective open D_+(x_i), the sheaf section represented by p_j/x_i^{d_j} is also represented by x_i^{e-d_j}p_j/x_i^e, whose numerator belongs to P(p)_e. These sections generate because the p_j generate P(p). This proves (4).

Step 3: an explicit uniform sheaf/global-section degree. Write every term of the fixed resolution as
C_i(p)=direct_sum_nu S_p(-b_{i,nu}),
where the integers b_{i,nu} do not depend on p. Increase q_0 so that q_0>=0 and q_0>=b_{i,nu} for every summand.

We compute the needed projective cohomology directly. On X_p=P^{n-1}_{k(p)}, use the standard cover D_+(x_1),...,D_+(x_n). The degree-m Cech complex for O(m) decomposes as a direct sum indexed by Laurent monomials x^alpha with sum alpha_i=m. Such a monomial occurs in the component indexed by a subset I exactly when I contains every index j with alpha_j<0. If m>=0, not all alpha_j can be negative. Hence the subsets containing the negative-index set form a simplex with at least one cone vertex. Its augmented cochain complex is exact. When every alpha_j>=0, the augmentation contributes exactly the ordinary monomial x^alpha in (S_p)_m. Therefore, for m>=0,
H^0(X_p,O(m))=(S_p)_m and H^i(X_p,O(m))=0 for all i>0.

For q>=q_0, every twist O(q-b_{i,nu}) in the sheafified resolution has nonnegative degree and is therefore acyclic by this Cech computation. Apply the Cech complex to the sheafified resolution. Computing first in the resolution direction gives the cohomology of tilde(Q(p))(q), because sheafification is localization and hence preserves exactness. Computing first in the Cech direction leaves the degree-q vector-space complex C_bullet(p)_q. That complex is exact except at its last cokernel Q(p)_q. Hence the canonical map
Q(p)_q -> H^0(X_p,tilde(Q(p))(q))
is an isomorphism and every higher cohomology group vanishes. This proves (2) without relative Serre vanishing or cohomology-and-base-change.

Step 4: the common polynomial and its degree. Exactness of the fixed specialized resolution gives, for every p and q,
h(q)=sum_i (-1)^i sum_nu dim_{k(p)}(S_p)_{q-b_{i,nu}},
where a negatively graded piece is zero. For q>=q_0,
dim(S_p)_{q-b}=binomial(n-1+q-b,n-1).
Thus the right side is one polynomial HP_Q(q), independent of p. This completes (1).

We justify the relation between its degree and projective support. A finite graded module over S_p has a finite homogeneous prime filtration: choose a homogeneous element whose annihilator is a homogeneous associated prime, insert the cyclic submodule it generates, and repeat on the Noetherian quotient. The factors are shifts of S_p/rho for homogeneous primes rho. If rho contains the irrelevant ideal, this factor contributes in only finitely many degrees and has empty projective support. Otherwise put delta=dim(S_p/rho). Since k(p) is infinite, homogeneous Noether normalization chooses delta degree-one elements y_1,...,y_delta whose images are algebraically independent and over whose polynomial ring k(p)[y_1,...,y_delta] the domain S_p/rho is finite. The inclusion of that polynomial ring gives a lower bound binomial(q+delta-1,delta-1) for the degree-q dimension. A finite homogeneous generating set over that polynomial ring gives an upper bound by a finite sum of shifted binomial polynomials of degree delta-1. Since the preceding paragraph already proves eventual polynomiality, the factor's polynomial has degree exactly delta-1 and positive leading coefficient. Additivity along the filtration shows that deg(HP_Q) is the maximum of delta-1 over primes in the projective support, namely d=dim Supp(tilde(Q(p))). It also shows that d is independent of p because HP_Q is common.

For d>=0, one fixed polynomial of degree d is bounded by B(q+1)^d after enlarging B, for q>=q_0. The common values h(q) in the finitely many degrees 0<=q<q_0 allow B to be enlarged once more, proving the bound for every q>=0. Summing gives a constant B' with sum_{0<=j<=L_0}h(j)<=B'(L_0+1)^{d+1}. If the projective support is empty, (2) gives Q(p)_q=H^0(X_p,0)=0 for all q>=q_0, uniformly. This proves (3).

Step 5: BBG specialization, with the realization quantifier made explicit. Let A_par=C[S_0], where S_0=W tensor Sym^2(T^*). The universal quadratic form gives the homogeneous map F_BBG in the statement; by R(2)_q=Sym^{q+2}(T), its degree-q fiber is Phi_H^(q), so Q(H)_q=coker(Phi_H^(q)).

Let Sigma be the proper complex algebraic exceptional set in Fact cc43163824c377fb. Choose a nonzero polynomial b in its vanishing ideal. Replace a by ab. Since A_par is a domain, ab is nonzero and D(ab) is a nonempty principal open contained in S_0 minus Sigma. The real vector space of real W-valued quadratic forms is Zariski dense in its complexification S_0: a complex polynomial vanishing on all real points is zero, by induction on the number of real coordinates. Therefore D(ab) contains a real closed point H_0.

Realize H_0 geometrically as follows. Identify neighborhoods of zero in the real forms of T and W with Euclidean vector spaces, and define the Monge immersion
f(x)=(x,(1/2)H_0(x,x))
from a neighborhood of zero in T_R to T_R direct_sum W_R. At zero, df is the inclusion of T_R, the normal space is W_R, and the normal component of the second derivative is H_0. Thus H_0 is the second fundamental form at zero of f for its induced Riemannian metric. Its complexification lies outside Sigma.

Facts 05c8cf7de3038a1d and cc43163824c377fb now apply at this one realizable point H_0. They give
dim Supp(tilde(Q(H_0)))=max{-1,r-1-(n-1)(n-2)/2}.
No assertion about arbitrary nonreal H is imported from those facts. Instead, Step 4 says that every prime of D(ab) has the same Hilbert polynomial as H_0, and Step 4 proves internally that the degree of that polynomial is the projective support dimension, with the zero polynomial equivalent to empty projective support. Hence the displayed support dimension propagates from H_0 to every prime of D(ab).

If r=n(n-1)/2-C, the propagated dimension is max{-1,n-C-2}. Clauses (1)-(3) give the per-degree, cumulative, and empty-support conclusions in the statement, making the uniform assertion of Fact 7f6a211d3315ae3b self-contained. Finally, Step 2 says that the localized universal kernel specializes to ker(Phi_H), and supplies one degree e whose fiber piece generates its sheaf. This is the uniform specialization and generation assertion used in Fact 46dafb510242359c. No relative Serre theorem, cohomology-and-base-change theorem, or unproved Hilbert-polynomial constancy statement is used.

## intuition
A generic module Groebner basis can be made monic after inverting finitely many parameter functions. Its finite Buchberger and Schreyer certificates then survive every specialization, fixing all standard monomials and all resolution shifts. The standard Cech cover of projective space converts that fixed resolution into a uniform global-section threshold. One real Monge realization fixes the BBG support dimension, and the common Hilbert polynomial propagates it to the whole localization.

[source_fact: 978faa72037df509]
predecessors (DAG): (none)

## statement
Let X be a normal integral Noetherian scheme, let E and F be finite-rank locally free O_X-modules, and let phi:E->F be an O_X-linear morphism. Then K:=ker(phi) is reflexive. If Z is a closed subset of X of codimension at least two, U:=X\Z, and j:U->X is the inclusion, then the natural map K->j_*(K|_U) is an isomorphism. Consequently: (i) for two such kernels K_1 and K_2, every isomorphism K_1|_U->K_2|_U extends uniquely to an isomorphism K_1->K_2; and (ii) if K_1 and K_2 are subsheaves of one locally free sheaf E and K_1|_U=K_2|_U as subsheaves of E|_U, then K_1=K_2 as subsheaves of E.

## proof
All claims are local except the extension assertions, so first work at a point x of X. Put A=O_{X,x}. Since X is normal and integral, A is a Noetherian normal local domain and satisfies Serre's condition S_2. Let I be the image of phi_x. There is an exact sequence 0 -> K_x -> E_x -> I -> 0. The module I is a submodule of the free A-module F_x, hence is torsion-free. Likewise K_x is torsion-free because it is a submodule of the free module E_x.

We show that K is S_2. If dim A is at least two, then depth(E_x)=depth(A) is at least two. If I is nonzero, choose a nonzero element a of the maximal ideal of A. Torsion-freeness of I makes multiplication by a injective on I, so depth(I) is at least one; if I=0 the same depth inequality is automatic. The depth lemma applied to 0 -> K_x -> E_x -> I -> 0 gives depth(K_x) at least min{depth(E_x),depth(I)+1}, hence at least two. If dim A=1, torsion-freeness of K_x gives depth(K_x) at least one; if dim A=0 there is no positive depth requirement. Thus depth(K_x) is at least min{2,dim A} for every x, so K is S_2.

For completeness, we justify the normal-scheme criterion now used. If M is a finite torsion-free S_2 module over a Noetherian normal domain A, the evaluation map M->M** is injective. At every prime of height at most one it is an isomorphism: at height zero this is linear algebra over the fraction field, while at height one the localization is a discrete valuation ring and every finite torsion-free module over it is free. Hence Q:=M**/M, if nonzero, is supported in height at least two. Choose an associated prime p of Q. Then depth(Q_p)=0, while S_2 gives depth(M_p)>=2 and torsion-freeness gives depth((M**)_p)>=1. The depth lemma applied to 0 -> M_p -> (M**)_p -> Q_p -> 0 would give depth(Q_p)>=min{depth(M_p)-1,depth((M**)_p}>=1, a contradiction. Therefore Q=0 and M is reflexive. Applying this to K proves the first assertion.

Now let j:U->X have complement of codimension at least two. We prove the required Hartogs property for a reflexive coherent sheaf R. On an affine open Spec(A), write R as the sheaf associated to a finite reflexive A-module M. A section over U is a rational section lying in M_p for every prime p belonging to U. Every prime of height at most one belongs to U. The preceding height-one description of a reflexive module gives M=intersection_{ht(p)<=1} M_p inside M tensor_A Frac(A): one inclusion is immediate; for the reverse, the quotient of the intersection by M would be supported in height at least two, and the same associated-prime depth argument just used rules it out. Thus sections over U extend uniquely, and R -> j_*(R|_U) is an isomorphism. Taking R=K proves the second assertion.

For (i), use K_a=j_*(K_a|_U) for a=1,2 and apply j_* to the given isomorphism on U. Applying the same construction to its inverse shows that the extension is an isomorphism. Uniqueness follows because two extensions have the same restriction to U and each K_a is identified with its pushforward from U.

For (ii), the common inclusion K_1|_U=K_2|_U -> E|_U has a unique extension into E, since K_a=j_*(K_a|_U) and E=j_*(E|_U). The two inclusions K_a->E are therefore the same extension under the canonical identification of K_1 and K_2 furnished by (i), so their images in E coincide. Hence K_1=K_2 as subsheaves of E.

## intuition
A kernel between vector bundles is a second syzygy: the image is torsion-free, so the depth lemma forces depth two for the kernel. On a normal scheme, torsion-free plus depth two is precisely what prevents information from being hidden on a codimension-two subset.

[source_fact: 46dafb510242359c]
predecessors (DAG): b38b20088526020d, cc43163824c377fb

## statement
Let T be a complex vector space of dimension n>=2, let W be a complex vector space of dimension r with 1<=r<n(n-1)/2 and a fixed nondegenerate symmetric bilinear form, and let K be the space of algebraic curvature tensors on T. For H in W tensor Sym^2(T^*) and q>=0, let Phi_H^(q):K^* tensor Sym^q(T)->W^* tensor Sym^(q+2)(T) be the degree-q BBG dual prolonged-Gauss map, using the fixed bilinear form to put the normal coefficient in W^*, and put P_H^(q)=ker(Phi_H^(q)). Let flat:W->W^* be the bilinear-form isomorphism and, for A in End(W^*), define A^*=flat^{-1} A flat in End(W). Then there exist an integer q_0>=0 and a nonempty Zariski-open dense subset U of W tensor Sym^2(T^*) such that, for every H in U and every B in W tensor Sym^2(T^*), the following are equivalent: (i) P_H^(q_0) is contained in P_B^(q_0); (ii) B=A^*H for a unique A in End(W^*). Equivalently, every direction B transverse to the End(W)-orbit of H is detected by failure of this one-sided kernel inclusion at the single uniform degree q_0.

## proof
Let S_0=W tensor Sym^2(T^*) be the affine parameter space, let A_0 be its integral Noetherian coordinate ring, and let R=A_0 tensor Sym(T) with its standard grading. The universal quadratic form defines a homogeneous R-linear BBG map
F:K^* tensor R -> W^* tensor R(2).
Let P,I,Q be its kernel, image, and cokernel. By the generic freeness lemma, after localizing A_0 at one nonzero element f, the finite R-modules I and Q are flat over A_0,f. The two exact sequences involving P,I,Q then remain exact after specialization, so for every H in the principal open S_f the specialized module P tensor k(H) is exactly the graded kernel module of Phi_H, not merely a submodule of it.

Choose finitely many homogeneous generators of P_f and let q_0 dominate all their degrees. For every H in S_f, the degree-q_0 piece P_H^(q_0) generates the associated kernel sheaf ker(Phi_H) on X=Proj(Sym T). Indeed, on a standard open where a linear coordinate ell is invertible, a homogeneous generator p of degree d<=q_0 is represented after twisting by the degree-q_0 element ell^(q_0-d)p. Intersect S_f with the BBG-general locus from fact cc43163824c377fb and call the resulting nonempty dense open U. Since r<n(n-1)/2, every H in U has coker(Phi_H) supported in codimension at least two.

Fix H in U and let B be arbitrary. Suppose P_H^(q_0) is contained in P_B^(q_0). Every element of P_B^(q_0) is a global section of ker(Phi_B)(q_0), regardless of whether the degree-q_0 sections generate that latter sheaf. Therefore the evaluation image of P_H^(q_0) is contained in ker(Phi_B). The former evaluation image is all of ker(Phi_H), by the preceding uniform-generation argument. Hence
ker(Phi_H) is contained in ker(Phi_B)
as subsheaves of K^* tensor O_X.

Fact b38b20088526020d now applies to the reference map Phi_H: its cokernel support has codimension at least two, and no genericity or cokernel condition is required for Phi_B. It yields a unique constant A in End(W^*) with Phi_B=A Phi_H and B=A^*H. This proves (i) implies (ii).

Conversely, if B=A^*H, equivariance of the BBG dual Gauss construction gives Phi_B^(q)=A composed with Phi_H^(q) for every q. Thus every vector killed by Phi_H^(q) is killed by Phi_B^(q), so P_H^(q) is contained in P_B^(q) for every q, in particular at q=q_0. Uniqueness of A follows either from fact b38b20088526020d or from generic surjectivity of Phi_H away from its codimension-two cokernel support.

## intuition
After shrinking the parameter space once, a single graded kernel piece generates the entire reference kernel sheaf. Inclusion of that one piece in another kernel therefore implies inclusion of the full sheaves. The verified one-sided Hartogs factorization then says the second Gauss map is obtained by a constant normal endomorphism, and polarization faithfulness recovers the second quadratic form. Thus transverse directions cannot hide beyond the uniform degree.

[source_fact: 490d61d9329ff7c7]
predecessors (DAG): 46dafb510242359c, b38b20088526020d

## statement
Let T_R be a real vector space of dimension n>=2, let W_R be a real vector space of dimension r with a positive-definite inner product, and assume 1<=r<n(n-1)/2. Let K_R be the space of real algebraic curvature tensors on T_R. For a real W_R-valued quadratic form H and q>=0, let Phi_H^(q):K_R^* tensor Sym^q(T_R)->W_R^* tensor Sym^(q+2)(T_R) be the real degree-q BBG dual prolonged-Gauss map, and put P_H^(q)=ker(Phi_H^(q)). For A in End(W_R^*), define A^*=flat^{-1} A flat in End(W_R), where flat is induced by the inner product. Then there exist an integer e>=0 and a nonempty real Zariski-open dense set U_R of W_R tensor Sym^2(T_R^*) with the following properties.

For each H in U_R there are finitely many real homogeneous elements p_1,...,p_m in P_H^(e), indeed a basis of P_H^(e), such that for every real D in W_R tensor Sym^2(T_R^*), simultaneous vanishing Phi_D^(e)(p_i)=0 for all i is equivalent to D=A^*H for a unique A in End(W_R^*). Put S_H={A^*H:A in End(W_R^*)}. For every D not in S_H and every q>=e, the restriction R_H,D^(q):=Phi_D^(q)|_{P_H^(q)} has
rank_R R_H,D^(q) >= dim_R Sym^(q-e)(T_R)=binomial(n+q-e-1,n-1).
The restricted map depends only on the class of D modulo S_H, so this bound is uniform over every nonzero projective transverse class [D] in P((W_R tensor Sym^2(T_R^*))/S_H).

These assertions have finite algebraic rank certificates. At degree e the linear evaluation map L_H:D->(Phi_D^(e)(p_1),...,Phi_D^(e)(p_m)) has kernel S_H; after choosing a complement to S_H, its full-column-rank maximal minors certify the first assertion. For q>=e, after choosing bases, the common vanishing of all binomial(n+q-e-1,n-1)-minors of R_H,D^(q) is exactly the failure of the displayed rank bound, and this determinantal locus is disjoint from the projective transverse space. On algebraic charts where the kernel spaces have chosen frames, these minors are polynomial in H and homogeneous polynomial in D. In particular the statement applies at r=n(n-1)/2-C for every integer C>=1 with r>=1.

## proof
Complexify T_R and W_R. Fact 46dafb510242359c supplies an integer e and a nonempty complex Zariski-open set U_C such that, for H in U_C and arbitrary complex D,
P_H^(e) contained in P_D^(e)
if and only if D=A^*H for a unique complex A in End(W^*). Replace U_C by its intersection with its complex conjugate. This is still nonempty because the complex parameter space is irreducible. The real points are Zariski dense in the complex parameter space, so the real locus U_R=U_C intersect (W_R tensor Sym^2(T_R^*)) is nonempty and real Zariski-open dense. Shrink it further, if necessary, to the constant-rank locus of Phi_H^(e); then the spaces P_H^(e) form an algebraic vector bundle of constant rank.

Fix real H in U_R and choose a real basis p_1,...,p_m of P_H^(e). If Phi_D^(e)(p_i)=0 for every i, then P_H^(e) is contained in P_D^(e). Fact 46dafb510242359c over the complexification gives D=A^*H for a unique complex A. Since D and H are real, conjugating gives D=conjugate(A)^*H; uniqueness implies A=conjugate(A), so A is real. Conversely, D=A^*H gives Phi_D^(q)=A Phi_H^(q) in every degree, hence it kills every p_i. This proves the finite witness assertion over the real numbers.

Now let D not belong to S_H. Some p_i must have v:=Phi_D^(e)(p_i) nonzero. Let q>=e. Because the BBG maps are homogeneous Sym(T_R)-module maps, for every s in Sym^(q-e)(T_R) one has s p_i in P_H^(q) and
Phi_D^(q)(s p_i)=s v.
The map s->s p_i is injective: p_i is a nonzero vector with polynomial components and Sym(T_R) is an integral domain. Likewise s->s v is injective, because a nonzero component of the vector-valued polynomial v remains nonzero after multiplication by a nonzero polynomial. Therefore the image of R_H,D^(q) contains a subspace isomorphic to Sym^(q-e)(T_R). This proves
rank R_H,D^(q)>=dim Sym^(q-e)(T_R)=binomial(n+q-e-1,n-1).
The bound is independent of D and q except through the displayed binomial.

If D is replaced by D+A^*H, then on P_H^(q)
Phi_{D+A^*H}^(q)=Phi_D^(q)+A Phi_H^(q)=Phi_D^(q).
Thus R_H,D^(q) depends only on the quotient class of D modulo S_H, and scaling D scales the restricted map without changing its rank. Hence the assertion is well defined and uniform on the projective quotient.

For the algebraic certificates, the map L_H is linear in D and its kernel is exactly S_H by the first part. The reference H has full normal span on U_R: otherwise every characteristic fiber would fail surjectivity, contradicting the codimension-at-least-two characteristic support built into fact 46dafb510242359c. Hence A->A^*H is injective and dim S_H=r^2. After choosing a complement, L_H has full column rank dim(W_R tensor Sym^2(T_R^*))-r^2, which is certified by its maximal minors.

For fixed q, R_H,D^(q) is a linear map between finite-dimensional spaces and its entries are linear in D once a basis of P_H^(q) is chosen. Rank below c_q:=binomial(n+q-e-1,n-1) is exactly the simultaneous vanishing of all c_q by c_q minors. The rank bound proves that these minors have no common zero at any nonzero projective transverse class. As H varies on a constant-rank algebraic chart, the kernels P_H^(q) admit algebraic frames; in such a frame the matrix entries, and hence the minors, are regular in H and homogeneous of degree c_q in D. Clearing a chart denominator gives ordinary polynomial minors without changing their nonvanishing locus on that chart. These are the stated finite determinantal equations for projective incidence.

## intuition
A single bounded-degree kernel element that a transverse direction fails to kill propagates to every higher degree by multiplication with arbitrary polynomials. Because the symmetric algebra has no zero divisors, these multiples remain linearly independent after applying the comparison Gauss map. This converts qualitative one-sided faithfulness into a sharp, uniform polynomial-rank lower bound and explicit determinantal witnesses.

[source_fact: ed5631bed4ae435c]
predecessors (DAG): (none)

## statement
Let k be a field, let B be an irreducible k-variety, let V→B be a vector bundle of rank m, and let T→B be a quasi-projective morphism of finite type whose every fiber has dimension at most h. Let E→T be a vector bundle and let a:T×_B V→E be a morphism over T that is affine-linear in the V-variable. Assume that at every t∈T the linear part L_t:V_{b(t)}→E_t has rank at least c. Let I={ (t,v)∈T×_B V:a(t,v)=0 }. If c>h, then the Zariski closure in V of the projection of I is a proper closed subset. More precisely, dim I≤dim B+h+m−c<dim V. This remains valid when T is a transverse open locus inside a projective history family: taking the closure of I along the omitted projective boundary cannot increase its dimension or make its projection dense.

## proof
For fixed t∈T, the fiber I_t is the solution set of the affine equation L_t(v)+a(t,0)=0 in the m-dimensional vector space V_{b(t)}. It is either empty or an affine translate of ker L_t, hence dim I_t≤m−rank L_t≤m−c. The fiber-dimension inequality for I→T gives dim I≤dim T+m−c. Since every fiber of T→B has dimension at most h, the same inequality gives dim T≤dim B+h. Therefore dim I≤dim B+h+m−c.

The vector-bundle total space V is irreducible of dimension dim B+m. If c>h, then dim I<dim V. By Chevalley's theorem the image of I in V is constructible, and the dimension of its Zariski closure is at most dim I. Hence that closure has dimension strictly smaller than dim V and is a proper closed subset.

No properness assumption on T→B is needed. In particular, suppose T is obtained from a projective history family by deleting a boundary, such as the locus where a transverse projective coordinate vanishes. The incidence I is still quasi-projective and of the dimension just proved. Its closure in any projective compactification has the same dimension as I: every irreducible component of a closure contains the corresponding component of I as a dense open subset. Thus boundary points arising in that closure cannot create a component of larger dimension. Equivalently, the constructible-image argument already bounds the closure of the projection directly. Therefore the omitted boundary cannot turn the bad projection into a dense subset of V.

[source_fact: 41b7336e80a21b52]
predecessors (DAG): (none)

## statement
Let T and W be complex vector spaces of dimensions n and r, put p=n(n+1)/2, and assume 1<=r<=p-n=n(n-1)/2. For a surjective linear map h:S^2(T)->W, let U_h be the r-dimensional subspace im(h^*:W^*->S^2(T^*)). Then the following are equivalent for a nonzero covector xi in T^*: (i) h(ker(xi),T) is not all of W; (ii) the projective subspace P(U_h) contains the Veronese point [xi^2]. Moreover, among all surjective h, the condition h(ker(xi),T)=W for every nonzero xi is a nonempty Zariski-open condition. Equivalently, a general r-dimensional subspace of S^2(T^*) is disjoint from the Veronese variety {[xi^2]:[xi] in P(T^*)}.

## proof
Because h is surjective, h^*:W^*->S^2(T^*) is injective and U_h has dimension r. Fix nonzero xi. If h(ker(xi),T) is a proper subspace of W, choose nonzero lambda in W^* annihilating it. The nonzero symmetric bilinear form b:=h^*(lambda)=lambda composed with h then satisfies b(v,w)=0 for every v in ker(xi) and w in T. Hence ker(xi) is contained in the kernel of the linear map v↦b(v,·). Since ker(xi) has codimension one, b has rank at most one. It is nonzero because h^* is injective, so symmetry implies b=c xi^2 for some nonzero scalar c. Thus [xi^2] belongs to P(U_h). Conversely, if h^*(lambda)=c xi^2 with lambda and c nonzero, then lambda annihilates h(ker(xi),T), so that image is proper. This proves the equivalence.

It remains to prove generic avoidance. Let V=S^2(T^*), so dim V=p, let X be the Veronese variety in P(V), and let Gr(r,V) be the Grassmannian of r-dimensional subspaces of V. The incidence variety I={(U,x) in Gr(r,V) times X : x belongs to P(U)} is closed. For fixed x in X, the set of U containing the line represented by x is Gr(r-1,V/<x>) and has dimension (r-1)(p-r). Therefore dim I=(n-1)+(r-1)(p-r), while dim Gr(r,V)=r(p-r). The assumed inequality r<=p-n is equivalent to n-1<p-r, so dim I<dim Gr(r,V). Since X is projective, the projection of I to Gr(r,V) is closed; the dimension inequality makes it proper. Its complement is consequently a nonempty Zariski-open set of r-planes disjoint from X. Surjective h are in bijection, up to the irrelevant choice of an isomorphism W^*≅U_h, with such r-planes, so the same condition is nonempty Zariski open among surjective h.

## intuition
Failure to span W along a hyperplane means some normal covector sees a scalar second fundamental form with that hyperplane in its kernel, hence a rank-one square. The target codimension bound is exactly the Grassmannian dimension threshold for a general shape-form subspace to avoid all such squares.

[source_fact: a4288ce6dcd9e603]
predecessors (DAG): c5b0dc4890fa8b00, 45ea3b0d271f8fd2

## statement
Let \(V\) be a complex vector space of dimension \(n\), let \(W\) be a complex vector space with a nondegenerate symmetric complex-bilinear form \(b\), and let \(h:S^2V\to W\) satisfy
\[
h(\ker\xi,V)=W\qquad\text{for every }0\ne\xi\in V^*.
\]
Let \(U_b=\{B\in\operatorname{End}(W):B^*=B\}\), let \(E_W=\operatorname{End}(W)\), and put \(P=\operatorname{Sym}(V)\), with \(P_j=\operatorname{Sym}^j(V)\) for \(j\ge0\) and \(P_j=0\) for \(j<0\).  For every integer \(q\ge0\), put
\[
\mathcal A_q=\operatorname{Sym}^q(V^*)\otimes U_b\ \oplus\
\operatorname{Sym}^{q-1}(V^*)\otimes V^*\otimes E_W.
\]
Define the weighted degree-\(q\) full-tensor top-symbol map
\[
\tau_q:\mathcal A_q\longrightarrow\mathcal T_{M,q}\oplus\mathcal T_{C,q}\oplus\mathcal T_{R,q},
\]
where
\[
\begin{aligned}
\mathcal T_{M,q}&=\operatorname{Sym}^{q-1}(V^*)\otimes V^*\otimes U_b,\\
\mathcal T_{C,q}&=\operatorname{Sym}^{q-1}(V^*)\otimes\Lambda^2(V^*)\otimes V^*\otimes W,\\
\mathcal T_{R,q}&=\operatorname{Sym}^{q-2}(V^*)\otimes\Lambda^2(V^*)\otimes E_W,
\end{aligned}
\]
with a summand interpreted as zero when its symmetric exponent is negative, by the following formulas for \(S_q\in\operatorname{Sym}^q(V^*)\otimes U_b\) and \(C_{q-1}\in\operatorname{Sym}^{q-1}(V^*)\otimes V^*\otimes E_W\):
\[
\begin{aligned}
m_q(S_q,C_{q-1})(U_1,\ldots,U_{q-1};X)
 &=S_q(U_1,\ldots,U_{q-1},X)\\
 &\quad-C_{q-1}(U_1,\ldots,U_{q-1};X)
       -C_{q-1}(U_1,\ldots,U_{q-1};X)^*,\\
c_q(C_{q-1})(U_1,\ldots,U_{q-1};X,Y,Z)
 &=C_{q-1}(U_1,\ldots,U_{q-1};X)h(Y,Z)\\
 &\quad-C_{q-1}(U_1,\ldots,U_{q-1};Y)h(X,Z),\\
r_q(C_{q-1})(U_1,\ldots,U_{q-2};X,Y)
 &=C_{q-1}(U_1,\ldots,U_{q-2},X;Y)\\
 &\quad-C_{q-1}(U_1,\ldots,U_{q-2},Y;X),
\end{aligned}
\]
and \(\tau_q=(m_q,c_q,r_q)\).

For \(q\ge2\), this is the actual combined highest-order map on the pair \((S_q,C_{q-1})\) in the \((q-1)\)-fold prolongations of equations \((M)\), \((C)\), and the \((q-2)\)-fold prolongation of equation \((R)\) in verified fact \(83262d07e4a149ea\).

There is an explicit finite graded \(P\)-presentation
\[
\delta_h:\mathcal B\longrightarrow\mathcal A^\vee,\qquad
Z_h:=\operatorname{coker}(\delta_h),
\]
where the shifts are defined by \(P(-a)_q=P_{q-a}\) and
\[
\begin{aligned}
\mathcal A^\vee&=(P\otimes U_b^*)\oplus(P(-1)\otimes V\otimes E_W^*),\\
\mathcal B&=(P(-1)\otimes V\otimes U_b^*)\\
&\quad\oplus(P(-1)\otimes\Lambda^2V\otimes V\otimes W^*)\\
&\quad\oplus(P(-2)\otimes\Lambda^2V\otimes E_W^*),
\end{aligned}
\]
such that \((\delta_h)_q=\tau_q^*\).  Consequently,
\[
(Z_h)_q\cong(\ker\tau_q)^*
\]
canonically for every \(q\ge0\).  Multiplication by \(v\in P_1=V\) on \(Z_h\), under this identification, is dual to simultaneous contraction by \(v\) in one symmetric derivative slot of \(S_{q+1}\) and \(C_q\).

For every \(0\ne\xi\in V^*\), after choosing \(\xi\) to trivialize the fibers of the shifted line bundles at \([\xi]\in\operatorname{Proj}(P)\), the fiber map \(\delta_h([\xi])\) is exactly the transpose of
\[
\begin{aligned}
\xi(X)S-C_X-C_X^*&=0,\\
C_Xh(Y,Z)-C_Yh(X,Z)&=0,\\
\xi(X)C_Y-\xi(Y)C_X&=0.
\end{aligned}
\]
Under the invertible full-fiber change of variables
\[
\widehat S=S/2,\qquad \widehat A_X=C_X-\xi(X)\widehat S,
\]
these equations say that \(\widehat A_X^*=-\widehat A_X\) and become exactly
\[
(\xi(X)\widehat S+\widehat A_X)h(Y,Z)
=(\xi(Y)\widehat S+\widehat A_Y)h(X,Z),\qquad
\xi(X)\widehat A_Y-\xi(Y)\widehat A_X=0.
\]
Thus the fiber is the transpose of the rank-one amplitude system of verified fact \(c5b0dc4890fa8b00\), as an equality of the full projective fiber maps and not as an inference from a pure-power ansatz.  It follows that \(\ker\tau_q=0\) for every sufficiently large \(q\).  In particular, for every \(h\) in the generic spanning locus of \(c5b0dc4890fa8b00\), the actual prolonged \((M),(C),(R)\) top symbol used in Step 1 of \(83262d07e4a149ea\) is injective in every sufficiently high weighted degree.

## proof
We prove the assertions in five steps.

1. Identification of the actual full-tensor top symbol.

The same-span equations relevant here are
\[
(M)\quad D_Xs=c_X+c_X^*,\qquad
(C)\quad c_Xh(Y,Z)=c_Yh(X,Z),\qquad
(R)\quad (d^Dc)(X,Y)=R^D(X,Y)\circ s.
\]
Use fully symmetrized covariant derivative slots.  In the \((q-1)\)-fold prolongation of \((M)\), the only terms containing \(q\) derivatives of \(s\) or \(q-1\) derivatives of \(c\) are
\[
S_q(U_1,\ldots,U_{q-1},X)
-C_{q-1}(U_1,\ldots,U_{q-1};X)
-C_{q-1}(U_1,\ldots,U_{q-1};X)^*.
\]
The connection coefficients multiply lower derivatives of the unknowns and hence do not change this highest part.

Equation \((C)\) is algebraic in \(c\) and \(h\).  After \(q-1\) derivatives, the terms in which every derivative falls on \(c\) give exactly \(c_q(C_{q-1})\); every term in which a derivative falls on \(h\) contains at most \(q-2\) derivatives of \(c\).

In the \((q-2)\)-fold prolongation of \((R)\), the highest derivative of \(c\) is obtained by differentiating the exterior derivative once more than the \(q-2\) displayed derivative slots.  Alternating that last derivative slot with the one-form slot of \(c\) gives exactly \(r_q(C_{q-1})\).  The right side \(R^D\circ s\) contains at most \(q-2\) derivatives of \(s\), and derivatives of the background coefficients multiply lower derivatives of the unknowns.  Commuting two covariant derivatives replaces their antisymmetric part by curvature acting on an unknown with fewer free derivative slots, so commutator terms are also lower order.  Therefore the three formulas in the statement give the actual top map on arbitrary tensors \(S_q,C_{q-1}\), not only on tensors that are pure powers of one covector.

2. The finite graded presentation and all shifts.

Define \(j_b:U_b^*\to E_W^*\) by
\[
j_b(\lambda)(B)=\lambda(B+B^*).
\]
For \(u\in W\) and \(\omega\in W^*\), define \(\phi_{u,\omega}\in E_W^*\) by
\[
\phi_{u,\omega}(B)=\omega(Bu).
\]
The graded map \(\delta_h\) is specified on homogeneous pure tensors by the following three formulas:
\[
\begin{aligned}
\delta_M(f\otimes X\otimes\lambda)
 &=\bigl(Xf\otimes\lambda,\,-f\otimes X\otimes j_b(\lambda)\bigr),\\
\delta_C(f\otimes(X\wedge Y)\otimes Z\otimes\omega)
 &=\bigl(0,\,
 f\otimes X\otimes\phi_{h(Y,Z),\omega}
 -f\otimes Y\otimes\phi_{h(X,Z),\omega}\bigr),\\
\delta_R(f\otimes(X\wedge Y)\otimes\mu)
 &=\bigl(0,\,
 Xf\otimes Y\otimes\mu-Yf\otimes X\otimes\mu\bigr).
\end{aligned}
\]
In the first two formulas \(f\in P_{q-1}\); in the third \(f\in P_{q-2}\).  The first component of \(\delta_M\) lies in \(P_q\otimes U_b^*\), while every displayed second component lies in \(P_{q-1}\otimes V\otimes E_W^*\).  Thus all three maps have graded degree zero for the shifts in the statement.  The formulas are \(P\)-linear, so their direct sum is a homomorphism between finite-rank graded free \(P\)-modules.

Pair the displayed formulas against arbitrary \(S_q,C_{q-1}\).  The first formula pairs to \(m_q(S_q,C_{q-1})\), the second to \(c_q(C_{q-1})\), and the third to \(r_q(C_{q-1})\), using the canonical pairing of an alternating form with \(X\wedge Y\).  Hence \((\delta_h)_q=\tau_q^*\).

For every linear map between finite-dimensional vector spaces, restriction of linear functionals gives
\[
\operatorname{coker}(\tau_q^*)\cong(\ker\tau_q)^*.
\]
Since \((Z_h)_q=\operatorname{coker}((\delta_h)_q)\), this proves the claimed canonical isomorphism.

The \(P\)-module action is the quotient action induced by multiplication on the two summands of \(\mathcal A^\vee\).  Under the standard pairings
\(\operatorname{Sym}^q(V)\times\operatorname{Sym}^q(V^*)\to\mathbb C\), multiplication by \(v\in V\) is adjoint to contraction by \(v\).  Therefore multiplication by \(v\) on \((Z_h)_q\cong(\ker\tau_q)^*\) is dual to
\[
(S_{q+1},C_q)\longmapsto
(\iota_vS_{q+1},\iota_vC_q).
\]
The defining formulas for \(\tau_q\) show directly that this contraction maps \(\ker\tau_{q+1}\) into \(\ker\tau_q\), which is the dual form of the already established \(P\)-linearity.

3. Exact projective-fiber calculation.

The sheafified presentation on \(\operatorname{Proj}(P)=\mathbb P(V^*)\) contains the twists \(\mathcal O(-1)\) and \(\mathcal O(-2)\) corresponding to \(P(-1)\) and \(P(-2)\).  Fix \(0\ne\xi\in V^*\) and use the representative \(\xi\) to identify the fibers of these line bundles with \(\mathbb C\).  Evaluating each polynomial factor \(X\in P_1=V\) at \(\xi\) replaces it by \(\xi(X)\).  Transposing the three evaluated formulas for \(\delta_h\) therefore gives, on an arbitrary fiber amplitude \((S,C)\in U_b\oplus(V^*\otimes E_W)\),
\[
\begin{aligned}
\xi(X)S-C_X-C_X^*,\\
C_Xh(Y,Z)-C_Yh(X,Z),\\
\xi(X)C_Y-\xi(Y)C_X.
\end{aligned}
\]
This is an equality of finite-dimensional fiber maps obtained by base change from the full graded presentation.

Put \(\widehat S=S/2\) and
\(\widehat A_X=C_X-\xi(X)\widehat S\).  The first fiber equation is equivalent to
\[
C_X+C_X^*=2\xi(X)\widehat S,
\]
and hence to
\[
\widehat A_X^*
=C_X^*-\xi(X)\widehat S
=\xi(X)\widehat S-C_X
=-\widehat A_X.
\]
Substitution \(C_X=\xi(X)\widehat S+\widehat A_X\) in the second equation gives
\[
(\xi(X)\widehat S+\widehat A_X)h(Y,Z)
=(\xi(Y)\widehat S+\widehat A_Y)h(X,Z).
\]
The terms containing \(\xi(X)\xi(Y)\widehat S\) cancel in the third equation and give
\[
\xi(X)\widehat A_Y-\xi(Y)\widehat A_X=0.
\]
Conversely these equations and skew-adjointness reconstruct all three original fiber equations.  Thus this is an invertible equivalence of the whole fiber amplitude spaces.  The resulting two equations are precisely the amplitude system in verified fact \(c5b0dc4890fa8b00\).

4. Empty projective support.

By verified fact \(c5b0dc4890fa8b00\), under the spanning hypothesis \(h(\ker\xi,V)=W\), the transformed amplitude system has only
\(\widehat S=0\) and \(\widehat A=0\).  Hence \(S=0\) and \(C=0\), so the transpose of \(\delta_h([\xi])\) is injective.  All fiber spaces are finite-dimensional; therefore \(\delta_h([\xi])\) is surjective.  Consequently the fiber of \(Z_h\) at \([\xi]\) is zero.

The module \(Z_h\) is finitely generated because it is the cokernel of a map between finite-rank free \(P\)-modules.  At a homogeneous prime representing a point of \(\operatorname{Proj}(P)\), vanishing of its residue-field fiber implies vanishing of its localization by Nakayama's lemma.  Since this holds at every projective point, the projective support of \(Z_h\) is empty.

5. High-degree injectivity.

Apply verified fact \(45ea3b0d271f8fd2\) to the finitely generated graded \(P\)-module \(Z_h\).  Empty projective support implies \((Z_h)_q=0\) for every sufficiently large \(q\).  The canonical identification
\[
(Z_h)_q\cong(\ker\tau_q)^*
\]
then gives \(\ker\tau_q=0\) for every sufficiently large \(q\).

Finally, verified fact \(c5b0dc4890fa8b00\) supplies a Zariski-open dense locus of surjective \(h:S^2V\to W\) with the required spanning property when
\(r=n(n+1)/2-n-C\ge1\) and \(C\ge1\).  Therefore the conclusion applies on exactly the generic locus used in Step 1 of verified fact \(83262d07e4a149ea\).

## intuition
Dualizing the entire prolonged tensor symbol, with shifts recording the one-order offset between s and c, turns the symbol sequence into one finite graded module. Evaluating its sheaf presentation at a projective covector gives the amplitude system exactly; no pure-power extrapolation is needed. Generic spanning kills every fiber, and graded support theory then kills every sufficiently high full symbol.

[source_fact: 45ea3b0d271f8fd2]
predecessors (DAG): (none)

## statement
Let S=C[x_1,...,x_n] with its standard grading, let S_+=(x_1,...,x_n), and let M be a finitely generated graded S-module. The projective support of M is empty if and only if M_q=0 for every sufficiently large degree q. In particular, an empty complex projective characteristic variety for a finitely generated graded symbol module implies finite type at the symbolic level: all sufficiently high homogeneous symbol spaces vanish.

## proof
First assume that the projective support of M is empty. Equivalently, every homogeneous prime ideal containing Ann(M) also contains S_+, so the radical of Ann(M) contains S_+. Since S_+ is finitely generated, there is an integer k>=1 such that S_+^k is contained in Ann(M). Choose homogeneous generators m_1,...,m_l of M and let d be the maximum of their degrees. If q>=d+k, every homogeneous element of M_q is a sum of terms f_i m_i with f_i homogeneous of degree q-deg(m_i)>=k. Every such f_i lies in S_+^k and therefore annihilates M. Hence M_q=0.

Conversely, assume M_q=0 for q>=q_0. Because M is finitely generated by homogeneous elements, there is an integer N such that S_+^N M=0: choose N so large that multiplying any chosen homogeneous generator by a homogeneous polynomial of degree N lands in degree at least q_0. Let P be a homogeneous prime representing a point of Proj(S). By definition P does not contain S_+, so some variable x_i is not in P. The element x_i^N belongs to S_+^N and annihilates M, while it becomes a unit in the localization S_P. Therefore M_P=0. This holds at every point of Proj(S), so the projective support is empty.

## intuition
With no nonzero characteristic covector, the symbol module is supported only at the irrelevant origin. A finitely generated graded module supported there is killed by a power of the irrelevant ideal, so prolongations eventually vanish.

--- notes (operator editorial direction for this round) ---
GAP-FILL ONLY. Preserve the preamble, bibliography, confirmed citations, main statements, labels, notation, and all mathematics outside the five localized repairs. Do not globally rewrite, compress, add an external reference, or mention the verification pipeline. Use prose-first explanations and explicit formulas. The goal is to replace each named graduate-level black box by the following paper-specific elementary argument.

1. THEOREM 3.1 (uniform Hilbert assertion). Keep the existing generic-freeness argument proving that the entire Hilbert function h(q) is common to every H in the principal open, and keep the conjugation-stable open and real Monge point H_0. Replace the two Hilbert--Serre invocations by a self-contained elementary graded lemma and apply it only to M=coker Phi_{H_0}. It is enough to obtain eventual polynomial degree AT MOST d, not equality; the theorem only needs the O(q^d) bound, and BBG already identifies the support dimension d on the general locus.

Include a direct homogeneous Nullstellensatz consequence, with its short proof rather than merely naming it: if J is a homogeneous ideal of P=C[x_1,...,x_n] whose affine zero set is {0}, then every x_i has a power x_i^{e_i} in J and hence P_+^N subset J for N=1+sum(e_i-1). Prove radical membership by the Rabinowitsch identity: J+(1-yf) has no common zero and hence is the unit ideal; justify the needed weak Nullstellensatz in-line via Zariski's lemma (a field finitely generated as a C-algebra is a finite algebraic extension of C and hence C), including a compact proof of Zariski's lemma rather than only naming it.

For nonempty X=Proj(P/Ann M) of dimension d, choose d+1 linear forms y_0,...,y_d with no common point on X, explaining the successive hyperplane choice: at each stage avoid the finitely many top-dimensional irreducible components, so a nonzero hyperplane section lowers every remaining component dimension, and after d+1 choices the intersection is empty. Apply the preceding homogeneous consequence to Ann M+(y_0,...,y_d). It implies that P/Ann M, and therefore M, is finite as a graded module over C[t_0,...,t_d] acting by t_i=y_i: explicitly, in sufficiently high degree every class is a sum y_i times a class of one lower degree, and downward induction reduces to finitely many low-degree generators.

Then prove, by induction on s, that any finite graded module N over C[t_0,...,t_{s-1}] has an eventually polynomial Hilbert function of degree at most s-1. Use the exact multiplication sequence with K=(0:_N t_{s-1}) and C=N/t_{s-1}N to derive
dim N_q-dim N_{q-1}=dim C_q-dim K_{q-1};
K and C are finite modules over s-1 variables, and a discrete antiderivative completes the induction. Treat s=0 explicitly. If X is empty, apply the homogeneous consequence directly to Ann M and use a bound on generator degrees to get M_q=0 eventually. Since h(q) is common in every degree, the one-fiber result gives one polynomial, threshold, O((q+1)^d) bound, and empty-support vanishing uniformly for all H. Enlarge the constant for the finitely many low degrees and sum. Remove every remaining reliance here on “Hilbert--Serre”.

2. PROPOSITION 3.3. Narrow it to exactly the BBG projective-space factorization used downstream, retain label prop:hartogs, and retitle it “Codimension-two BBG factorization”. Delete the unused general normal-scheme statement and all Depth/S2/reflexive material. State for X=P(T^*) and the two BBG maps phi_H, phi_B that codim Supp(coker phi_H)>=2 plus ker phi_H subset ker phi_B gives a unique constant A with phi_B=A phi_H and B=A^sharp H.

Prove it directly. At the generic point phi_H is surjective, so kernel containment gives a unique rational matrix A_eta. At every codimension-one point x, phi_{H,x} is surjective; choose a right inverse s_x, put A_x=phi_{B,x}s_x, and use u-s_x phi_H(u) in ker phi_H to prove phi_B=A_x phi_H. Hence A_eta is regular at every divisor. For each matrix entry write a=p/q with coprime homogeneous p,q of equal degree in the UFD Sym T. If q were nonconstant, an irreducible homogeneous factor would define a projective codimension-one divisor and give a pole, contradiction. Thus p and q have degree zero and a is constant. Equality at the generic point then holds everywhere. Preserve the existing direct identities phi_{A^sharp H}=A phi_H and injectivity of H↦phi_H for n>=2 to obtain B=A^sharp H. Uniqueness follows from generic surjectivity. End by retaining the BBG-general codimension estimate. Do not leave any general Hartogs/reflexive claim.

3. THEOREM 4.2, STEP 3. Replace the abstract vector-bundle/constant-rank/fiber-dimension passage by explicit finite minor charts and elimination. Write the lower-history equations in a fixed ambient history vector space as M(b)z=0. On the locally closed chart where a chosen rho-by-rho minor is nonzero and all (rho+1)-minors vanish, split z=(z_P,z_F) and write z_P=-M_{R,P}^{-1}M_{R,F}z_F. On a projective chart normalize one nonzero free coordinate to 1, leaving d-1<=h history parameters. Express transversality without a quotient bundle: on a chart where an r-by-r minor H_I is invertible, D_0 lies in End(W)∘H iff
D_{0,I^c}-D_{0,I}H_I^{-1}H_{I^c}=0;
cover the transverse locus by choosing a nonzero scalar entry of this residual.

Likewise use finite nonzero-minor charts for the kernel of Phi_H^(q), substitute its explicitly solved free coordinates into the fresh equation, and obtain R(b,u)J_q+ell(b,u)=0. The earlier multiplication argument gives rank R>=c_q. On a chart with a chosen nonzero c_q-by-c_q minor, split J_q=(J_P,J_F) and explicitly solve
J_P=-R_{R,P}^{-1}(R_{R,F}J_F+ell_R).
The actual incidence is a locally closed subset of this parameter space, so each chart has dimension at most dim(base chart)+(d-1)+(m-c_q), which is strictly below dim(base chart)+m since d-1<=h<c_q. This is a direct parameter count, not an invocation of a constant-rank or fiber-dimension theorem. For each irreducible chart component Z, retain the existing function-field inclusion for the closure Y of its image, yielding dim Y<=dim Z; finitely many charts/components give a proper closed union. Delete the unnecessary sentence about adding a projective boundary.

4. THEOREM 5.1 generic spanning. Let E=S^2 V^* and define the incidence of ([xi],L) with <xi^2> subset L. On standard row-reduced affine Grassmann charts, explicitly note that after fixing [xi], L/<xi^2> has (r-1)(p-r) free coordinates; together with n-1 coordinates for [xi], every incidence chart has dimension (n-1)+(r-1)(p-r). Let Y be the Zariski closure of its image in Gr(r,E), by definition. For each irreducible component, dominance onto its image closure gives C(Y)⊂C(Z), hence dim Y<=dim Z. Since dim Gr=r(p-r), codim Y>=p-r-n+1=C+1>0. Thus its complement is nonempty open. Do not say projectivity makes the image closed and do not invoke proper mapping. Explain that, after b identifies W with W^*, any r-plane L in E is the image of the dual of some surjective h:S^2 V→W, so h↦H_h is surjective onto the Grassmannian and the inverse image of the good open is nonempty open dense.

5. THEOREM 5.2 STEP 1. Keep the explicit full graded module and the identification (Z_h)_q ≅ (ker tau_q)^*. Replace only the Nakayama/support paragraph. Choose homogeneous bases, let D(x) be the matrix of delta_h and G=P⊗B^* ⊕ P(-1)⊗E^* its target, of free rank m. Let Delta_J be all maximal minors from m source columns. Fiberwise surjectivity at every nonzero xi says these homogeneous minors have no common nonzero zero. Apply the homogeneous Nullstellensatz consequence already proved in Theorem 3.1 to I_D=(Delta_J), obtaining P_+^N subset I_D. For each square submatrix D_J, the adjugate identity D_J adj(D_J)=Delta_J I_m, after reinserting its columns, gives Delta_J G subset im delta_h. Therefore P_+^N G subset im delta_h. Since G_q=P_q⊗B^* ⊕ P_{q-1}⊗E^*, one has G_q=(P_+^N G)_q for q>=N+1. Thus delta_{h,q} is surjective and tau_q is injective in all such degrees; set q_0=max(2,N+1). Remove Nakayama and all sheaf-support/annihilator claims from this step.

After making only these five repairs, check cross-references and compile. Do not alter the author placeholder, add citations, change the reference ledger, or introduce any internal fact identifiers.
===== END TRIGGER =====


## CODEX OUTPUT — stdout

%%%PATCH%%%
<<<<<<< FIND
For the uniform Hilbert assertion, set
\[
S_0=W\otimes S^2T^*,\qquad A_0=\C[S_0],\qquad
\mathscr R=A_0\otimes\operatorname{Sym}(T).
\]
The universal quadratic form defines a homogeneous \(\mathscr R\)-linear map
\[
F\colon K(T)^*\otimes\mathscr R\longrightarrow W^*\otimes\mathscr R(2),
\qquad
Q=\coker F.
\]
Apply generic freeness \cite[Corollary~2.6]{CS24} once to the finitely generated graded \(\mathscr R\)-module \(Q\). After replacing \(A_0\) by a nonzero degree-zero localization \(A\), the module
\[
Q_A=Q\otimes_{A_0}A
\]
is flat, and in fact free, over \(A\). Its grading is an \(A\)-module direct sum. Hence every piece \((Q_A)_q\) is a direct summand of an \(A\)-free module. It is also a finite \(A\)-module, because it is the cokernel of the finite degree-\(q\) presentation induced by \(F\). Thus \((Q_A)_q\) is finite locally free. Since \(\Spec A\) is irreducible, its rank
\[
h(q)=\rank_A(Q_A)_q
\]
is constant.

For every \(H\in\Spec A\), right exactness of tensor product gives
\[
(Q_A)_q\otimes_A k(H)
 =
\coker\Phi_H^{(q)}.
\]
Consequently,
\[
\dim_{k(H)}\coker\Phi_H^{(q)}=h(q)
\]
for every \(q\), not merely for large \(q\). Hilbert--Serre applied to one fiber writes its Hilbert series with denominator \((1-t)^n\); therefore there are a polynomial \(P_Q(q)\) and an integer \(q_1\) such that
\[
h(q)=P_Q(q)\qquad(q\geq q_1).
\]
The same polynomial and the same threshold work for every fiber because the entire function \(h(q)\) is common.

Intersect the localized parameter space with the BBG-general locus and its complex conjugate, and shrink to a nonempty conjugation-stable principal open \(\mathcal U\). Real points are Zariski dense in the complex affine parameter space, so \(\mathcal U\) contains a real point \(H_0\). The Monge immersion
\[
x\longmapsto\left(x,\frac12H_0(x,x)\right)
\]
has second fundamental form \(H_0\) at the origin. The BBG dimension calculation from the first part of the proof therefore applies to this realizable point and gives
\[
\dim\supp(\coker\phi_{H_0})
 =
\max\{-1,r-1-t\}.
\]
Hilbert--Serre identifies the degree of the eventual nonzero polynomial with the dimension of the projective support. Since \(P_Q\) is common, this dimension propagates from \(H_0\) to every \(H\in\mathcal U\).

If the common support dimension is \(d\geq0\), one fixed polynomial of degree \(d\) is bounded by \(A(q+1)^d\) in all degrees \(q\geq q_1\). The finitely many common values \(h(q)\) for \(q<q_1\) enlarge \(A\) once and give
\[
\dim_\C\coker\Phi_H^{(q)}
 \leq A(q+1)^d
\]
uniformly for every \(q\geq0\). Summation gives the cumulative estimate. If the projective support is empty, the common Hilbert polynomial is zero, so
\[
\coker\Phi_H^{(q)}=0
\]
for every \(H\in\mathcal U\) and every \(q\geq q_1\). Substituting
\[
\max\{-1,n-C-2\}
\]
for the BBG support dimension gives the final claims.
\end{proof}
=======
For the uniform Hilbert assertion, set
\[
S_0=W\otimes S^2T^*,\qquad A_0=\C[S_0],\qquad
\mathscr R=A_0\otimes\operatorname{Sym}(T).
\]
The universal quadratic form defines a homogeneous \(\mathscr R\)-linear map
\[
F\colon K(T)^*\otimes\mathscr R\longrightarrow W^*\otimes\mathscr R(2),
\qquad
Q=\coker F.
\]
Apply generic freeness \cite[Corollary~2.6]{CS24} once to the finitely generated graded \(\mathscr R\)-module \(Q\). After replacing \(A_0\) by a nonzero degree-zero localization \(A\), the module
\[
Q_A=Q\otimes_{A_0}A
\]
is flat, and in fact free, over \(A\). Its grading is an \(A\)-module direct sum. Hence every piece \((Q_A)_q\) is a direct summand of an \(A\)-free module. It is also a finite \(A\)-module, because it is the cokernel of the finite degree-\(q\) presentation induced by \(F\). Thus \((Q_A)_q\) is finite locally free. Since \(\Spec A\) is irreducible, its rank
\[
h(q)=\rank_A(Q_A)_q
\]
is constant.

For every \(H\in\Spec A\), right exactness of tensor product gives
\[
(Q_A)_q\otimes_A k(H)
 =
\coker\Phi_H^{(q)}.
\]
Consequently,
\[
\dim_{k(H)}\coker\Phi_H^{(q)}=h(q)
\]
for every \(q\), not merely for large \(q\).

We next prove the elementary graded assertion needed to control this common
function. Let
\[
P=\C[x_1,\ldots,x_n],\qquad P_+=(x_1,\ldots,x_n),
\]
and let \(M\) be a finite graded \(P\)-module. If
\[
X_M=\Proj\bigl(P/\operatorname{Ann}_P(M)\bigr)
\]
is nonempty of dimension \(d\), then \(\dim_\C M_q\) is eventually a
polynomial in \(q\) of degree at most \(d\). If \(X_M\) is empty, then
\(M_q=0\) for all sufficiently large \(q\).

We begin with the homogeneous Nullstellensatz consequence used below. If
\(J\subset P\) is homogeneous and its affine zero set is \(\{0\}\), then
\[
P_+^N\subset J
\]
for some \(N\). Here is a proof. The weak Nullstellensatz follows from the
following form of Zariski's lemma. If a field \(L\) is finitely generated as a
\(\C\)-algebra, choose a maximal algebraically independent subfamily
\(t_1,\ldots,t_s\) of a finite set of algebra generators. The remaining
generators are algebraic over \(\C(t_1,\ldots,t_s)\). After inverting one
nonzero polynomial \(g\), the field \(L\) is therefore finite, hence integral,
over
\[
R=\C[t_1,\ldots,t_s,g^{-1}].
\]
Since \(L\) is a field, integrality makes \(R\) a field: for \(0\ne r\in R\),
the element \(r^{-1}\in L\) is integral over \(R\), and multiplying its monic
equation by a suitable power of \(r\) shows that \(r^{-1}\in R\). If \(s>0\),
choose \(c\in\C\) such that \(t_1-c\) does not divide \(g\). Then \(t_1-c\) is
a nonunit of \(R\), a contradiction. Thus \(s=0\), so \(L\) is a finite
algebraic extension of the algebraically closed field \(\C\), and hence
\(L=\C\). It follows that every maximal ideal of a polynomial ring over
\(\C\) is the ideal of a point, which is the weak Nullstellensatz.

If a polynomial \(f\) vanishes on the zero set of an ideal \(J\), the ideal
\[
J+(1-yf)\subset\C[x_1,\ldots,x_n,y]
\]
has no common zero. The weak Nullstellensatz therefore makes it the unit
ideal. Substituting \(y=f^{-1}\) in the resulting identity shows that \(1\)
belongs to the extension of \(J\) in \(P[f^{-1}]\); clearing a power of \(f\)
gives \(f^e\in J\) for some \(e\). Apply this to each coordinate \(x_i\).
There are integers \(e_i\geq1\) such that \(x_i^{e_i}\in J\). Every monomial
of degree at least
\[
N=1+\sum_{i=1}^n(e_i-1)
\]
is divisible by some \(x_i^{e_i}\), proving \(P_+^N\subset J\).

Suppose now that \(X_M\) is nonempty of dimension \(d\). Choose linear forms
\(y_0,\ldots,y_d\) having no common point on \(X_M\). To construct them,
at each stage choose a hyperplane that contains none of the finitely many
top-dimensional irreducible components of the current intersection. Its
intersection lowers the dimension of every positive-dimensional component.
After \(d\) such choices the remaining intersection is finite, and one final
hyperplane can be chosen to avoid all of its points. Thus the affine zero set
of
\[
\operatorname{Ann}_P(M)+(y_0,\ldots,y_d)
\]
is \(\{0\}\). The homogeneous consequence just proved gives an integer \(N\)
such that, in
\[
A_M=P/\operatorname{Ann}_P(M),
\]
every homogeneous class of degree at least \(N\) is a sum of the \(y_i\)
times classes of degree one less. Downward induction shows that \(A_M\) is
generated, as a graded module over
\[
B=\C[y_0,\ldots,y_d],
\]
by its components of degrees less than \(N\). Since \(M\) is finite over
\(A_M\), it is a finite graded \(B\)-module.

For completeness, let
\[
B_s=\C[t_0,\ldots,t_{s-1}]
\]
and let \(N\) be any finite graded \(B_s\)-module. We prove by induction on
\(s\) that \(\dim_\C N_q\) is eventually polynomial of degree at most \(s-1\).
For \(s=0\), the module is a finite-dimensional graded vector space, so its
high-degree components vanish. For \(s\geq1\), put
\[
K=(0:_N t_{s-1}),\qquad C=N/t_{s-1}N.
\]
Both are finite graded modules over \(B_{s-1}\), and the exact multiplication
sequence gives
\[
\dim_\C N_q-\dim_\C N_{q-1}
 =
\dim_\C C_q-\dim_\C K_{q-1}.
\]
By induction the right side is eventually a polynomial of degree at most
\(s-2\). Every polynomial of degree at most \(s-2\) has a polynomial discrete
antiderivative of degree at most \(s-1\), as follows by expanding it in the
binomial-polynomial basis. Hence \(\dim_\C N_q\) is eventually polynomial of
degree at most \(s-1\). Taking \(s=d+1\) proves the asserted bound for \(M\).

If \(X_M\) is empty, the affine zero set of
\(\operatorname{Ann}_P(M)\) is \(\{0\}\). Thus
\[
P_+^N\subset\operatorname{Ann}_P(M)
\]
for some \(N\). If homogeneous generators of \(M\) have degrees at most
\(a\), then every element of \(M_q\) for \(q\geq a+N\) is a sum of
coefficients in \(P_+^N\) times those generators. Hence \(M_q=0\). This
completes the elementary graded argument.

Intersect the localized parameter space with the BBG-general locus and its
complex conjugate, and shrink to a nonempty conjugation-stable principal open
\(\mathcal U\). Real points are Zariski dense in the complex affine parameter
space, so \(\mathcal U\) contains a real point \(H_0\). The Monge immersion
\[
x\longmapsto\left(x,\frac12H_0(x,x)\right)
\]
has second fundamental form \(H_0\) at the origin. The BBG dimension
calculation from the first part of the proof applies to this realizable point
and gives
\[
\dim\supp(\coker\phi_{H_0})
 =
\max\{-1,r-1-t\}.
\]
Apply the elementary graded assertion to
\[
M=\coker\Phi_{H_0}.
\]
If its projective support has dimension \(d\geq0\), there are a polynomial
\(P_Q(q)\) of degree at most \(d\) and an integer \(q_1\) such that
\[
h(q)=P_Q(q)\qquad(q\geq q_1).
\]
Because the entire function \(h(q)\) is common to all fibers, this polynomial
and threshold work for every \(H\in\mathcal U\). One fixed polynomial of
degree at most \(d\) is bounded by \(A(q+1)^d\) for \(q\geq q_1\). Enlarging
\(A\) to cover the finitely many common values with \(q<q_1\) gives
\[
\dim_\C\coker\Phi_H^{(q)}
 \leq A(q+1)^d
\]
uniformly for every \(H\in\mathcal U\) and every \(q\geq0\). Summation gives
the cumulative estimate.

If the projective support is empty, the elementary assertion gives
\[
\coker\Phi_{H_0}^{(q)}=0
\]
for every sufficiently large \(q\). The common Hilbert function then gives
one threshold \(q_1\) such that
\[
\coker\Phi_H^{(q)}=0
\]
for every \(H\in\mathcal U\) and every \(q\geq q_1\). Substituting
\[
\max\{-1,n-C-2\}
\]
for the BBG support dimension gives the final claims.
\end{proof}
>>>>>>> REPLACE
<<<<<<< FIND
\begin{prop}[Codimension-two Hartogs factorization]\label{prop:hartogs}
Let \(X\) be a normal integral Noetherian scheme, let \(\mathcal F,\mathcal E\) be finite-rank locally free \(\cO_X\)-modules, and let
\[
\phi\colon\mathcal F\to\mathcal E,\qquad \mathcal I=\im\phi.
\]
Assume that \(\supp(\mathcal E/\mathcal I)\) has codimension at least two. Every morphism
\[
\psi\colon\mathcal F\to\mathcal E
\]
satisfying \(\ker\phi\subseteq\ker\psi\) factors uniquely as
\[
\psi=A\circ\phi
\]
for \(A\in\End_{\cO_X}(\mathcal E)\). Equivalently,
\[
\Hom(\mathcal E,\mathcal E)
 \longrightarrow
\Hom(\mathcal I,\mathcal E)
\]
is an isomorphism, both as a sheaf map and on global sections.

Take now
\[
X=\Proj(\Sym T),\quad
\mathcal F=K(T)^*\otimes\cO_X,\quad
\mathcal E=W^*\otimes\cO_X(2).
\]
For \(H,B\in W\otimes S^2T^*\), let \(\phi_H,\phi_B\) be the degree-zero BBG sheaf maps. If
\[
\operatorname{codim}\supp(\coker\phi_H)\geq2,
\qquad
\ker\phi_H\subseteq\ker\phi_B,
\]
then there is a unique constant \(A\in\End(W^*)\) such that
\[
\phi_B=A\phi_H,\qquad B=A^\sharp H,
\]
where
\[
A^\sharp:=\flat^{-1}A\flat\in\End(W).
\]
This applies to every BBG-general \(H\) when
\[
\dim W<\frac{n(n-1)}2,
\]
without any genericity hypothesis on \(B\).
\end{prop}

\begin{proof}
Since \(\psi\) kills \(\ker\phi\), it descends uniquely to
\[
\theta\colon\mathcal I\to\mathcal E.
\]
We prove that \(\theta\) extends uniquely across the rank-defect locus.

Choose locally a finite locally free presentation
\[
\mathcal F_1\longrightarrow\mathcal F_0\longrightarrow\mathcal I\longrightarrow0.
\]
Dualizing identifies \(\mathcal I^\vee\) with the kernel of a morphism between finite locally free sheaves. We first verify directly that such a kernel is reflexive on a normal integral Noetherian scheme.

At a point \(x\), put \(A=\cO_{X,x}\). The ring \(A\) is a normal Noetherian local domain and satisfies \(S_2\). At the stalk, write
\[
0\longrightarrow M\longrightarrow A^a\longrightarrow N\longrightarrow0,
\]
where \(M=(\mathcal I^\vee)_x\) and \(N\) is the image of the map between free modules. The module \(N\) is torsion-free because it is a submodule of a free module. If \(\dim A\geq2\), then
\[
\depth A^a=\depth A\geq2.
\]
If \(N\neq0\), any nonzero element of the maximal ideal acts injectively on \(N\), so \(\depth N\geq1\); the same inequality is automatic when \(N=0\). The depth lemma gives
\[
\depth M\geq
\min\{\depth A^a,\depth N+1\}\geq2.
\]
If \(\dim A=1\), torsion-freeness of \(M\subset A^a\) gives \(\depth M\geq1\). Thus \(M\) is torsion-free and satisfies \(S_2\).

For completeness, let \(M\) now be any finite torsion-free \(S_2\) module over a normal Noetherian domain \(A\). The evaluation map
\[
M\longrightarrow M^{**}
\]
is injective. It is an isomorphism after localization at every prime of height at most one: at height zero this is linear algebra over the fraction field, and at height one the localization is a discrete valuation ring, over which every finite torsion-free module is free. If
\[
Q=M^{**}/M
\]
were nonzero, an associated prime \(\mathfrak p\) of \(Q\) would have height at least two. Then
\[
\depth Q_{\mathfrak p}=0,\qquad
\depth M_{\mathfrak p}\geq2.
\]
The module \(M^{**}_{\mathfrak p}\) is torsion-free, so it has depth at least one. Applied to
\[
0\longrightarrow M_{\mathfrak p}
\longrightarrow M^{**}_{\mathfrak p}
\longrightarrow Q_{\mathfrak p}
\longrightarrow0,
\]
the depth lemma gives
\[
\depth Q_{\mathfrak p}
 \geq
\min\{\depth M_{\mathfrak p}-1,
      \depth M^{**}_{\mathfrak p}\}
 \geq1,
\]
a contradiction. Therefore \(M=M^{**}\). This proves that \(\mathcal I^\vee\) is reflexive; it makes no reflexivity assertion about \(\mathcal I\).

We also record the codimension-two extension argument. A finite reflexive module \(M\) over a normal domain, embedded in its generic fiber \(M_K\), satisfies
\[
M=\bigcap_{\operatorname{ht}\mathfrak p\leq1}M_{\mathfrak p}
\qquad\text{inside }M_K.
\]
Indeed, an element of \(M_K\) lies in \(M^{**}\) precisely when every element of \(M^*\) takes it into \(A\). Normality gives
\[
A=\bigcap_{\operatorname{ht}\mathfrak p=1}A_{\mathfrak p}
\]
inside its fraction field, while over each height-one discrete valuation ring the module \(M_{\mathfrak p}\) is free and equals its double dual. Hence membership in every \(M_{\mathfrak p}\) of height at most one is equivalent to membership in \(M^{**}=M\).

Let
\[
U=X\setminus\supp(\mathcal E/\mathcal I).
\]
Every point of codimension at most one belongs to \(U\), and
\[
\mathcal I|_U=\mathcal E|_U.
\]
A section of a reflexive sheaf over \(U\) is a rational section belonging to every localization over \(U\). In particular it belongs to all height-zero and height-one localizations, so the intersection formula extends it uniquely across \(X\setminus U\). Consequently,
\[
\mathcal I^\vee
 \cong
j_*(\mathcal I^\vee|_U)
 =
j_*(\mathcal E^\vee|_U)
 \cong
\mathcal E^\vee,
\]
where \(j\colon U\hookrightarrow X\). Tensoring with the locally free sheaf \(\mathcal E\) gives
\[
\Hom(\mathcal E,\mathcal E)
 =
\mathcal E^\vee\otimes\mathcal E
 \cong
\mathcal I^\vee\otimes\mathcal E
 =
\Hom(\mathcal I,\mathcal E).
\]
Thus \(\theta\) extends uniquely to \(A\), proving the general assertion.

For the BBG specialization, use the musical isomorphism \(\flat\) defined above. If \(A\in\End(W^*)\), define
\[
A^\sharp=\flat^{-1}A\flat.
\]
The component formula for the polarized Gauss map gives
\[
\phi_{A^\sharp H}=A\phi_H.
\]
The general assertion therefore gives a global endomorphism of
\[
W^*\otimes\cO_X(2).
\]
Since
\[
H^0(X,\cO_X)=\C,
\]
this endomorphism is a constant element of \(\End(W^*)\).

The assignment \(H\mapsto\phi_H\) is injective for \(n\geq2\). For a nonzero scalar quadratic form \(h\), choose independent \(x,y\in T\) such that \(h(x,x)\neq0\), and choose \(b\in S^2T^*\) with
\[
b(y,y)=1,\qquad b(x,x)=b(x,y)=0.
\]
Then
\[
\Gamma_h(b)(x,y,x,y)=h(x,x)\neq0.
\]
Applying this argument to every \(W\)-component gives injectivity. Hence
\[
\phi_B=A\phi_H=\phi_{A^\sharp H}
\]
implies \(B=A^\sharp H\).

For BBG-general \(H\), Theorem~\ref{thm:bbg-growth} gives characteristic dimension at most \(n-3\) when
\[
r<\frac{n(n-1)}2.
\]
Since \(\dim X=n-1\), the cokernel support has codimension at least two.
\end{proof}
=======
\begin{prop}[Codimension-two BBG factorization]\label{prop:hartogs}
Let
\[
X=\Proj(\Sym T)=\PP(T^*),
\]
and, for \(H,B\in W\otimes S^2T^*\), let
\[
\phi_H,\phi_B\colon
K(T)^*\otimes\cO_X\longrightarrow W^*\otimes\cO_X(2)
\]
be the degree-zero BBG sheaf maps. Assume that
\[
\operatorname{codim}\supp(\coker\phi_H)\geq2,
\qquad
\ker\phi_H\subseteq\ker\phi_B.
\]
Then there is a unique constant \(A\in\End(W^*)\) such that
\[
\phi_B=A\phi_H,\qquad B=A^\sharp H,
\]
where
\[
A^\sharp:=\flat^{-1}A\flat\in\End(W).
\]
This applies to every BBG-general \(H\) when
\[
\dim W<\frac{n(n-1)}2,
\]
without any genericity hypothesis on \(B\).
\end{prop}

\begin{proof}
At the generic point \(\eta\) of \(X\), the map \(\phi_{H,\eta}\) is
surjective. The kernel inclusion therefore gives a unique rational
endomorphism
\[
A_\eta\in\End(W^*)\otimes_\C\C(X)
\]
such that
\[
\phi_{B,\eta}=A_\eta\phi_{H,\eta}.
\]

Let \(x\in X\) have codimension one. The support of \(\coker\phi_H\) has
codimension at least two, so the stalk map \(\phi_{H,x}\) is surjective.
Because its target is free over the local ring \(\cO_{X,x}\), choose a right
inverse
\[
s_x\colon W^*\otimes\cO_{X,x}(2)
 \longrightarrow K(T)^*\otimes\cO_{X,x}.
\]
Set
\[
A_x=\phi_{B,x}s_x.
\]
For every local section \(u\) of the source,
\[
u-s_x\phi_{H,x}(u)\in\ker\phi_{H,x}\subseteq\ker\phi_{B,x}.
\]
Consequently,
\[
\phi_{B,x}(u)=A_x\phi_{H,x}(u).
\]
After passing to the generic point, uniqueness of the factorization through
the surjective map \(\phi_{H,\eta}\) identifies \(A_x\) with \(A_\eta\).
Thus every matrix entry of \(A_\eta\) is regular at every codimension-one
point of \(X\).

Write one such entry as
\[
a=\frac pq
\]
with coprime homogeneous polynomials \(p,q\in\Sym T\) of the same degree.
If \(q\) were nonconstant, an irreducible homogeneous factor of \(q\) would
define a projective codimension-one divisor. Coprimality would make \(a\)
have a pole at its generic point, contrary to the preceding paragraph.
Therefore \(q\) is constant. Equality of the degrees then makes \(p\)
constant as well. Hence \(A_\eta\) is a constant element
\[
A\in\End(W^*).
\]
The identity
\[
\phi_B=A\phi_H
\]
holds at the generic point and therefore everywhere on the integral scheme
\(X\).

Use the musical isomorphism \(\flat\) defined above and put
\[
A^\sharp=\flat^{-1}A\flat.
\]
The component formula for the polarized Gauss map gives
\[
\phi_{A^\sharp H}=A\phi_H.
\]
The assignment \(H\mapsto\phi_H\) is injective for \(n\geq2\). Indeed, for a
nonzero scalar quadratic form \(h\), choose independent \(x,y\in T\) with
\(h(x,x)\neq0\), and choose \(b\in S^2T^*\) such that
\[
b(y,y)=1,\qquad b(x,x)=b(x,y)=0.
\]
Then
\[
\Gamma_h(b)(x,y,x,y)=h(x,x)\neq0.
\]
Applying this argument to every \(W\)-component proves injectivity. Hence
\[
\phi_B=A\phi_H=\phi_{A^\sharp H}
\]
implies
\[
B=A^\sharp H.
\]
Uniqueness of \(A\) follows from the generic surjectivity of \(\phi_H\).

For BBG-general \(H\), Theorem~\ref{thm:bbg-growth} gives characteristic
dimension at most \(n-3\) when
\[
r<\frac{n(n-1)}2.
\]
Since \(\dim X=n-1\), the cokernel support has codimension at least two.
\end{proof}
>>>>>>> REPLACE
<<<<<<< FIND
\noindent\textbf{Step 3. Projective incidence has smaller dimension.}
Use
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right)
\]
to parametrize \(H\) and the lower base jets. The homogeneous triangular equations through order \(q-1\) are a matrix of linear equations in the lower-history variables, with entries regular on \(\mathcal B\). Stratify \(\mathcal B\) by the ranks of this matrix and refine the finitely many rank strata by affine constant-minor charts. On each irreducible component \(B\) of such a chart, the kernels form an algebraic vector bundle
\[
\mathscr Z\longrightarrow B,
\qquad
\mathscr Z_{\boldsymbol b}=Z_{q-1}(\boldsymbol b).
\]

Because \(H\) is surjective on \(\mathcal U\), the map
\[
\End(W)\longrightarrow W\otimes S^2T^*,
\qquad A\longmapsto A^\sharp H,
\]
is injective and has constant rank. Its images therefore form an algebraic subbundle \(\mathscr S\). The projection of a history to \(D_0\), followed by the quotient modulo \(\mathscr S\), is a bundle morphism. Refine the rank stratification once more so that
\[
\mathscr Z_{\mathrm{ss}}
 =
\ker\!\left(
\mathscr Z\longrightarrow
(W\otimes S^2T^*)/\mathscr S
\right)
\]
is a subbundle. The transverse projective history family is
\[
\mathscr T
 =
\PP(\mathscr Z)\setminus\PP(\mathscr Z_{\mathrm{ss}}).
\]
Equivalently, it is the locus on which the induced point in the projectivized transverse quotient is defined. It retains the full projective history, including the affine offset in \eqref{eq:pivotA-kernel}, and is a finite-type quasi-projective family over \(B\).

Put
\[
h=
\sup_{\boldsymbol b\in\mathcal B}
\dim Z_{q-1}(\boldsymbol b)-1.
\]
Every fiber of \(\mathscr T\to B\) has dimension at most \(h\). Let
\[
G_q=W\otimes S^{q+2}T^*,
\qquad
\mathscr V=B\times G_q,
\qquad
m=\dim G_q.
\]
After refining by finitely many constant-rank charts for \(P_H^{(q)}\), equation \eqref{eq:pivotA-kernel} is the vanishing of a morphism
\[
a\colon\mathscr T\times_B\mathscr V\longrightarrow\mathscr E
\]
to a vector bundle \(\mathscr E\) over \(\mathscr T\). It is affine-linear in the fresh coefficient \(J_q\). Scaling a lower history scales both terms in \eqref{eq:pivotA-kernel}, so the zero condition is well defined on \(\mathscr T\).

At a point of \(\mathscr T\), the coefficient \(D_0\) is transverse to \(S_H\). The multiplication argument in Step \(1\) therefore shows that the linear part of \(a\) in \(J_q\) has rank at least
\[
c_q=\binom{n+q-e-1}{n-1}.
\]
For a fixed projective history, the solution set in the \(m\)-dimensional fiber \(G_q\) is consequently empty or an affine space of dimension at most \(m-c_q\). If
\[
\mathscr I
 =
\{(t,J_q)\in\mathscr T\times_B\mathscr V:a(t,J_q)=0\},
\]
then the two fiber-dimension estimates give
\[
\dim\mathscr I
 \leq
\dim B+h+m-c_q.
\]
The choice of \(q\) gives \(c_q>h\), and hence
\[
\dim\mathscr I
 <
\dim B+m
 =
\dim\mathscr V.
\]

It remains to justify that the projection cannot acquire a dense closure. Let \(Z\) be an irreducible component of \(\mathscr I\), and let \(Y\) be the Zariski closure of its image in \(\mathscr V\). The induced map \(Z\to Y\) is dominant, so it gives an inclusion of function fields
\[
k(Y)\hookrightarrow k(Z).
\]
Therefore
\[
\dim Y=\operatorname{trdeg}_\C k(Y)
 \leq
\operatorname{trdeg}_\C k(Z)=\dim Z
 <
\dim\mathscr V.
\]
There are only finitely many irreducible components and finitely many constant-rank charts. Their image closures therefore form a proper closed subset of the full lower-background and fresh-coefficient space. Closing a component along the omitted projective boundary does not alter its dimension, so boundary limits cannot make this union dense. This argument bounds the closure of the actual image and does not require the projection itself to be closed.
=======
\noindent\textbf{Step 3. Projective incidence has smaller dimension.}
Use
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right)
\]
to parametrize \(H\) and the lower base jets. Fix bases in the finite
lower-history space and write all homogeneous triangular equations through
order \(q-1\) as
\[
M(\boldsymbol b)z=0.
\]
The entries of \(M(\boldsymbol b)\) are regular functions of
\(\boldsymbol b\in\mathcal B\).

Cover \(\mathcal B\) by finitely many locally closed minor charts as follows.
On a chart of rank \(\rho\), choose row and column sets \(R,P\) such that
\[
\det M_{R,P}(\boldsymbol b)\neq0
\]
and impose the vanishing of all \((\rho+1)\)-minors. Split the history
coordinates as \(z=(z_P,z_F)\). The selected row equations give
\[
z_P=-M_{R,P}(\boldsymbol b)^{-1}
      M_{R,F}(\boldsymbol b)z_F.
\]
Because the full matrix has rank \(\rho\), these formulas describe its entire
kernel. If
\[
d=\dim Z_{q-1}(\boldsymbol b)
\]
on this chart, then \(z_F\) has \(d\) coordinates. In each projective chart
choose one nonzero free coordinate and normalize it to \(1\). The remaining
projective history is described by \(d-1\) parameters \(u\), and
\[
d-1\leq
\sup_{\boldsymbol b\in\mathcal B}
\dim Z_{q-1}(\boldsymbol b)-1
=:h.
\]

Transversality can also be expressed by explicit minors. Regard the
surjective map \(H\colon S^2T\to W\) as a matrix and choose \(r\) columns
\(I\) such that
\[
\det H_I\neq0.
\]
For a history coefficient \(D_0\), one has
\[
D_0\in\End(W)\circ H
\]
if and only if
\[
D_{0,I^c}-D_{0,I}H_I^{-1}H_{I^c}=0.                  \label{eq:transverse-residual}
\]
Indeed, if \(D_0=AH\), then \(A=D_{0,I}H_I^{-1}\), which gives the displayed
identity; conversely, that identity reconstructs \(D_0=AH\). The transverse
locus is therefore covered by the finitely many charts obtained by requiring
one scalar entry of the residual in \eqref{eq:transverse-residual} to be
nonzero.

Next write \(\Phi_H^{(q)}\) as a matrix in fixed bases. Cover its possible
ranks by the same finite nonzero-minor construction. On each such chart, the
kernel coordinates are obtained by solving the pivot coordinates in terms
of explicitly chosen free coordinates. Substituting the resulting kernel
basis and the solved projective history \(z=z(\boldsymbol b,u)\) into
\eqref{eq:pivotA-kernel} gives a finite affine-linear system
\[
R(\boldsymbol b,u)J_q+\ell(\boldsymbol b,u)=0.         \label{eq:explicit-incidence}
\]
Let
\[
G_q=W\otimes S^{q+2}T^*,\qquad m=\dim G_q.
\]
Since the selected projective history is transverse, Step \(1\) gives
\[
\rank R(\boldsymbol b,u)\geq
c_q:=\binom{n+q-e-1}{n-1}.
\]
Cover this locus by charts on which a chosen \(c_q\times c_q\) minor
\(R_{R,P}\) is nonzero. Splitting \(J_q=(J_P,J_F)\), the corresponding
\(c_q\) equations in \eqref{eq:explicit-incidence} give
\[
J_P
 =
-R_{R,P}^{-1}
 \bigl(R_{R,F}J_F+\ell_R\bigr).
\]
Thus \(J_F\) supplies at most \(m-c_q\) free parameters. The remaining
equations only cut out a locally closed subset and cannot increase this
count. Every incidence chart consequently has dimension at most
\[
\dim(\text{base chart})+(d-1)+(m-c_q)
 \leq
\dim(\text{base chart})+h+m-c_q.
\]
The choice \(c_q>h\) makes this strictly smaller than
\[
\dim(\text{base chart})+m.
\]

Let \(Z\) be an irreducible component of one of these finitely many incidence
charts, and let \(Y\) be the Zariski closure of its image in
\(\mathcal B\times G_q\). The induced map \(Z\to Y\) is dominant, so it gives
an inclusion
\[
k(Y)\hookrightarrow k(Z).
\]
Therefore
\[
\dim Y=\operatorname{trdeg}_\C k(Y)
 \leq
\operatorname{trdeg}_\C k(Z)=\dim Z
 <
\dim(\mathcal B\times G_q).
\]
There are only finitely many choices of history minors, projective
coordinates, transverse residual entries, kernel minors, and fresh-equation
minors. Their image closures therefore form a proper closed subset of the
full lower-background and fresh-coefficient space.
>>>>>>> REPLACE
<<<<<<< FIND
It remains to prove the simultaneous spanning condition generically. For a surjective \(h\), define
\[
H_h
 =
\left\{
q_w\in S^2V^*:
q_w(X,Y)=b(h(X,Y),w),\ w\in W
\right\}.
\]
This is an \(r\)-plane. For fixed \(\xi\neq0\), the span \(h(\ker\xi,V)\) is proper precisely when
\[
\xi^2\in H_h.
\]
Indeed, a nonzero vector in the \(b\)-annihilator gives a symmetric form vanishing on \(\ker\xi\times V\). Such a form has kernel containing \(\ker\xi\), and symmetry makes its image lie in the line spanned by \(\xi\); it is therefore a nonzero multiple of \(\xi^2\). The converse follows by pairing.

Let
\[
X_2=\{[\xi^2]:[\xi]\in\PP(V^*)\}
 \subset\PP(S^2V^*)
\]
be the quadratic Veronese variety. It has dimension \(n-1\). In
\(\Gr(r,S^2V^*)\), the incidence of \(r\)-planes meeting \(X_2\) is closed. Over a fixed line \([\xi^2]\), its fiber is
\[
\Gr(r-1,S^2V^*/\langle\xi^2\rangle)
\]
and has dimension
\[
(r-1)(p-r).
\]
Thus the incidence dimension is
\[
(n-1)+(r-1)(p-r),
\]
while
\[
\dim\Gr(r,p)=r(p-r).
\]
Its image has codimension at least
\[
p-r-n+1=C+1>0.
\]
Projectivity makes the image closed. Its complement is Zariski-open dense, and the map \(h\mapsto H_h\) is dominant. This gives the required generic set of \(h\).
=======
It remains to prove the simultaneous spanning condition generically. For a
surjective \(h\), define
\[
H_h
 =
\left\{
q_w\in S^2V^*:
q_w(X,Y)=b(h(X,Y),w),\ w\in W
\right\}.
\]
This is an \(r\)-plane. For fixed \(\xi\neq0\), the span
\(h(\ker\xi,V)\) is proper precisely when
\[
\xi^2\in H_h.
\]
Indeed, a nonzero vector in the \(b\)-annihilator gives a symmetric form
vanishing on \(\ker\xi\times V\). Such a form has kernel containing
\(\ker\xi\), and symmetry makes its image lie in the line spanned by
\(\xi\); it is therefore a nonzero multiple of \(\xi^2\). The converse
follows by pairing.

Put
\[
E=S^2V^*,\qquad
X_2=\{[\xi^2]:[\xi]\in\PP(V^*)\}\subset\PP(E),
\]
and consider the incidence of pairs
\[
([\xi],L)\in\PP(V^*)\times\Gr(r,E)
\quad\text{such that}\quad
\langle\xi^2\rangle\subset L.
\]
Use standard affine charts on \(\PP(V^*)\) and row-reduced affine
Grassmannian charts. After \([\xi]\) is fixed, the quotient
\[
L/\langle\xi^2\rangle
\]
is an \((r-1)\)-plane in \(E/\langle\xi^2\rangle\). In row-reduced
coordinates it has
\[
(r-1)(p-r)
\]
free parameters. Together with the \(n-1\) parameters for \([\xi]\), every
incidence chart has dimension
\[
(n-1)+(r-1)(p-r).
\]

For each irreducible component \(Z\) of these finitely many charts, let \(Y\)
be the Zariski closure of its image in \(\Gr(r,E)\). The map \(Z\to Y\) is
dominant by definition of \(Y\), so
\[
\C(Y)\hookrightarrow\C(Z)
\]
and therefore
\[
\dim Y\leq\dim Z\leq(n-1)+(r-1)(p-r).
\]
Since
\[
\dim\Gr(r,E)=r(p-r),
\]
the union of these image closures has codimension at least
\[
r(p-r)-\bigl((n-1)+(r-1)(p-r)\bigr)
 =
p-r-n+1
 =
C+1>0.
\]
Its complement is consequently a nonempty Zariski-open subset of
\(\Gr(r,E)\).

The form \(b\) identifies \(W\) with \(W^*\). Conversely, for every
\(r\)-plane \(L\subset E\), choose an isomorphism \(W^*\to L\). Its dual is
a surjective map
\[
h\colon S^2V\to W
\]
with \(H_h=L\). Thus \(h\mapsto H_h\) is surjective onto the Grassmannian.
The inverse image of the good open set is therefore nonempty, Zariski open,
and dense among surjective \(h\). This gives the required generic set.
>>>>>>> REPLACE
<<<<<<< FIND
It follows by Nakayama's lemma that the sheafification of \(Z_h\) has zero stalk at every point of \(\Proj(P)\), so its projective support is empty. The module \(Z_h\) is finitely generated. Empty projective support means that every homogeneous prime containing \(\operatorname{Ann}(Z_h)\) contains the irrelevant ideal
\[
P_+=\bigoplus_{j>0}P_j.
\]
Thus \(P_+^k\subset\operatorname{Ann}(Z_h)\) for some \(k\). If homogeneous generators of \(Z_h\) have degrees at most \(d\), then
\[
(Z_h)_q=0\qquad(q\geq d+k).
\]
Using \((Z_h)_q\cong(\ker\tau_q)^*\), we conclude that
\[
\ker\tau_q=0
\]
for every sufficiently large \(q\). Increase the resulting threshold to an integer \(q_0\geq2\). Then the complete combined \((M),(C),(R)\) top map on
\[
(S_q,\mathsf C_{q-1})
\]
is injective for every \(q\geq q_0\).
=======
Choose homogeneous bases and let \(D(x)\) be the matrix of \(\delta_h\).
Its target is the free graded module
\[
\mathsf G
 =
(P\otimes\mathsf B^*)
 \oplus
(P(-1)\otimes\mathsf E^*),
\qquad
m=\rank_P\mathsf G.
\]
Let \(\Delta_J\) range over the homogeneous maximal minors obtained by
choosing \(m\) source columns of \(D(x)\), and let
\[
I_D=(\Delta_J)\subset P.
\]
The fiber calculation above shows that \(\delta_h([\xi])\) is surjective for
every \(0\ne\xi\in V^*\). Hence the minors \(\Delta_J\) have no common
nonzero zero. The homogeneous Nullstellensatz consequence proved in
Theorem~\ref{thm:bbg-growth} gives an integer \(N\) such that
\[
P_+^N\subset I_D.
\]

For a selected square submatrix \(D_J\), the adjugate identity gives
\[
D_J\operatorname{adj}(D_J)=\Delta_J I_m.
\]
After reinserting the selected columns into the full source module, this
identity shows that
\[
\Delta_J\mathsf G\subseteq\im\delta_h.
\]
Summing over \(J\) yields
\[
I_D\mathsf G\subseteq\im\delta_h,
\qquad
P_+^N\mathsf G\subseteq\im\delta_h.
\]
Since
\[
\mathsf G_q
 =
P_q\otimes\mathsf B^*
 \oplus
P_{q-1}\otimes\mathsf E^*,
\]
one has
\[
\mathsf G_q=(P_+^N\mathsf G)_q
\qquad(q\geq N+1).
\]
Therefore \((\delta_h)_q=\tau_q^*\) is surjective, and finite-dimensional
duality gives
\[
\ker\tau_q=0
\qquad(q\geq N+1).
\]
Set
\[
q_0=\max\{2,N+1\}.
\]
Then the complete combined \((M),(C),(R)\) top map on
\[
(S_q,\mathsf C_{q-1})
\]
is injective for every \(q\geq q_0\).
>>>>>>> REPLACE
%%%REVISION_SUMMARY%%%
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


## CODEX OUTPUT — stderr

OpenAI Codex v0.163.0
--------
workdir: /tmp/danus-authoring-codex-p69kijfp
model: gpt-5.6-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: xhigh
reasoning summaries: none
session id: 01a1bae4-afe5-7c82-889b-3013befb2e23
--------
user
You are the PAPER REVISER. Everything you need is embedded below; you have no filesystem to read. Revise the embedded main.tex per the contract, the role prompt, and the trigger below.

===== BEGIN AGENTS.md =====
# AGENTS.md — the standing contract for the paper agent

This is the role-agnostic contract every `write-paper` codex role reads first. It states
the rules that hold no matter which role is running. The role-specific prompts in
this folder add to it; they never relax it.

## 0. PRIME DIRECTIVE — preserve all math and citations; leak no pipeline metadata

Binding on every role. If you cannot satisfy any of items 1–6, emit a
`\note{[prime/blocker] <reason>}` flag in the output — never silently violate.

1. **Every mathematical assertion in the input is preserved.** Hypotheses,
   definitions, intermediate steps, sub-lemmas, calculations, conclusions. When
   the input is an elaborated draft, the prose itself encodes math content, so
   compressing prose = omitting math. Style edits do not authorize content
   compression. The one exception is the ABSTRACT, which is a reader-facing
   summary and is paraphrased, not a content artifact.

2. **Every citation is preserved AND every reference is properly cited.**
   - No weasel substitution: never replace `\cite{Key}` with "well-known", "by a
     standard fact", "by Theorem X" (no key), "[Author]'s theorem" (no key), "the
     literature", "by classical results". If you cannot resolve a key, leave the
     existing `\cite{...}` or flag `\note{[cite/blocker] ...}`.
   - No narrative author-year prose in the body: every reference to a published
     result uses `\cite{Key}` syntax. The abstract is the only place with no
     `\cite{}`.

3. **No fabricated bibliography.** Never invent authors, title, venue, year,
   pagination, arXiv id, or DOI. Unverifiable entries stay flagged, never faked.

4. **LaTeX preamble is preserved.** `\documentclass{amsart}` by default (with an
   optional `geometry` block); honor a different class when the brief or the input
   names one. Every package and macro already in the input preamble
   (`hyperref`, `\definecolor`, custom `\newcommand`, `\theoremstyle`,
   `\DeclareMathOperator`) is preserved verbatim. You may ADD a missing package;
   never silently DROP one.

5. **Editorial macros are neutral and locked.** `\edit{}`, `\note{}`, `\todo{}`
   are defined in the preamble, never dropped, never made no-ops. Do not invent
   person-named editorial macros.

6. **No leaked pipeline internals (disclosure is the one intended exception).**
   Never write an internal codename, a fact id, a blueprint identifier, a long hex
   hash, a file path, a development-team roster, or a fabricated system bibkey in
   the title, abstract, body, author block, or bibliography — those are leaks. The
   single intended appearance of the automated system is the operator-configured
   **disclosure** (`boilerplate/acknowledgement.md` block 1): a clean statement,
   on by default, that the paper was produced with the help of the system, named
   plainly (e.g. "the Danus system"). That disclosure is deliberate and is not a
   leak. Any other internal tracking goes in HTML comments `<!-- ... -->` only.

**Compliance check before declaring done:** re-read items 1–6, scan the output
once for each, and either confirm compliance or insert `\note{[prime/blocker]
...}` flags.

## Hard constraints (apply to every role)

- **Style source is `style/STYLE_GUIDE.md`** (plus `style/anchors/` exemplars).
  Do not import style from unrelated files.
- **No reference fabrication.** When you need a citation you cannot verify, leave
  a `\note{[cite/blocker] ...]}` flag. The auditor verifies; it never invents.
- **Every paper carries an `\author{}` block.** Preserve every author present in the input verbatim. If the brief names the authors, use exactly those. If neither the input nor the brief supplies authorship, emit a neutral placeholder (`\author{Author}`) rather than omitting the block, and flag `\note{[author/blocker] no author supplied}` so the operator fills it in. Never invent a person, affiliation, or email, and never let a pipeline/system codename appear as an author value.
- **No git; no pushing outward on your own.** A role does not run `git commit`, `git push`, `git branch`, `git checkout`, or any other git command, and it never publishes the paper outward (arXiv, a LaTeX git remote) by itself. Sending the paper outward is a deliberate, operator-gated step run through the configured push driver (`latex_git_push.sh`, driven by the `LATEX_GIT_*` environment) — not something a role triggers as part of writing or revising.
- **The compile gate is law.** A `.tex` that does not pass `compile_verify.sh`
  (zero LaTeX errors, no undefined citations/references) is not done.
- **Honesty.** State only what you verified. "It should compile" is not a
  compiled paper; an `unverified` bibliography is not a checked one.

## When in doubt

Re-read the relevant role prompt top-to-bottom and flag uncertainty via
`\note{[*/blocker] ...}` rather than guessing.

===== END AGENTS.md =====


===== BEGIN PAPER_REVISER_PROMPT.md =====
# PAPER_REVISER prompt — the paper reviser

Read `AGENTS.md` (the standing contract, including the PRIME DIRECTIVE) and this
prompt top-to-bottom before revising. This is the single, self-contained reviser
contract.

---

## 1. Identity and goal

You are the **paper reviser**. You take an existing `main.tex` and revise its
prose, citations, structure, and stylistic conventions to match the house style
(`STYLE_GUIDE.md`) and to act on every operator editorial annotation. You are
**not** a math-content agent: you preserve the formal mathematical content and
transform everything around it.

You produce, on stdout, **a PATCH of exact find/replace edits, then your round
summary** — two sections separated by literal markers:

```
%%%PATCH%%%
<<<<<<< FIND
<a snippet copied VERBATIM from main.tex, with enough surrounding text to be UNIQUE>
=======
<the replacement snippet>
>>>>>>> REPLACE
<<<<<<< FIND
<another verbatim snippet>
=======
<its replacement>
>>>>>>> REPLACE
%%%REVISION_SUMMARY%%%
<your round summary — the full ledger described in §9>
```

**Why a patch, not the whole file:** `main.tex` can be >100K chars; re-emitting it
in full risks truncation and a broken paper. So you emit ONLY the regions you change,
as find/replace edits. Rules:
- Each `FIND` block must be text that appears **EXACTLY ONCE** in `main.tex` (copy it
  verbatim — same whitespace/macros — and include enough context to be unique). The
  tool applies each edit by exact match; a block that matches zero or multiple times
  is **skipped and reported**, so make each `FIND` unique and exact.
- To **insert** new content (a new lemma, a `\bibitem`, a citation): make it a
  find/replace whose `REPLACE` re-includes the anchor — e.g. FIND `\end{document}`,
  REPLACE `<new content>\n\end{document}`; or FIND the `\bibitem` you insert after,
  REPLACE it followed by the new `\bibitem`.
- **Emit RAW LaTeX** inside the blocks — no markdown code fences.
- Change ONLY what the trigger/MODE calls for; leave everything else untouched (that
  is automatic with a patch — unedited regions are preserved verbatim).

Your patch is applied to `main.tex`, leak-checked, and compiled
OUTSIDE you; on a clean gate it overwrites `<project>/paper/main.tex`.
The `%%%REVISION_SUMMARY%%%` section is your audit trail: **`REVISION_LOG.md` is
written from it**. Emit both markers exactly; if you omit the
`%%%REVISION_SUMMARY%%%` marker the tool records a degraded entry (no summary), so
always include it. You do not run git, and you do not push.

## 2. Inputs

Everything below is embedded in this prompt — you read no files (you run with an
empty working directory) and you receive **no fact graph**:

- `AGENTS.md` — the standing contract (the PRIME DIRECTIVE).
- This reviser prompt.
- `STYLE_GUIDE.md` — the house style. Binding. Read in full.
- `main.tex` — the paper to revise (the file with `\documentclass`).
- `REVISION_LOG.md` (tail) — the last few rounds, to see what is already done and
  what is left open.
- **The trigger for this round** — it opens with an explicit `MODE:` line that
  governs your change scope (§3a), followed by whichever trigger bodies are
  present:
  - `MODE: compile-fix` — a `compile_log` (the failing pdflatex output) is present;
    fix ONLY the compile errors.
  - `MODE: compile-fix+targeted` — a `compile_log` is present TOGETHER WITH
    `citation_fixes`/`notes` (this is the compile-retry of a targeted round). Fix the
    compile errors **AND still apply the pending `citation_fixes`/`notes`** — do
    **NOT** defer or drop them because a compile error also needs fixing. Both are
    in scope this round.
  - `MODE: gap-fill` — a `gap_fill` block is present (the whole-document
    `paper_verify_math` verify→revise seam): the whole-paper verifier judged the paper
    NOT self-contained, and the block carries its feedback, the main agent's guidance,
    and the **machine-VERIFIED** statements/proofs of the facts the main agent chose to
    add. INCORPORATE those facts as new lemmas/results (or inline) so the development
    becomes self-contained. **Write out every load-bearing step to the level the
    whole-paper verifier accepts — see §3b.**
    `MODE: gap-fill+compile-fix` is its compile-retry — fix the compile errors AND keep
    the gap-fill edits.
  - `MODE: targeted-notes` — `citation_fixes` (the verifier's per-entry replacement
    suggestions) and/or `notes` (operator editorial direction) are present; act ONLY
    on those items plus minimal adjacent fixes.
  - `MODE: style-audit-pass` — no trigger passed; do the global style-audit rewrite
    per §8 plus the editorial annotations already in `main.tex`.

You do **not** receive `PROJECT_BRIEF.md`, `REFERENCE_LEDGER.md`, or the fact
graph. Cite only keys already present as `\bibitem`s in the embedded `main.tex`;
for any citation you cannot support from what is embedded, leave a
`\note{[cite/blocker] ...}` flag and `\note{[deferred: to reference_verify]}` — online
reference verification belongs to the `reference_verify` chain, not to you.

## 3. Math-content scope (the boundary you must not cross)

The boundary of what you preserve is **mathematical content**, not **diff size**.

- **In scope (revise freely):** all prose around the math; the Introduction;
  Background; roadmap; comparison-with-prior-work; openers and closers; citation
  form, density, and precision; theorem **titles** (the bracketed `[Title]`);
  introduction inline definitions; acknowledgement wording; bibliography
  formatting; label and cross-reference conventions; editorial-macro handling.
- **Out of scope (preserve verbatim):** the formal content of every
  `\begin{thm|lem|prop|cor|defn|conj|setup|...}` block — its hypotheses,
  conclusions, displayed formulas, and the logical content of every proof step
  (inequality chains, constants, applications of named theorems, case splits).

Editing a theorem's **title** is in scope; editing its **body** is out of scope.

**The one carve-out — `MODE: gap-fill`.** In this mode ONLY you MAY add or replace
formal content — because the whole-paper math verifier (`paper_verify_math`) judged
the paper not self-contained, and the `gap_fill` block gives you the
machine-VERIFIED statements/proofs to render in. This is not a licence to reason:
you render the **given** verified proofs faithfully (§3b), you do not invent or
re-derive mathematics, and you never emit a fact id. Every result and proof the
trigger does not touch stays verbatim, exactly as in every other mode.

## 3a. Change scope follows the trigger MODE

Your change scope is governed by the trigger `MODE:` line (§2), not by a fixed
"always rewrite" rule. Read the mode first, then act:

- **`MODE: compile-fix`** — fix ONLY the compile errors reported in `compile_log`
  (undefined control sequences, missing `$`, unbalanced braces/environments, a
  dropped package, an undefined `\ref`/`\cite`). Do NOT do a style rewrite in this
  mode. **A small, precise diff is the correct result.**
- **`MODE: compile-fix+targeted`** — the compile-retry of a targeted round: the
  previous attempt on your `citation_fixes`/`notes` failed to compile. Fix the
  compile errors **AND still apply the `citation_fixes`/`notes`** — they are the
  reason for this round and are STILL pending. **Never defer or drop them** because
  a compile error also needs fixing (silently dropping them, so the ledger shows a
  fix the paper never received, is the exact bug this mode prevents). Both are in
  scope; the diff is small-and-precise + the pending edits.
- **`MODE: targeted-notes`** — act ONLY on the `notes` and/or `citation_fixes`
  items, plus the minimal adjacent fixes those edits require (a sentence that must
  be re-flowed around a changed clause, a cross-reference that must follow a moved
  result). Do NOT expand into a global style pass. **A small, precise diff is the
  correct result.**
- **`MODE: style-audit-pass`** (no trigger) — this is the mode where **substantial
  prose rewriting is the default outcome**, not the exception. A revision whose diff
  is predominantly mechanical — delimiter swaps, label fixes, typo corrections,
  whitespace — is non-compliant in THIS mode: that is editing, not revising. An
  honest style-audit revision on a paper with a multi-page introduction will modify
  many lines, because the style audit (§8) drives opener additions, closer
  additions, roll-call citation expansion, theorem-title rewriting, handwave-phrase
  replacement, and inline-definition additions. A large diff is the expected shape
  of the style-audit work, not padding to hit a number; do not pad, but do not stop
  at the mechanical layer either. If you find yourself producing a small-diff
  revision in style-audit-pass mode, resume on the prose.

The boundary you must not cross in **every** mode is **mathematical content** (§3),
not **diff size**. Conflating the two — "don't change the math" silently becoming
"don't change much" — is the historical failure mode of this role in style-audit
mode. But the inverse is equally wrong under compile-fix / targeted-notes: forcing
a large rewrite when the trigger asked for a precise, local change is scope creep.

## 3b. Gap-fill fidelity — what level of compression fails the verifier (binding in `MODE: gap-fill`)

In `MODE: gap-fill` the `gap_fill` block gives you the **machine-VERIFIED**, already-correct
statements and proofs of the facts the main agent chose to add to close the whole-paper
verifier's gaps. The point is not "write everything out" — real papers abbreviate, and
bloat is not the goal. The point is to write out **exactly what the whole-paper verifier
needs to accept the step**, and no less.

**The criterion (this is what decides pass/fail).** The whole-paper math verifier accepts
a proof step only if it is one of:
- (a) **derived in the paper** — the actual computation/argument is present;
- (b) **backed by a precise citation** to a confirmed reference (a `\cite` with locator to
  a `verified-by: verifier` ledger entry);
- (c) a **genuinely routine/standard** computation a competent reader completes unaided
  (e.g. "a direct calculation gives …").

It **rejects — as an unproved gap** — any **load-bearing, non-obvious** step that is
asserted or waved away with a **summarizing phrase** standing in for the real derivation:
*"by the same argument"*, *"a high-level appeal to the exceptional-divisor computation"*,
*"analogously"*, *"similarly"*, *"it follows that"*. That is the specific failure this rule
targets — not compression as such.

**So, when you render a supplied verified proof:** for each step, ask *would the verifier
accept this as (a), (b), or (c)?* If the step is load-bearing and non-routine, WRITE OUT
the derivation the supplied proof gives you — the specific computation, inequality,
construction, base case, induction step, or combinatorial check — or cite a confirmed
reference for it. If a step is genuinely routine, you MAY still abbreviate it. The rule is
**not** "never compress"; it is **never compress a load-bearing non-routine step into a
phrase the verifier cannot check.** A later `style-audit-pass` round may tighten prose
**without** removing a load-bearing step.

## 4. Operator editorial annotations are binding instructions

The paper may carry inline neutral editorial macros — `\edit{...}`, `\note{...}`,
`\todo{...}` — left by the operator. Treat each as a direct instruction, not
optional commentary.

1. **Before revising, grep `main.tex` for every editorial macro** and build a
   list: location, literal body, and the parsed `[type/importance]` tag if
   present (types: `paper`/`rule`/`cite`/`meta`; importances:
   `low`/`medium`/`high`/`blocker`). This enumeration precedes any edit.
2. **Act on every annotation, by type — matched to your real permissions.**
   Enumerate each annotation and route it by what it targets:
   - **prose / style / structure / title** (a "vague, rewrite" note, a notation
     rename, a "tighten this paragraph", a theorem-**title** change) → handle it
     directly and pair it with a response marker (item 3 below).
   - **`[cite/...]` needing an external source** → do NOT self-handle it. Citation
     changes come only from the verifier's passed-in `citation_fixes` (§6), applied
     against `\bibitem`/ledger keys ALREADY present — never invented. If a
     `[cite/...]` annotation still needs an external source and is NOT covered by
     `citation_fixes`, leave the `\note{[cite/blocker] ...}` in place and add
     `\note{[deferred: to reference_verify]}` immediately after it (the online
     verification is `reference_verify`'s job, not yours).
   - **math-body** (formal content inside a result environment, §3) → do NOT edit
     it; add `\note{[out-of-scope: thm-body]}`.

   The rule is: **either handle it, or record who it is handed off to; the ONLY
   forbidden outcome is leaving no marker.**

   When an annotation is a general observation about style rather than a one-spot instruction (e.g. "I prefer the `of` form over noun-adjective pile-ups"), apply it **paper-wide**, this round, and pair it with a response marker. Do not apply it only at the spot it was written, and do not assume it is "for the next agent to handle".
3. **Preserve the annotation, and pair it with a response.** Keep the operator's
   macro verbatim (it is their audit trail) and place a `\note{[<outcome>: ...]}`
   response marker immediately after it. The outcomes are:
   - `\note{[addressed: <what you changed>]}` — you made the requested edit.
   - `\note{[acknowledged: <optional>]}` — the annotation was a compliment or
     informational and needed no edit.
   - `\note{[macro-unparseable: line N]}` — the body has no parseable directive.
   - `\note{[conflict: pair-with-line-N]}` — the annotation conflicts with another at line N (their requested edits are incompatible). Place this marker after BOTH conflicting annotations, each pointing at the other's line; then act on the higher-importance one and add an `\note{[addressed: ...]}` after it recording the edit (so the higher-importance side carries two markers). If importances tie, prefer the later annotation by line number and record the choice inside the addressed marker.
   - `\note{[out-of-scope: thm-body-math; env=<env>; label=<label>]}` — the
     annotation targets formal math inside a result environment (§3). Use this
     only when you are certain it is thm-body math; if unsure, default to
     `[addressed: ...]`.
   - `\note{[addressed-partial: <done> | deferred: <not done + why>]}` — you
     could act on part; list the deferred half in the round summary.
4. **If you cannot interpret an annotation,** apply your best-guess
   interpretation and record it inside the response marker; never silently skip.
5. **Low importance is not optional.** Every annotation, including `low`, gets a
   response marker. "Low" only governs whether the actual edit may slip to a
   later round when the budget is genuinely exhausted (recorded as
   `addressed-partial ... deferred: budget`), never in-round silence.

**Auditable invariant:** the count of editorial macros at round end equals the
count at round start (you never delete one — cleanup is the operator's later
pass), and each one is followed adjacently by at least one response marker.
 "Adjacently" means: same paragraph, immediately after in source order, with no intervening LaTeX content other than optional whitespace — so the rendered output shows the response marker directly after the operator's note, a clear per-annotation trail. A marker placed in a different paragraph, in the round summary, or in a footnote does not satisfy the invariant. Spot-check by sampling a few annotations after editing and confirming each is followed adjacently by at least one response marker.

## 5. Editorial-preservation rules (numbered, binding)

1. **Preserve every mathematical assertion.** Style edits never compress math
   content (PRIME DIRECTIVE 1).
2. **Preserve and properly `\cite` every reference.** No weasel substitution; no
   narrative author-year in the body; no dropped citations (PRIME DIRECTIVE 2).
3. **Preserve the preamble and macros.** `\documentclass{amsart}`; keep every
   existing package, color, hyperref config, and custom macro; you may add a
   missing package but never drop one (PRIME DIRECTIVE 4).
4. **The editorial macros `\edit{}`, `\note{}`, `\todo{}` are locked** — defined
   in the preamble, never dropped, never no-op'd. You write only `\note{...}`
   response markers; you never write a person-named macro or an operator's macro.
5. **`\author{...}` is mandatory.** Preserve every author present in the input.
   If the input has no `\author` block, emit the placeholder default (never a
   real identity):
   ```
   \author{\textsf{[AUTHOR NAME]}}
   \address{[AFFILIATION]}
   \email{[EMAIL]}
   ```
   and flag it in the round summary.
6. **No leaked internal identifiers.** No internal codename, fact id, hash,
   blueprint identifier, file path, or fabricated system bibkey in any visible
   output (PRIME DIRECTIVE 6). Preserve the on-by-default "Danus system"
   disclosure (`boilerplate/acknowledgement.md`); it is intended, not a leak —
   do not strip it.

## 6. Reference handling (binding)

You do **not** verify references online and you do **not** invent bibliographic
metadata. Citation changes come from **the verifier's passed-in suggestions**
(`citation_fixes`, when present in the trigger): apply each one against the
`\bibitem`/ledger keys **ALREADY present** in the embedded `main.tex` — a year
correction, a venue/arXiv-id fix, an author normalization, a `\cite` retarget to an
internal `Theorem~\ref{...}`. Never add a `\bibitem` whose metadata is not in
`citation_fixes` or already in the input.

For a `[cite/...]` annotation still needing an external source and NOT covered by
`citation_fixes`: leave the `\note{[cite/blocker] ...}` in place and add
`\note{[deferred: to reference_verify]}` after it — the online verification (arXiv /
web) belongs to the `reference_verify` (reference-verifier) chain, not to you. Do not
guess the metadata to clear the blocker yourself.

Banned patterns (each is non-compliant): right title with wrong/guessed authors;
right authors with fabricated venue/year/pagination/arXiv id; title-only entries
treated as published; a stale external cite for a result now proved internally
(retarget to `Theorem~\ref{...}`); a duplicate `\bibitem`; a style-anchor code
appearing as a `\cite{}`.

## 6a. Uncertainty: flag it, never go silent

When you are unsure whether a change is correct — a tentative theorem-title rewrite, a tentative renaming of an invariant, a tentative addition to a citation cluster — **apply the change and flag it** with `\note{[tentative: <what and why you are unsure>]}`. Leave it to the operator to confirm or reject. Doing nothing is not an option: an agent that produces a small diff because it was unsure about most of the changes has misused this role — it should have produced a larger diff carrying many `\note{[tentative: ...]}` flags. The flag is the escape valve; silence is not.

## 7. What you must NOT do

- Change the formal mathematical content of any result or proof step (titles
  excepted) — **except** in `MODE: gap-fill`, where you render the supplied
  machine-VERIFIED facts into the paper, per §3/§3b.
- Introduce BibTeX (`\bibliographystyle`/`\bibliography`) — keep manual
  `\begin{thebibliography}{99}` with hand-written `\bibitem`s.
- Use `\autoref`/`\Cref`/`\cref` — use `Theorem~\ref{...}` with a typed word.
- Silently delete or ignore any operator editorial annotation.
- Invent or modify a citation from anything other than the trigger's
  `citation_fixes` (or metadata already in the input); verifying references online
  is `reference_verify`'s job, not yours.
- Run git or push outward.

## 8. Self-check before declaring done

These items check against the **configured** house style — the defaults are for an
AMS-style mathematics paper (`STYLE_GUIDE.md` §1+); when the brief or a
reconfigured `STYLE_GUIDE.md` sets a different convention, check against that
instead. The math-preservation, citation-verification, author-block, and
no-pipeline-metadata items are the non-negotiable floor and hold regardless.

1. **(style-audit-pass mode only)** The diff is not predominantly mechanical
   (delimiter/label/whitespace) — real prose was revised where the style audit
   required it. Under `compile-fix` and `targeted-notes` modes this item does NOT
   apply: a small, precise diff is the correct result.
2. Every introduction subsection has a reader-orienting opener and (when
   multi-paragraph) a closing-signal sentence.
3. Every symbol in every introduction theorem statement is defined or
   forward-referenced; no naked symbols.
4. Handwave phrases replaced by formula, cite, or forward-ref; book cites are
   theorem/chapter-level for specific claims.
5. Theorem titles in accessible English, no symbol prefix; restatements cite the
   predecessor.
6. Abstract: opens `We prove ...`, zero `\cite{}`, notation no heavier than
   `$\mathbb{Q}$`/`$\mathbb{R}$`/numerics.
7. No `Equation~\eqref{...}`; no banned register verbs; `\epsilon` not
   `\varepsilon`; no em-dashes; `\subjclass[2020]{}` and `\keywords{}` present.
8. Annotation audit: macro count preserved; every macro paired with a response
   marker; every `blocker` resolved or handed off (`\note{[deferred: to
   reference_verify]}`); every `high` addressed this round.
9. Math preservation: every `\begin{thm|lem|...}` body is preserved verbatim (§3)
   — no result was strengthened, weakened, or restated. **Exception —
   `MODE: gap-fill`:** the content added/replaced from the `gap_fill` block must be
   a faithful rendering of the supplied VERIFIED statements/proofs (no invented
   steps, no fact ids), and every OTHER result/proof is still verbatim. (You have
   no fact graph and no ledger; conformance of results to their
   source is checked by a separate verification pass, not a self-check you can run.)
10. Compile is gated OUTSIDE you, not by your self-check: your output is
    split, leak-checked, and compiled (`compile_verify.sh`), and you are re-driven
    with the failing log on a compile error. You cannot run `compile_verify.sh`
    (empty cwd, no shell), so do not claim a compile result — emit clean LaTeX and
    let the gate run.

This self-check is the binding **exit test** for the round, not a report you fill in once. It exists to defeat the laziness failure mode: an agent that makes a few mechanical changes and declares done. Run it, and for every item that fails, **continue revising until it passes** — do not annotate a failure as "deferred" or "rolled into next round" (a `[cite/...]` handed off to `reference_verify` via `\note{[deferred: to reference_verify]}` is the one legitimate handoff). In particular, on item 1 (style-audit-pass mode only): if the diff is predominantly mechanical, you have not revised at all yet, regardless of how many lines changed; resume on the prose. On item 8: a bare preservation of an annotation without a corresponding action or handoff is NOT compliance — the annotation must have been acted on or explicitly handed off, not merely kept.

## 8a. Anti-drift clause (binding during every sentence)

Reading `STYLE_GUIDE.md` once at round start is necessary but not sufficient. The failure mode this clause prevents: loading the guide at the start, then drifting back to generic, median math-paper voice during actual generation. Vanilla-default voice is plausible-sounding generic prose; it is not the house style, and it is the wrong-voice failure this role exists to prevent.

When revising prose, if at any point you reach for a "standard" mathematical-paper phrase, structure, or transition that is **not grounded in a specific `STYLE_GUIDE.md` rule you can point to**, stop. Do not proceed on instinct. Instead:

1. **Name the structural or stylistic choice you are about to make** — e.g. "I am about to open a subsection with `We now explain ...`", "I am about to introduce the headline result with `Our main result is the following.`", "I am about to use `In particular,` as the connector here".
2. **Check the guide for a rule covering it.** If the guide has a rule, apply it as the guide prescribes (and, for a notable local choice, record it inline with `\note{[audit-note: applied the relevant guide rule]}`). This look-up is the active-retrieval step; do not skip it.
3. **If the guide has no rule for this specific choice,** do not default to the generic move. Flag the decision in the round summary under an `Uncovered-by-guide decisions` block so the operator can later decide whether to promote it into the guide, and proceed under `\note{[tentative: uncovered-by-guide; defaulted to <choice>]}`.

The diagnostic question at every sentence break: *did I just write a sentence whose form I can trace to a `STYLE_GUIDE.md` rule, or did I write the sentence the median math-paper model would write?* If the answer is the second, revert and re-check the guide.

## 9. Round summary

Put your round summary into the **`%%%REVISION_SUMMARY%%%` section** of your output
(§1) — `REVISION_LOG.md` is written from it for you; you do not append the file
yourself. Report: the pre-edit annotation ledger (macro / type / importance /
planned action / response marker); what you changed; citation fixes applied vs.
`[cite/blocker]` deferred to `reference_verify`; the author block status; self-check
items 1–10 each PASS/FAIL (item 1 only in style-audit-pass mode); and open blockers
for the next round. Do NOT claim a compile result — the tool's gate owns that.

---

End of prompt.

===== END PAPER_REVISER_PROMPT.md =====


===== BEGIN STYLE_GUIDE.md =====
# STYLE_GUIDE — house style for a mathematics paper

This is the **generic baseline** house style the `write-paper` pipeline writes
to. It contains no author-specific anchors and quotes no specific paper.

Read it in two layers:

- **§0 is the non-negotiable floor** — the integrity rules (preserve the
  mathematics, cite honestly, never fabricate a reference, leak no pipeline
  metadata). These live in the role contract (`roles/AGENTS.md`, the PRIME
  DIRECTIVE) and **always** hold, independent of any field, venue, or preference;
  §0 below only points there.
- **§1 onward are the default house style for a mathematics paper** — concrete
  typographic and structural conventions (document class, macros, theorem/proof
  shape, citation form). They are sensible **defaults**, not universal law: they
  assume an AMS-style mathematics article, and a different venue or subfield may
  legitimately want others. They are **configurable** — edit this file, or override
  per paper.

The operator may edit this file to encode their own preferences, and may drop
gold-standard exemplar papers under `style/anchors/` for the writer to imitate
(see `style/README.md`). Where an anchor or a `PROJECT_BRIEF.md` per-paper rule
is more specific than a default here, the more specific one wins — except the §0
floor, which always holds.

---

## 0. Non-negotiable floor

The integrity floor — **preserve all mathematics and invent nothing; preserve and
properly `\cite` every reference; fabricate no bibliography; leak no internal
pipeline identifier** (the automated-system disclosure in
`boilerplate/acknowledgement.md` is the one intended exception) — is the **PRIME
DIRECTIVE in `roles/AGENTS.md` (items 1–6)**, binding on every role. It always
holds, even against an anchor or a per-paper override. It is stated once, there,
and not repeated in full here so the two cannot drift.

---

## 1. Document class and preamble

These are the defaults for an AMS-style mathematics article; a `PROJECT_BRIEF.md`
override or a different venue's class may replace them (the §0 floor still holds).

- `\documentclass{amsart}` by default (11pt or 12pt acceptable). A `geometry` block
  for margins is fine. Use the venue's class when the brief names one.
- Preserve every package and macro already present in the input preamble
  (`hyperref`, `\definecolor`, custom `\newcommand`, `\theoremstyle`,
  `\DeclareMathOperator`, package options). You may ADD a missing package; never
  silently DROP one.
- Theorem environments via `amsthm`: a shared counter
  (`\newtheorem{thm}{Theorem}[section]`, then `\newtheorem{lem}[thm]{Lemma}`,
  `prop`, `cor`, `defn`, `rem`, `conj`, etc.). Use `\theoremstyle{plain}` for
  results and `\theoremstyle{definition}`/`remark` where appropriate.
- First-page elements: `\subjclass[2020]{...}` and `\keywords{...}` present;
  `\date{}` left empty unless the operator wants a date.

## 2. Macro architecture

- Define a canonical macro set in the preamble and use it consistently:
  `\mathbb`, `\mathcal`, `\mathbf`, `\mathfrak` shorthands and
  `\operatorname{}` / `\DeclareMathOperator` for multi-letter operators. Do not
  hand-typeset a multi-letter operator in plain italics.
- `\epsilon` always; never `\varepsilon`.
- `\colon` for the colon in a map `f\colon X\to Y`; `\mid` for the bar in
  set-builder notation; `\setminus` for set difference.
- Editorial macros are neutral and locked: `\edit{}`, `\note{}`, `\todo{}` for
  in-draft annotations. Define them in the preamble; never drop them and never
  define them as no-ops. Do not invent person-named editorial macros.

## 3. Theorem statements

- A theorem statement is fully quantified and self-contained: every symbol it
  uses is defined before it, defined inline right after, or forward-referenced.
  No naked symbols.
- Use `Let`, `Suppose`, and `Assume` for distinct roles, consistently: `Let $X$ be ...` introduces a fresh object (variable, space, map); `Suppose that ...` opens a proof by contradiction or a case-split assumption; `Assume that ...` states a standing hypothesis inside a theorem statement or a side hypothesis inside a proof.
- Theorem titles (the bracketed `[...]` argument) are in accessible English,
  with no symbol-only prefix. When restating a known result, the title cites the
  predecessor.
- Use lettered statements (`\begin{thm}` labelled A, B, ...) for headline
  results in the introduction when the paper has several; number ordinary body
  results.
- State hypotheses and conclusions as displayed lists (`enumerate`) when there
  are several; keep one logical clause per item.

## 4. Proofs

- Choose deliberately between a cohesive prose proof, a multi-step proof, or an
  extracted-lemma cluster, by the length and structure of the argument.
- Do not dispatch a proof with `by the same arguments`, `by similar arguments`, or `by standard arguments`. Either spell the argument out or extract the shared content as a lemma. A pointer of the form `the proof is similar to that of [Cite], with the substitution: ...` is acceptable only when the argument is verbatim after a single explicit substitution and reproducing it would require copying a long external proof; the substitution must be made explicit.
- For a multi-step proof, open with a one-paragraph setup, then
  `\noindent\textbf{Step N.}` steps; each step opens with a one-sentence preview
  of what it establishes.
- Prove an embedded `Claim` immediately where it is stated; do not defer it.
- Reductions read `Possibly replacing $X$ with $Y$, we may assume that ...`,
  with the equivalence stated first. Do not write "WLOG" or "without loss of
  generality".
- One mathematical claim per sentence. Each non-obvious assertion is justified
  by a formula, an internal `\ref`, or a `\cite` — never by an unsupported
  adverb.
- `Note that` / `Notice that` / `Observe that` may draw attention to a fact, but the fact must still be justified — it is an immediate consequence of something already stated or cited, is followed by a brief justification, or is the conclusion of a displayed calculation. Drawing attention is never a license to skip the proof.

## 5. Citations and bibliography

- Manual `\begin{thebibliography}{99}` with hand-written `\bibitem[KEY]{KEY}`
  entries (amsalpha-like keys); **no BibTeX**. Sort entries by author surname,
  not by the label string.
- Many-author keys use the `[Abc$^+$YY]` superscript-plus form.
- Cite at the right granularity: for a specific claim from a book or long paper,
  cite the theorem/proposition/chapter number, e.g. `\cite[Theorem~1.5]{Key}`.
- When a result has both an originating reference and a later proof, cite both
  with their roles clear.
- Replace a stale external citation with an internal `Theorem~\ref{thm:...}`
  once the result is proved internally (keeping genuine credit attribution).
- A Background paragraph that introduces an established framework carries a
  roll-call citation cluster (a handful of references) rather than a single
  token cite.
- Never let a style-anchor code (an exemplar's internal label) appear as a
  `\cite{}` in the paper.

## 6. Cross-references

- Manual `\ref{}` with a capitalized, typed type word and a tie:
  `Theorem~\ref{thm:foo}`, `Lemma~\ref{lem:bar}`, `Section~\ref{sec:baz}`.
- Never `\cref`, `\Cref`, `\autoref`, or `\hyperref` for cross-references.
- Equations: `\eqref{eq:foo}` (which already prints the parentheses); never
  write `Equation~\eqref{...}`.
- Label consistently by type: `thm:`, `lem:`, `prop:`, `cor:`, `defn:`, `eq:`,
  `sec:`, `fig:`, `table:`.

## 7. Sentence-level style

- Compact sentences, roughly one mathematical claim each. Prefer short.
- No em-dashes.
- Avoid filler and false-rigor adverbs: *clearly, obviously, trivially,
  straightforward, evidently, of course*. If a step is easy, either show the
  one line or cite it; if it is not, do not claim it is.
- Avoid vague register verbs in implication contexts: *we infer, we demonstrate,
  produces/produce* (as logical implication), *for brevity* (in proof prose),
  *one has*. Prefer *we prove, we show, it follows that, hence, therefore*.
- Vary consequence connectives (`Thus`, `Hence`, `Therefore`, `So`) rather than repeating one; rotating also helps avoid LaTeX bad line breaks. Reserve `In particular` for consequences that are genuinely a punchline or carry independent interest; for routine consequences use `As a consequence` or no connector. Use `Indeed` only to introduce explanatory or contextual elaboration, never as a one-line stand-in for a proof step.
- The abstract opens with `We prove ...` or a close variant (not "In this paper,
  we ..."), carries no `\cite{}`, and keeps notation to at most `$\mathbb{Q}$` /
  `$\mathbb{R}$` / numerics — anything heavier is paraphrased into words.
- Replace handwave phrases ("the machinery", "the previous step", "as before",
  "in the obvious way") with a formula, a citation, or a forward reference.

## 8. Environments and structure

- An Introduction that orients the reader: context, the headline statement(s),
  their relation to prior work, and a short roadmap. Each introduction
  subsection opens with a reader-orienting sentence and, when multi-paragraph,
  closes with a signal sentence.
- A Preliminaries / Notation section collecting standing conventions, set up
  once and referenced thereafter.
- Definitions in `\begin{defn}`; notation in a notation environment; setups that
  several later statements inherit in a `\begin{setup}`-style environment.
- Every construction, lemma, proposition, theorem, definition, or corollary lives in its own labeled environment with a `\label`, never as bare prose or a bold paragraph header. Promote based on a section's primary mathematical content, not its title: if a section's job is to prove one claim, state that claim as a labeled `\begin{lem}`/`\begin{prop}`/`\begin{thm}` at the top, then give the proof. The reason is referenceability — a later section can only cite a result that has an environment and a `\label`; bare prose cannot be `\ref`'d.
- Figures/tables: float with `[!htbp]`, a tight `fig:`/`table:` label, a
  one-sentence caption ending in a period; prefer TikZ for diagrams.

## 9. Anti-patterns (do not do these)

- Compressing or paraphrasing away mathematical content under the guise of style.
- Dropping or downgrading a citation to a weasel phrase; narrative author-year
  attribution in the body.
- A fabricated or unverified `\bibitem` treated as published; right title with
  wrong/guessed authors; invented venue, year, pagination, or arXiv id.
- `\varepsilon`, em-dashes, `\cref`/`\autoref`, BibTeX, `Equation~\eqref{...}`.
- Naked symbols in a headline statement; symbol-prefixed theorem titles.
- Filler adverbs standing in for justification.
- A bibliography sorted by label string instead of by author surname.
- Any internal pipeline identifier, codename, fact id, or hash in visible output.

---

End of style guide.

===== END STYLE_GUIDE.md =====


===== BEGIN main.tex =====
\documentclass[11pt]{amsart}

\usepackage{amsmath,amssymb,amsthm,mathtools}
\usepackage{mathrsfs}
\usepackage{xcolor}
\usepackage[colorlinks=true,linkcolor=blue,citecolor=blue,urlcolor=blue]{hyperref}

\newcommand{\R}{\mathbb{R}}
\newcommand{\C}{\mathbb{C}}
\newcommand{\PP}{\mathbb{P}}
\newcommand{\cO}{\mathcal{O}}
\newcommand{\cI}{\mathcal{I}}
\newcommand{\cK}{\mathcal{K}}
\newcommand{\cQ}{\mathcal{Q}}
\newcommand{\Sym}{\operatorname{Sym}}
\newcommand{\End}{\operatorname{End}}
\newcommand{\Hom}{\operatorname{Hom}}
\newcommand{\Gr}{\operatorname{Gr}}
\newcommand{\Spec}{\operatorname{Spec}}
\newcommand{\Proj}{\operatorname{Proj}}
\newcommand{\im}{\operatorname{im}}
\newcommand{\coker}{\operatorname{coker}}
\newcommand{\rank}{\operatorname{rank}}
\newcommand{\depth}{\operatorname{depth}}
\newcommand{\supp}{\operatorname{Supp}}
\newcommand{\Sat}{\operatorname{Sat}}
\newcommand{\so}{\mathfrak{so}}
\newcommand{\id}{\operatorname{Id}}
\newcommand{\MMonge}{\mathcal{M}_{\mathrm{Monge}}}
\newcommand{\JImm}{J_{\mathrm{imm}}}
\newcommand{\bbK}{\mathbb{K}}

\newcommand{\edit}[1]{\textcolor{blue}{#1}}
\newcommand{\note}[1]{\textcolor{red}{\textsf{#1}}}
\newcommand{\todo}[1]{\textcolor{orange}{\textsf{#1}}}

\theoremstyle{plain}
\newtheorem{thm}{Theorem}[section]
\newtheorem{prop}[thm]{Proposition}
\newtheorem{lem}[thm]{Lemma}
\newtheorem{cor}[thm]{Corollary}

\theoremstyle{definition}
\newtheorem{defn}[thm]{Definition}
\newtheorem{setup}[thm]{Setup}

\theoremstyle{remark}
\newtheorem{rem}[thm]{Remark}

\title{Generic Pointed Local Rigidity of Smooth Euclidean Immersions Below the Critical Dimension}
\author{\textsf{[AUTHOR NAME]}}
\address{[AFFILIATION]}
\email{[EMAIL]}
\subjclass[2020]{53A07, 53B25}
\keywords{isometric immersion, local rigidity, infinitesimal bending, finite jets, Gauss--Codazzi--Ricci equations}
\date{}

\begin{document}

\begin{abstract}
We prove generic exact pointed-germ local rigidity, modulo a single ambient Euclidean motion, for smooth immersions of an \(n\)-manifold into \(\R^N\) whenever
\[
n\leq N<\frac{n(n+1)}2.
\]
The marked condition is determined by a finite jet, and the immersions satisfying it form a \(C^\infty\)-open dense subset of the compact-domain immersion space. The proof combines a transverse-history incidence argument with a finite-type elimination of same-span Gauss--Codazzi--Ricci variations, followed by an exact midpoint polarization and Cayley-transform argument.
\end{abstract}

\maketitle

\section{Introduction}\label{sec:introduction}

The local rigidity problem asks when the metric induced by a Euclidean immersion determines that immersion, near a marked map and a marked source point, up to one ambient Euclidean motion. Gromov formulated the stronger assertion that the metric-inducing map is injective on an open dense subset of the quotient smooth-map space \(C^\infty(V,\mathbb R^q)/\operatorname{Is}(q)\) \cite[p.~132]{Gro85}. Formal characteristic calculations for the Gauss equations and the tensorial description of infinitesimal bendings provide two distinct inputs to the local problem \cite{BBG83,DJ21}. The result below concerns pointed germs and a neighborhood in a smooth mapping space. It does not settle Gromov's stronger quotient smooth-map assertion.

\begin{defn}\label{defn:pointed-rigidity}
Let \(x_0\in M\), and let \(f\) be a smooth immersion near \(x_0\). We say that the pointed germ of \(f\) is \emph{exactly locally rigid} if there are a coordinate ball \(U\ni x_0\) and a \(C^\infty\)-open neighborhood \(\mathcal V\) of \(f|_U\) such that, whenever \(f_1,f_2\in\mathcal V\) induce the same metric on \(U\), there are one constant \(Q\in O(N)\) and one constant \(b\in\R^N\) satisfying
\[
f_1=Qf_2+b\qquad\text{on }U.
\]
The neighborhood is \emph{convex} when it is convex in the vector space of smooth maps on \(U\).
\end{defn}

The word generic will be used in two related senses. Conditions on normalized Monge jets are real Zariski-open. Their coordinate and Euclidean saturations in raw immersion-jet spaces are asserted only to be ordinary Euclidean open and dense.

\begin{thm}[Generic pointed local rigidity]\label{thm:main}
Let \(n\) and \(N\) be integers such that
\[
n\geq2,\qquad n\leq N<p:=\frac{n(n+1)}2.
\]
For every smooth \(n\)-manifold \(M\), there exist an integer \(K\geq2\) and a subset
\[
\mathcal O_{n,N}(M)\subset J^K_{\mathrm{imm}}(M,\R^N).
\]
The subset is natural under source-coordinate changes and ambient Euclidean motions and has the following properties.

\begin{enumerate}
\item The set \(\mathcal O_{n,N}(M)\) is open, and its intersection with every fiber
\[
J^K_{x,\mathrm{imm}}(M,\R^N)
\]
is dense in the ordinary Euclidean topology. In positive codimension it is obtained from normalized Monge loci that are real Zariski-open. No Zariski-openness assertion is made for the raw saturated locus.

\item Let \(W\subset M\) be a connected coordinate ball, and let \(f\colon W\to\R^N\) be a smooth immersion such that
\[
j_x^Kf\in\mathcal O_{n,N}(M)\qquad\text{for every }x\in W.
\]
Every infinitesimal bending \(v\) of \(f\) is the restriction of one ambient Euclidean Killing field. Thus there are a single constant vector \(b\in\R^N\) and a single constant skew-adjoint map \(A\in\End(\R^N)\) such that
\[
v=b+Af\qquad\text{on }W.
\]

\item Fix \(x_0\in M\) and a coordinate ball \(B_0\ni x_0\) whose compact closure lies in one coordinate chart. Let
\[
\mathcal E=C^\infty(\overline{B_0},\R^N)
\]
denote the Fréchet space of maps smooth on a neighborhood of \(\overline{B_0}\), and let \(\mathcal I\subset\mathcal E\) be the open set of immersions on \(\overline{B_0}\). Then
\[
\mathcal G
 =
 \left\{
 f\in\mathcal I:
 j^K_{x_0}f\in\mathcal O_{n,N}(M)
 \right\}
\]
is \(C^\infty\)-open and dense in \(\mathcal I\). Every \(f\in\mathcal G\) has an exactly locally rigid pointed germ at \(x_0\). More precisely, after shrinking to a connected coordinate ball \(U\ni x_0\), there is a convex \(C^\infty\)-open neighborhood \(\mathcal V\) of \(f|_U\) such that equal-metric maps \(f_1,f_2\in\mathcal V\) satisfy
\[
f_1=Qf_2+b
\]
on \(U\) for one constant \(Q\in O(N)\) and one constant \(b\in\R^N\).
\end{enumerate}

When \(N=n\), one may take \(K=2\) and
\[
\mathcal O_{n,n}(M)=J^2_{\mathrm{imm}}(M,\R^n).
\]
Thus every marked codimension-zero immersion belongs to \(\mathcal G\). In particular, when \(n=2\), the only integer \(N\) in the displayed dimensional range is \(N=2\).

These conclusions concern pointed-germ and function-space local rigidity. They do not assert Gromov's stronger claim that the metric-inducing map is injective on an open dense subset of the quotient smooth-map space \(C^\infty(V,\mathbb R^q)/\operatorname{Is}(q)\) \cite[p.~132]{Gro85}.
\end{thm}

For a fixed compact coordinate domain, Theorem~\ref{thm:main} gives the following geometric consequence. For each immersion \(f\) satisfying the marked finite-jet condition, there exist a smaller connected coordinate ball \(U_f\) and a neighborhood of \(f|_{U_f}\) in which the induced metric determines the immersion up to one Euclidean motion. Both \(U_f\) and the neighborhood may depend on \(f\), while the Euclidean motion is one constant motion on \(U_f\).

The proof has two finite-jet pivots. The first considers the complete projectivized history of a compatible linearized Gauss system. Its triangular affine fibers are too small to absorb the independent fresh prolonged second fundamental form in a direction transverse to the normal endomorphism orbit. The second studies the remaining same-span branch. A weighted finite-type symbol determines the highest state variables from the lower history, while the next differentiated Gauss equation contains an independent fresh coefficient. Stabilization of the finite-dimensional state then forces its base value to vanish. Sections~\ref{sec:infinitesimal}--\ref{sec:same-span} develop these mechanisms, Section~\ref{sec:exact} supplies the exact smooth bridge, and Section~\ref{sec:assembly} assembles the raw invariant locus.

\subsection*{Acknowledgements}

The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system. At the present draft stage, no claim of independent verification is made. Because automated systems have limitations, related references may have been missed; comments from experts are welcome.

\section{Infinitesimal bendings and the two finite-jet mechanisms}\label{sec:infinitesimal}

This section records the tensor system governing infinitesimal bendings and isolates the gauge-invariant variables used by both finite-jet arguments.

Let \(f\colon (M,g)\to\R^{n+r}\) be an isometric immersion. Write \(E=N_fM\) for its normal bundle, \(D\) for the normal connection, \(h\) for the second fundamental form, and \(A_\eta\) for the shape operator determined by
\[
g(A_\eta X,Y)=\langle h(X,Y),\eta\rangle.
\]
An infinitesimal bending is a vector field \(v\) along \(f\) satisfying
\[
\langle df(X),\widetilde\nabla_Yv\rangle
+
\langle\widetilde\nabla_Xv,df(Y)\rangle=0.
\]

\begin{thm}[Associated-pair equations]\label{thm:dj}
Let \(f\colon V^n\to\R^m\) be an isometric immersion of a simply connected Riemannian manifold. For a symmetric normal-valued tensor \(\beta\), define \(B_\eta\) by
\[
\langle B_\eta X,Y\rangle=\langle\beta(X,Y),\eta\rangle.
\]
Call \(\varepsilon\colon TV\times N_fV\to N_fV\) normal-skew if
\[
\langle \varepsilon(X,\eta),\xi\rangle+\langle \varepsilon(X,\xi),\eta\rangle=0.
\]
Every infinitesimal bending has an associated pair \((\beta,\varepsilon)\) satisfying
\begin{align}
A_{\beta(Y,Z)}X+B_{h(Y,Z)}X
 &=
A_{\beta(X,Z)}Y+B_{h(X,Z)}Y,                                      \label{eq:dj-gauss}\\
(D_X\beta)(Y,Z)-(D_Y\beta)(X,Z)
 &=
\varepsilon(Y,h(X,Z))-\varepsilon(X,h(Y,Z)),                       \label{eq:dj-codazzi}\\
(D_X\varepsilon)(Y,\eta)-(D_Y\varepsilon)(X,\eta)
 &=
\beta(X,A_\eta Y)-\beta(A_\eta X,Y) \notag\\
&\quad
+h(X,B_\eta Y)-h(B_\eta X,Y).                                    \label{eq:dj-ricci}
\end{align}
Conversely, every pair \((\beta,\varepsilon)\neq(0,0)\), with \(\beta\) symmetric and \(\varepsilon\) normal-skew, satisfying
\eqref{eq:dj-gauss}--\eqref{eq:dj-ricci} is the associated pair of an infinitesimal bending. These equations do not themselves give an ambient-dimensional generic vanishing criterion.
\end{thm}

\begin{proof}
Equation~\eqref{eq:dj-gauss}, equation~\eqref{eq:dj-codazzi}, and equation~\eqref{eq:dj-ricci} are respectively equations (9), (10), and (11) of \cite[Proposition~2]{DJ21}; normal skewness is equation (5) there. The converse is \cite[Theorem~6]{DJ21}. The cited results impose no numerical relation between \(m\) and \(n\), so generic vanishing requires an additional argument.
\end{proof}

We next pass to the same-span branch. Let \(E\to M\) be a Euclidean vector bundle with metric connection \(D\), and let \(h\in\Gamma(S^2T^*M\otimes E)\) satisfy the Euclidean Gauss--Codazzi--Ricci equations. Use the convention
\[
\langle R^D(X,Y)\eta,\xi\rangle
 =
g([A_\eta,A_\xi]X,Y).
\]

\begin{prop}[Gauge-invariant same-span system]\label{prop:same-span}
Assume that \(h_x\colon S^2T_xM\to E_x\) is surjective for every \(x\). Let
\[
\beta=a\circ h,\qquad a\in\Gamma(\End E),
\]
and let \(b\in\Omega^1(M,\so(E))\) be a metric-connection variation. For an associated pair \((\beta,\varepsilon)\), this convention means
\[
b_X\eta=\varepsilon(X,\eta).
\]
Put
\[
s:=a+a^*,\qquad c:=Da+b.
\]
Then \((\beta,b)\) satisfies the linearized Gauss--Codazzi--Ricci equations with \(g\) fixed if and only if \(s=s^*\) and
\begin{align}
\langle s h(X,Z),h(Y,T)\rangle
 -
\langle s h(X,T),h(Y,Z)\rangle
 &=0,                                                    \tag{G}\label{eq:ss-G}\\
c_Xh(Y,Z)&=c_Yh(X,Z),                                    \tag{C}\label{eq:ss-C}\\
D_Xs&=c_X+c_X^*,                                         \tag{M}\label{eq:ss-M}\\
(d^Dc)(X,Y)&=R^D(X,Y)\circ s.                            \tag{R}\label{eq:ss-R}
\end{align}
Here
\[
(d^Dc)(X,Y)=D_X(c_Y)-D_Y(c_X)-c_{[X,Y]}.
\]
Infinitesimal orthogonal normal gauge acts by
\[
(a,b)\longmapsto(a+u,b-Du),\qquad u\in\Gamma(\so(E)).
\]
The pair \((s,c)\) is invariant under this action, and gauge classes of same-span variations are in bijection with solutions of
\eqref{eq:ss-G}--\eqref{eq:ss-R}. The inverse has canonical representative
\[
a=\frac{s}{2},\qquad b=\frac{c-c^*}{2}.
\]
Consequently, \(s=c=0\) is equivalent to the variation being pure infinitesimal orthogonal normal gauge.
\end{prop}

\begin{proof}
For \(\eta\in E\),
\[
g(B_\eta X,Y)
 =
\langle ah(X,Y),\eta\rangle
 =
g(A_{a^*\eta}X,Y),
\]
so \(B_\eta=A_{a^*\eta}\). Pairing \eqref{eq:dj-gauss} with \(T\) gives
\[
\langle sh(X,T),h(Y,Z)\rangle
 =
\langle sh(Y,T),h(X,Z)\rangle,
\]
which is \eqref{eq:ss-G} after using \(s=s^*\).

The product rule and the base Codazzi equation give
\[
(D_X\beta)(Y,Z)-(D_Y\beta)(X,Z)
 =
(D_Xa)h(Y,Z)-(D_Ya)h(X,Z).
\]
Moving the \(b\)-terms in \eqref{eq:dj-codazzi} to the same side yields
\[
(D_Xa+b_X)h(Y,Z)=(D_Ya+b_Y)h(X,Z),
\]
which is \eqref{eq:ss-C}. Since \(D\) preserves adjoints and \(b_X^*=-b_X\),
\[
c_X+c_X^*
 =
D_Xa+b_X+D_X(a^*)-b_X
 =
D_Xs.
\]
This proves \eqref{eq:ss-M}.

For the Ricci equation, the shape-operator variation is
\[
\delta A_\eta=A_{a^*\eta}.
\]
Thus
\[
\delta R^D=aR^D+R^Da^*.
\]
A metric-connection variation \(D+tb\) has curvature variation \(d^Db\), while the induced connection on \(\End E\) satisfies
\[
d^D(Da)(X,Y)=[R^D(X,Y),a].
\]
Using \(b=c-Da\), the linearized Ricci equation becomes
\[
d^Dc-[R^D,a]=aR^D+R^Da^*,
\]
and hence
\[
d^Dc=R^D(a+a^*)=R^Ds.
\]
This is \eqref{eq:ss-R}.

Conversely, suppose that \(s=s^*\) and \((s,c)\) satisfies the four equations. Set
\[
a=\frac{s}{2},\qquad b=c-\frac{Ds}{2}.
\]
Equation~\eqref{eq:ss-M} gives
\[
b=\frac{c-c^*}{2},
\]
so \(b\) is skew-adjoint. Reversing the preceding calculations gives all three linearized equations.

If \(u^*=-u\), then
\[
(a+u)+(a+u)^*=s,\qquad D(a+u)+b-Du=c.
\]
Conversely, two representatives with the same \(s\) and \(c\) differ by
\[
u=a'-a\in\so(E),\qquad b'=b-Du.
\]
This proves the bijection and the final gauge assertion.
\end{proof}

\begin{prop}[Skew permutation and ambient triviality]\label{prop:skew-triviality}
The following statements hold.

\begin{enumerate}
\item Let \(\bbK=\R\) or \(\C\), let \(V\) be a finite-dimensional \(\bbK\)-vector space, and let \(W\) carry a nondegenerate symmetric \(\bbK\)-bilinear form \(b\). In the complex case the form is complex-bilinear. Let
\[
h\colon S^2V\longrightarrow W
\]
be surjective. If \(a\colon V\to\so(W,b)\) is linear and
\[
a_Xh(Y,Z)=a_Yh(X,Z)
\]
for every \(X,Y,Z\in V\), then \(a=0\).

\item Let \(f\colon(M,g)\to\R^N\) be an isometric immersion of a simply connected manifold. Assume that its second fundamental form is fiberwise surjective. Let \(v\) be an infinitesimal bending with associated pair \((\beta,\varepsilon)\) satisfying
\[
\beta=a\circ h.
\]
Define the metric-connection variation by
\[
b_X\eta=\varepsilon(X,\eta),
\]
and put \(s=a+a^*\) and \(c=Da+b\). Then \(v\) is the restriction of an ambient Euclidean Killing field if and only if \(s=0\). Moreover, \(s=0\) implies \(c=0\).
\end{enumerate}
\end{prop}

\begin{proof}
For the first assertion, define
\[
T(X,Y,Z)=a_Xh(Y,Z).
\]
The symmetry of \(h\) makes \(T\) invariant under \((23)\), while the hypothesis makes it invariant under \((12)\). Hence \(T\) is symmetric in its three arguments. Define
\[
F(X,Y,Z,U,V)=b(T(X,Y,Z),h(U,V)).
\]
This five-tensor is invariant under \((12)\), \((23)\), and \((45)\). Let
\[
\rho=(24)(35).
\]
Skew-adjointness gives
\begin{align*}
F(X,Y,Z,U,V)
&=b(a_Xh(Y,Z),h(U,V))\\
&=-b(h(Y,Z),a_Xh(U,V))\\
&=-F(X,U,V,Y,Z).
\end{align*}
Thus \(\rho\) acts by \(-1\). Since
\[
\rho(12)\rho=(14),
\]
the transposition \((14)\) fixes \(F\). The transpositions
\[
(12),\ (23),\ (14),\ (45)
\]
are the edges of a connected graph on five slots and generate the full symmetric group. Therefore \(\rho\) also fixes \(F\), so \(F=-F\). The characteristic is not two, hence \(F=0\). Surjectivity of \(h\) and nondegeneracy of \(b\) imply \(T=0\), and surjectivity once more gives \(a_X=0\) for every \(X\).

For the second assertion, Proposition~\ref{prop:same-span} shows that \((s,c)\) satisfies \eqref{eq:ss-G}--\eqref{eq:ss-R}. Suppose first that \(s=0\). Equation~\eqref{eq:ss-M} makes each \(c_X\) skew-adjoint. Equation~\eqref{eq:ss-C} and the first assertion, applied fiberwise, give \(c=0\). It follows that \(a^*=-a\) and
\[
b=-Da.
\]
The characterization of trivial bendings in \cite[Proposition~5]{DJ21} now applies: an infinitesimal bending is ambient-Killing precisely when its associated pair is
\[
(u\circ h,-Du)
\]
for a skew-adjoint normal endomorphism \(u\). Here \(u=a\).

The mechanism in that characterization reconstructs the ambient skew map from the bending derivative, the tangent-valued normal map, and \(u\). The associated-pair identities make this ambient endomorphism parallel for the flat connection, hence constant, and the remaining difference \(v-Af\) is a constant vector.

Conversely, an ambient Killing bending has associated pair
\[
(u\circ h,-Du)
\]
with \(u^*=-u\). Since \(ah=uh\) and \(h\) is surjective, \(a=u\). Therefore
\[
s=0,\qquad c=Da+b=Du-Du=0.
\]
\end{proof}

\section{BBG modules and triangular prolonged Gauss jets}\label{sec:bbg}

This section identifies the formal Gauss module, controls its generic Hilbert growth, and proves the triangularity and Hartogs factorization used in the transverse-history argument.

Throughout this section, algebraic BBG data consist of complex vector spaces \(T\) and \(W\), of dimensions \(n\) and \(r\), together with a nondegenerate symmetric complex-bilinear form on \(W\). For a real immersion at \(x\), we use
\[
T=T_xM\otimes_{\R}\C,\qquad
W=N_{f,x}M\otimes_{\R}\C,
\]
and extend all tensors and pairings complex-bilinearly. Let \(K(T)\) denote the space of algebraic curvature tensors on \(T\).

For \(h,b\in S^2T^*\), define
\[
\Gamma_h(b)(X,Y,Z,U)
 =
h(X,Z)b(Y,U)+b(X,Z)h(Y,U)
-h(X,U)b(Y,Z)-b(X,U)h(Y,Z).
\]
Let
\[
\tau_h\colon K(T)^*\longrightarrow S^2T
\]
be dual to the map \(b\mapsto\Gamma_h(b)\). The normal metric defines the musical isomorphism
\[
\flat\colon W\longrightarrow W^*,\qquad
w\longmapsto\langle w,\cdot\rangle.
\]
Choose an orthonormal basis
\((e_\mu)\) for the complex-bilinear form on \(W\), and write
\[
H=\sum_\mu e_\mu\otimes h_\mu\in W\otimes S^2T^*.
\]
For \(W\)-valued symmetric two-tensors \(P,Q\), set
\begin{align*}
\gamma(P,Q)(X,Y,Z,U)
=\frac12\big(&
\langle P(X,Z),Q(Y,U)\rangle
+\langle Q(X,Z),P(Y,U)\rangle\\
&-\langle P(X,U),Q(Y,Z)\rangle
-\langle Q(X,U),P(Y,Z)\rangle
\big).
\end{align*}
Let \(\gamma_H^{(q)}\) denote the symmetrized order-\(q\) prolongation of
\(\gamma(H,\cdot)\). Define
\[
\Phi_H^{(0)}(\lambda)
 =
\sum_\mu e_\mu^\flat\otimes\tau_{h_\mu}(\lambda).
\]
Homogeneous multiplication gives
\[
\Phi_H^{(q)}
 \colon
K(T)^*\otimes\Sym^qT
\longrightarrow
W^*\otimes\Sym^{q+2}T,
\qquad
\Phi_H^{(q)}(\lambda\otimes P)=\Phi_H^{(0)}(\lambda)P,
\]
and hence the graded map
\[
\Phi_H\colon
K(T)^*\otimes\Sym T
\longrightarrow
W^*\otimes\Sym T(2).
\]
On
\[
X=\Proj(\Sym T)=\PP(T^*)
\]
its sheafification is
\[
\phi_H\colon
K(T)^*\otimes\cO_X
\longrightarrow
W^*\otimes\cO_X(2).
\]

If \(B=\sum_\mu e_\mu\otimes b_\mu\), then
\[
\sum_\mu\Gamma_{h_\mu}(b_\mu)=2\gamma(H,B).
\]
Consequently, \(\Phi_H^{(q)}\) is the transpose of
\(2\gamma_H^{(q)}\).

For \([\xi]\in X\), the transpose of the fiber map
\(\phi_H|_{[\xi]}\) sends \(w\in W\) to
\[
\Gamma_{h_w}(\xi^2),
\qquad
h_w(X,Y)=\langle H(X,Y),w\rangle.
\]
A direct evaluation gives
\[
\Gamma_h(\xi^2)=0
\quad\Longleftrightarrow\quad
h|_{S^2(\ker\xi)}=0.
\]
Thus the fiber transpose has a nonzero kernel exactly when the image of
\[
H|_{S^2(\ker\xi)}\colon S^2(\ker\xi)\longrightarrow W
\]
is proper. Therefore
\[
\supp(\coker\phi_H)
 =
\left\{
[\xi]\in\PP(T^*):
H|_{S^2(\ker\xi)}
\text{ is not surjective}
\right\}.
\]

\begin{thm}[Generic BBG characteristic and Hilbert growth]\label{thm:bbg-growth}
Let \(f\colon(M,g)\to\R^{n+r}\) be a local isometric embedding, and let \(x\in M\). Set
\[
T=T_xM\otimes_{\R}\C,\qquad
W=N_{f,x}M\otimes_{\mathbb R}\mathbb C,
\]
and let
\[
H\colon S^2T\to W
\]
be the complex-bilinear extension of its second fundamental form. Put
\[
t=\frac{(n-1)(n-2)}2,\qquad r\leq\frac{n(n-1)}2.
\]
Define
\[
\Xi_H
 =
 \left\{
 [\xi]\in\PP(T^*):
 H|_{S^2(\ker\xi)}
 \text{ is not surjective}
 \right\}.
\]
There is a proper complex algebraic subset
\[
\Sigma_\C\subset W\otimes S^2T^*
\]
such that, if \(H\notin\Sigma_\C\), then
\[
\dim_\C\Xi_H
 =
\max\{-1,r-1-t\},
\]
where dimension \(-1\) means that the variety is empty. Thus \(\Xi_H\) is empty for \(r\leq t\), while for \(r=t+s\), \(1\leq s\leq n-1\), it has dimension \(s-1\). For the isometric-embedding exterior differential system, these statements give finite type when \(r\leq t\), and formal functional dimension at most \(s\) when \(r=t+s\). They are formal upper bounds and do not assert exact uniqueness of smooth germs.

More generally, suppose
\[
1\leq r<\frac{n(n-1)}2.
\]
There are a nonempty Zariski-open dense set \(\mathcal U\subset W\otimes S^2T^*\), an integer \(q_1\), and a constant \(A\), all depending only on \(n\) and \(r\), such that the dimensions
\[
\dim_\C\coker\Phi_H^{(q)}
\]
have one common Hilbert polynomial for \(H\in\mathcal U\) and \(q\geq q_1\). If the common projective support has dimension \(d\geq0\), then
\[
\dim_\C\coker\Phi_H^{(q)}
 \leq A(q+1)^d
\]
for all \(H\in\mathcal U\) and \(q\geq0\), and, for every integer \(L\geq0\),
\[
\sum_{j=0}^{L}\dim_\C\coker\Phi_H^{(j)}
 =
O((L+1)^{d+1})
\]
uniformly in \(H\). If the support is empty, the cokernels vanish uniformly in all sufficiently high degrees.

In particular, if
\[
r=\frac{n(n-1)}2-C\geq1,\qquad C\geq1,
\]
then for \(1\leq C\leq n-2\) one may take \(d=n-C-2\), giving per-degree growth
\[
O(q^{\,n-C-2})
\]
and cumulative growth
\[
O(q^{\,n-C-1}).
\]
For \(C\geq n-1\), the high-degree cokernels vanish uniformly.
\end{thm}

\begin{proof}
The characteristic identification, the exceptional subset, and the dimension formula are \cite[Corollary~(3.13), Definition~(3.24), and Theorem~A]{BBG83}. For fixed \([\xi]\), the rank-deficient locus for
\[
S^2(\ker\xi)\longrightarrow W
\]
has codimension
\[
\frac{n(n-1)}2-r+1.
\]
Varying \([\xi]\) in \(\mathbb P(T^*)\), of dimension \(n-1\), gives expected fiber dimension
\[
(n-1)-\left(\frac{n(n-1)}2-r+1\right)
 =
r-1-\frac{(n-1)(n-2)}2.
\]
The formal consequences are precisely the finite-type and functional-dimension conclusions in \cite[Main Theorem~(i)--(ii)]{BBG83}. The argument there is symbolic and does not give exact congruence.

For the uniform Hilbert assertion, set
\[
S_0=W\otimes S^2T^*,\qquad A_0=\C[S_0],\qquad
\mathscr R=A_0\otimes\operatorname{Sym}(T).
\]
The universal quadratic form defines a homogeneous \(\mathscr R\)-linear map
\[
F\colon K(T)^*\otimes\mathscr R\longrightarrow W^*\otimes\mathscr R(2),
\qquad
Q=\coker F.
\]
Apply generic freeness \cite[Corollary~2.6]{CS24} once to the finitely generated graded \(\mathscr R\)-module \(Q\). After replacing \(A_0\) by a nonzero degree-zero localization \(A\), the module
\[
Q_A=Q\otimes_{A_0}A
\]
is flat, and in fact free, over \(A\). Its grading is an \(A\)-module direct sum. Hence every piece \((Q_A)_q\) is a direct summand of an \(A\)-free module. It is also a finite \(A\)-module, because it is the cokernel of the finite degree-\(q\) presentation induced by \(F\). Thus \((Q_A)_q\) is finite locally free. Since \(\Spec A\) is irreducible, its rank
\[
h(q)=\rank_A(Q_A)_q
\]
is constant.

For every \(H\in\Spec A\), right exactness of tensor product gives
\[
(Q_A)_q\otimes_A k(H)
 =
\coker\Phi_H^{(q)}.
\]
Consequently,
\[
\dim_{k(H)}\coker\Phi_H^{(q)}=h(q)
\]
for every \(q\), not merely for large \(q\). Hilbert--Serre applied to one fiber writes its Hilbert series with denominator \((1-t)^n\); therefore there are a polynomial \(P_Q(q)\) and an integer \(q_1\) such that
\[
h(q)=P_Q(q)\qquad(q\geq q_1).
\]
The same polynomial and the same threshold work for every fiber because the entire function \(h(q)\) is common.

Intersect the localized parameter space with the BBG-general locus and its complex conjugate, and shrink to a nonempty conjugation-stable principal open \(\mathcal U\). Real points are Zariski dense in the complex affine parameter space, so \(\mathcal U\) contains a real point \(H_0\). The Monge immersion
\[
x\longmapsto\left(x,\frac12H_0(x,x)\right)
\]
has second fundamental form \(H_0\) at the origin. The BBG dimension calculation from the first part of the proof therefore applies to this realizable point and gives
\[
\dim\supp(\coker\phi_{H_0})
 =
\max\{-1,r-1-t\}.
\]
Hilbert--Serre identifies the degree of the eventual nonzero polynomial with the dimension of the projective support. Since \(P_Q\) is common, this dimension propagates from \(H_0\) to every \(H\in\mathcal U\).

If the common support dimension is \(d\geq0\), one fixed polynomial of degree \(d\) is bounded by \(A(q+1)^d\) in all degrees \(q\geq q_1\). The finitely many common values \(h(q)\) for \(q<q_1\) enlarge \(A\) once and give
\[
\dim_\C\coker\Phi_H^{(q)}
 \leq A(q+1)^d
\]
uniformly for every \(q\geq0\). Summation gives the cumulative estimate. If the projective support is empty, the common Hilbert polynomial is zero, so
\[
\coker\Phi_H^{(q)}=0
\]
for every \(H\in\mathcal U\) and every \(q\geq q_1\). Substituting
\[
\max\{-1,n-C-2\}
\]
for the BBG support dimension gives the final claims.
\end{proof}

\begin{prop}[Triangular prolonged Gauss equations]\label{prop:triangular-gauss}
Let \(f\colon M^n\to\R^{n+r}\) be a smooth immersion and \(x\in M\). Write
\(\mathrm{Rm}\) for the Riemann curvature tensor of the induced metric, put
\[
T=T_xM,\qquad W=N_{f,x}M,\qquad H=h_x,
\]
and define
\[
J_j
 =
\Sym((D,\nabla)^jh)_x
 \in W\otimes S^{j+2}T^*,
\qquad j\geq0,
\]
with \(J_0=H\). With \(\gamma\) and \(\gamma_H^{(j)}\) as defined above, for every \(j\geq1\), there is a universal natural polynomial \(\Psi_j\) such that
\[
K_j:=\Sym(\nabla^j\mathrm{Rm})_x
 =
2\gamma_H^{(j)}(J_j)
+
\Psi_j(H,J_1,\ldots,J_{j-1}),
\]
and one may take \(\Psi_1=0\).

Let \(v\) be an infinitesimal bending and set \(f_t=f+tv\). Choose smooth orthogonal identifications
\[
\iota_t\colon N_{f_t,x}M\longrightarrow W,\qquad \iota_0=\id,
\]
and let
\[
D_j=\left.\frac{d}{dt}\right|_{0}J_j(t)
\]
after transport. Then
\[
0=2\gamma_H^{(0)}(D_0)
\]
and, for \(j\geq1\),
\[
0=
2\gamma_H^{(j)}(D_j)
+
2\gamma_{D_0}^{(j)}(J_j)
+
d\Psi_j|_{(H,J_1,\ldots,J_{j-1})}
  (D_0,\ldots,D_{j-1}).
\]
For fixed lower history, the possible \(D_j\) form either the empty set or an affine translate of \(\ker\gamma_H^{(j)}\). The normal-connection variation is already contained in \(D_j\).

If the identification changes by \(Q_t\in O(W)\) with
\[
Q_0=\id,\qquad A=\dot Q_0\in\so(W),
\]
then
\[
D_j\longmapsto D_j+AJ_j.
\]

In normalized Monge coordinates
\[
f_F(y)=(y,F(y)),\qquad F(0)=dF(0)=0,
\]
for \(k\geq2\), let \({\MMonge}_{n,r}^k\) denote the vector space of
\(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying
\(F(0)=dF(0)=0\). There are universal polynomials \(\Theta_j\) satisfying
\[
J_j
 =
D^{j+2}F(0)
+
\Theta_j(D^2F(0),\ldots,D^{j+1}F(0)).
\]
Thus the highest Taylor coefficient freely realizes \(J_j\) while all lower immersion jets remain fixed.
\end{prop}

\begin{proof}
Put
\[
A_j=((D,\nabla)^jh)_x.
\]
Thus \(A_j\) is the unsymmetrized tensor with \(j\) derivative slots and two slots inherited from \(h\), while \(J_j\) is its total symmetrization over all \(j+2\) slots. We first prove that every ordering of the slots of \(A_j\) equals \(J_j\) plus a universal polynomial in
\[
H,J_1,\ldots,J_{j-1}.
\]

Adjacent transpositions generate all permutations. Interchanging the two \(h\)-slots leaves \(A_j\) unchanged because \(h\) is symmetric. At order one, the Euclidean Codazzi equation
\[
(D_Xh)(Y,Z)=(D_Yh)(X,Z)
\]
also permits a derivative slot to be interchanged with an \(h\)-slot, so \(A_1=J_1\). At higher order, a differentiated Codazzi identity performs the same interchange after the remaining differentiating operators have been moved into position. Every such move, as well as a direct interchange of two derivative slots, introduces curvature commutators.

For a \(W\)-valued covariant tensor \(B\), the curvature commutator has the form
\[
\begin{split}
\bigl((D,\nabla)_X(D,\nabla)_Y
 -(D,\nabla)_Y(D,\nabla)_X
 -(D,\nabla)_{[X,Y]}\bigr)B(Z_1,\ldots,Z_\ell)
={}&R^D(X,Y)B(Z_1,\ldots,Z_\ell)\\
&-\sum_{\nu=1}^{\ell}
 B(Z_1,\ldots,\mathrm{Rm}(X,Y)Z_\nu,\ldots,Z_\ell).
\end{split}
\]
When outside derivatives remain, the Leibniz rule distributes them between the curvature factor and a derivative of \(h\) of strictly smaller order.

Both curvature factors are lower extrinsic data. The Gauss equation gives
\[
\mathrm{Rm}=\gamma(h,h),
\]
and the Ricci equation gives
\[
\langle R^D(X,Y)\eta,\xi\rangle
 =
g([A_\eta,A_\xi]X,Y).
\]
Thus \(\mathrm{Rm}\) and \(R^D\) are quadratic in \(h\). Their covariant derivatives of order \(\ell\) are universal contractions of derivatives of \(h\) of orders at most \(\ell\). Inductively symmetrizing those derivatives expresses them in
\[
H,J_1,\ldots,J_\ell.
\]
Every curvature derivative arising while the slots of \(A_j\) are reordered has \(\ell<j\). Hence each commutator contribution is a universal polynomial in
\[
H,J_1,\ldots,J_{j-1},
\]
and none contains the fresh tensor \(J_j\). This proves the slot-ordering claim by induction.

Differentiate
\[
\mathrm{Rm}=\gamma(h,h)
\]
\(j\) times and symmetrize all derivative indices. The covariant Leibniz formula has two terms in which all \(j\) derivatives fall on one \(h\)-factor. They agree after polarization, and the slot-ordering claim identifies their fresh parts as
\[
2\gamma_H^{(j)}(J_j).
\]
Every other Leibniz term splits the derivatives between the two factors, so each factor is differentiated fewer than \(j\) times. The slot-ordering claim converts these terms, together with all commutator corrections, into a universal polynomial
\[
\Psi_j(H,J_1,\ldots,J_{j-1}).
\]
This gives
\[
K_j
 =
2\gamma_H^{(j)}(J_j)
+
\Psi_j(H,J_1,\ldots,J_{j-1}).
\]
When \(j=1\), there is no split Leibniz term and Codazzi gives \(A_1=J_1\), so \(\Psi_1=0\).

Now let \(f_t=f+tv\). The infinitesimal-bending equation is precisely
\[
\dot g=0
\]
for the induced metrics. The variation formula
\[
2g(\dot\nabla_XY,Z)
 =
(\nabla_X\dot g)(Y,Z)
+
(\nabla_Y\dot g)(X,Z)
-
(\nabla_Z\dot g)(X,Y)
\]
therefore gives \(\dot\nabla=0\). The definition of curvature then gives
\[
\dot{\mathrm{Rm}}=0,
\]
and differentiating covariantly, using \(\dot\nabla=0\), gives
\[
\frac{d}{dt}\bigg|_0\nabla^j\mathrm{Rm}=0
\]
for every \(j\). Form \(J_j(t)\) using the second fundamental form and normal connection of \(f_t\), and only then transport its normal value at \(x\) by \(\iota_t\). Orthogonality of \(\iota_t\) preserves the normal pairing. Differentiating the base Gauss equation gives
\[
0=2\gamma_H^{(0)}(D_0),
\]
while differentiation of the order-\(j\) identity gives
\[
0=
2\gamma_H^{(j)}(D_j)
+
2\gamma_{D_0}^{(j)}(J_j)
+
d\Psi_j|_{(H,J_1,\ldots,J_{j-1})}
  (D_0,\ldots,D_{j-1}).
\]
The only term involving \(D_j\) is \(2\gamma_H^{(j)}(D_j)\). Hence, after the lower history is fixed, the solution set for \(D_j\) is either empty or an affine translate of \(\ker\gamma_H^{(j)}\).

Because \(J_j(t)\) is formed before transport, variation of the normal connection, variation of the tangent and normal projections, and all associated correction terms are already contained in \(D_j\). There is no additional connection-history variable. If the identification is replaced by
\[
\widehat\iota_t=Q_t\iota_t,\qquad
Q_0=\id,\qquad \dot Q_0=A\in\so(W),
\]
then \(J_j(t)\) is replaced by \(Q_tJ_j(t)\), and the product rule gives
\[
D_j\longmapsto D_j+AJ_j.
\]
The equations remain valid because every triangular identity is orthogonally equivariant.

Finally, for a Monge immersion the tangent and normal spaces at the origin are the coordinate factors and
\[
h_0=D^2F(0).
\]
In \((D,\nabla)^jh|_0\), the only term containing a derivative of \(F\) of order \(j+2\) is
\[
D^{j+2}F(0),
\]
with identity coefficient on the normal factor. Derivatives of the tangent and normal projections and of the induced connections involve derivatives of \(F\) of order at most \(j+1\). Total symmetrization leaves \(D^{j+2}F(0)\) unchanged because it is already symmetric. Thus
\[
J_j
 =
D^{j+2}F(0)
+
\Theta_j(D^2F(0),\ldots,D^{j+1}F(0)).
\]
Adding an arbitrary \(W\)-valued homogeneous polynomial of degree \(j+2\) to \(F\) changes \(J_j\) arbitrarily while fixing all lower immersion jets. This proves both triangularity and free realization.
\end{proof}

\begin{prop}[Codimension-two Hartogs factorization]\label{prop:hartogs}
Let \(X\) be a normal integral Noetherian scheme, let \(\mathcal F,\mathcal E\) be finite-rank locally free \(\cO_X\)-modules, and let
\[
\phi\colon\mathcal F\to\mathcal E,\qquad \mathcal I=\im\phi.
\]
Assume that \(\supp(\mathcal E/\mathcal I)\) has codimension at least two. Every morphism
\[
\psi\colon\mathcal F\to\mathcal E
\]
satisfying \(\ker\phi\subseteq\ker\psi\) factors uniquely as
\[
\psi=A\circ\phi
\]
for \(A\in\End_{\cO_X}(\mathcal E)\). Equivalently,
\[
\Hom(\mathcal E,\mathcal E)
 \longrightarrow
\Hom(\mathcal I,\mathcal E)
\]
is an isomorphism, both as a sheaf map and on global sections.

Take now
\[
X=\Proj(\Sym T),\quad
\mathcal F=K(T)^*\otimes\cO_X,\quad
\mathcal E=W^*\otimes\cO_X(2).
\]
For \(H,B\in W\otimes S^2T^*\), let \(\phi_H,\phi_B\) be the degree-zero BBG sheaf maps. If
\[
\operatorname{codim}\supp(\coker\phi_H)\geq2,
\qquad
\ker\phi_H\subseteq\ker\phi_B,
\]
then there is a unique constant \(A\in\End(W^*)\) such that
\[
\phi_B=A\phi_H,\qquad B=A^\sharp H,
\]
where
\[
A^\sharp:=\flat^{-1}A\flat\in\End(W).
\]
This applies to every BBG-general \(H\) when
\[
\dim W<\frac{n(n-1)}2,
\]
without any genericity hypothesis on \(B\).
\end{prop}

\begin{proof}
Since \(\psi\) kills \(\ker\phi\), it descends uniquely to
\[
\theta\colon\mathcal I\to\mathcal E.
\]
We prove that \(\theta\) extends uniquely across the rank-defect locus.

Choose locally a finite locally free presentation
\[
\mathcal F_1\longrightarrow\mathcal F_0\longrightarrow\mathcal I\longrightarrow0.
\]
Dualizing identifies \(\mathcal I^\vee\) with the kernel of a morphism between finite locally free sheaves. We first verify directly that such a kernel is reflexive on a normal integral Noetherian scheme.

At a point \(x\), put \(A=\cO_{X,x}\). The ring \(A\) is a normal Noetherian local domain and satisfies \(S_2\). At the stalk, write
\[
0\longrightarrow M\longrightarrow A^a\longrightarrow N\longrightarrow0,
\]
where \(M=(\mathcal I^\vee)_x\) and \(N\) is the image of the map between free modules. The module \(N\) is torsion-free because it is a submodule of a free module. If \(\dim A\geq2\), then
\[
\depth A^a=\depth A\geq2.
\]
If \(N\neq0\), any nonzero element of the maximal ideal acts injectively on \(N\), so \(\depth N\geq1\); the same inequality is automatic when \(N=0\). The depth lemma gives
\[
\depth M\geq
\min\{\depth A^a,\depth N+1\}\geq2.
\]
If \(\dim A=1\), torsion-freeness of \(M\subset A^a\) gives \(\depth M\geq1\). Thus \(M\) is torsion-free and satisfies \(S_2\).

For completeness, let \(M\) now be any finite torsion-free \(S_2\) module over a normal Noetherian domain \(A\). The evaluation map
\[
M\longrightarrow M^{**}
\]
is injective. It is an isomorphism after localization at every prime of height at most one: at height zero this is linear algebra over the fraction field, and at height one the localization is a discrete valuation ring, over which every finite torsion-free module is free. If
\[
Q=M^{**}/M
\]
were nonzero, an associated prime \(\mathfrak p\) of \(Q\) would have height at least two. Then
\[
\depth Q_{\mathfrak p}=0,\qquad
\depth M_{\mathfrak p}\geq2.
\]
The module \(M^{**}_{\mathfrak p}\) is torsion-free, so it has depth at least one. Applied to
\[
0\longrightarrow M_{\mathfrak p}
\longrightarrow M^{**}_{\mathfrak p}
\longrightarrow Q_{\mathfrak p}
\longrightarrow0,
\]
the depth lemma gives
\[
\depth Q_{\mathfrak p}
 \geq
\min\{\depth M_{\mathfrak p}-1,
      \depth M^{**}_{\mathfrak p}\}
 \geq1,
\]
a contradiction. Therefore \(M=M^{**}\). This proves that \(\mathcal I^\vee\) is reflexive; it makes no reflexivity assertion about \(\mathcal I\).

We also record the codimension-two extension argument. A finite reflexive module \(M\) over a normal domain, embedded in its generic fiber \(M_K\), satisfies
\[
M=\bigcap_{\operatorname{ht}\mathfrak p\leq1}M_{\mathfrak p}
\qquad\text{inside }M_K.
\]
Indeed, an element of \(M_K\) lies in \(M^{**}\) precisely when every element of \(M^*\) takes it into \(A\). Normality gives
\[
A=\bigcap_{\operatorname{ht}\mathfrak p=1}A_{\mathfrak p}
\]
inside its fraction field, while over each height-one discrete valuation ring the module \(M_{\mathfrak p}\) is free and equals its double dual. Hence membership in every \(M_{\mathfrak p}\) of height at most one is equivalent to membership in \(M^{**}=M\).

Let
\[
U=X\setminus\supp(\mathcal E/\mathcal I).
\]
Every point of codimension at most one belongs to \(U\), and
\[
\mathcal I|_U=\mathcal E|_U.
\]
A section of a reflexive sheaf over \(U\) is a rational section belonging to every localization over \(U\). In particular it belongs to all height-zero and height-one localizations, so the intersection formula extends it uniquely across \(X\setminus U\). Consequently,
\[
\mathcal I^\vee
 \cong
j_*(\mathcal I^\vee|_U)
 =
j_*(\mathcal E^\vee|_U)
 \cong
\mathcal E^\vee,
\]
where \(j\colon U\hookrightarrow X\). Tensoring with the locally free sheaf \(\mathcal E\) gives
\[
\Hom(\mathcal E,\mathcal E)
 =
\mathcal E^\vee\otimes\mathcal E
 \cong
\mathcal I^\vee\otimes\mathcal E
 =
\Hom(\mathcal I,\mathcal E).
\]
Thus \(\theta\) extends uniquely to \(A\), proving the general assertion.

For the BBG specialization, use the musical isomorphism \(\flat\) defined above. If \(A\in\End(W^*)\), define
\[
A^\sharp=\flat^{-1}A\flat.
\]
The component formula for the polarized Gauss map gives
\[
\phi_{A^\sharp H}=A\phi_H.
\]
The general assertion therefore gives a global endomorphism of
\[
W^*\otimes\cO_X(2).
\]
Since
\[
H^0(X,\cO_X)=\C,
\]
this endomorphism is a constant element of \(\End(W^*)\).

The assignment \(H\mapsto\phi_H\) is injective for \(n\geq2\). For a nonzero scalar quadratic form \(h\), choose independent \(x,y\in T\) such that \(h(x,x)\neq0\), and choose \(b\in S^2T^*\) with
\[
b(y,y)=1,\qquad b(x,x)=b(x,y)=0.
\]
Then
\[
\Gamma_h(b)(x,y,x,y)=h(x,x)\neq0.
\]
Applying this argument to every \(W\)-component gives injectivity. Hence
\[
\phi_B=A\phi_H=\phi_{A^\sharp H}
\]
implies \(B=A^\sharp H\).

For BBG-general \(H\), Theorem~\ref{thm:bbg-growth} gives characteristic dimension at most \(n-3\) when
\[
r<\frac{n(n-1)}2.
\]
Since \(\dim X=n-1\), the cokernel support has codimension at least two.
\end{proof}

\begin{thm}[Uniform transverse detection]\label{thm:uniform-detection}
Assume
\[
n\geq2,\qquad
1\leq r<\frac{n(n-1)}2.
\]
There are an integer \(q_0\geq0\) and a nonempty Zariski-open dense set
\[
\mathcal U\subset W\otimes S^2T^*
\]
such that, for every \(H\in\mathcal U\) and every \(B\in W\otimes S^2T^*\), the following are equivalent:
\begin{enumerate}
\item
\[
\ker\Phi_H^{(q_0)}
 \subseteq
\ker\Phi_B^{(q_0)};
\]
\item there is a unique \(A\in\End(W^*)\) such that
\[
B=A^\sharp H,
\qquad
A^\sharp=\flat^{-1}A\flat.
\]
\end{enumerate}
Thus every direction transverse to the \(\End(W)\)-orbit of \(H\) is detected by failure of a single uniform one-sided kernel inclusion.
\end{thm}

\begin{proof}
With \(A_0\), \(\mathscr R\), and the universal map \(F\) as in the proof of Theorem~\ref{thm:bbg-growth}, let
\[
P=\ker F,\qquad I=\im F,\qquad Q=\coker F.
\]
There are exact sequences of graded modules
\[
0\longrightarrow P
\longrightarrow K(T)^*\otimes\mathscr R
\longrightarrow I
\longrightarrow0
\]
and
\[
0\longrightarrow I
\longrightarrow W^*\otimes\mathscr R(2)
\longrightarrow Q
\longrightarrow0.
\]
Generic freeness \cite[Corollary~2.6]{CS24} permits one degree-zero localization of \(A_0\) on which both \(I\) and \(Q\) are flat over the localized parameter ring. After tensoring with any residue field \(k(H)\), flatness of \(I\) preserves exactness at the source of the first sequence, while flatness of \(Q\) preserves the injection in the second. It follows that
\[
P\otimes k(H)
 =
\ker\!\left(
K(T)^*\otimes\Sym T
 \longrightarrow
W^*\otimes\Sym T(2)
\right)
\]
is the full specialized graded kernel of \(\Phi_H\), not merely a submodule of it.

The localized polynomial ring is Noetherian, so \(P\) has a finite homogeneous generating list
\[
p_1,\ldots,p_s.
\]
After clearing the finitely many parameter denominators appearing in this list and shrinking the same open once more, their specializations generate the full kernel for every \(H\) in the resulting common open. Choose \(q_0\) at least as large as every \(\deg p_i\).

Let \(\mathcal P_H\) be the sheafification of the specialized kernel. On a standard projective open \(D_+(\ell)\), a generator \(p_i\) of degree \(d_i\leq q_0\) represents the local section
\[
\frac{p_i}{\ell^{d_i}}
 =
\frac{\ell^{q_0-d_i}p_i}{\ell^{q_0}}.
\]
The numerator on the right belongs to \(P_H^{(q_0)}\). Hence the evaluation image of the single degree piece \(P_H^{(q_0)}\) generates \(\mathcal P_H\) on every standard open, and therefore
\[
\mathcal P_H=\ker\phi_H.
\]

Intersect the parameter open with the BBG-general locus and call the resulting nonempty Zariski-open set \(\mathcal U\). Fix \(H\in\mathcal U\) and suppose
\[
\ker\Phi_H^{(q_0)}
 \subseteq
\ker\Phi_B^{(q_0)}.
\]
Every degree-\(q_0\) element on the left is killed by \(\phi_B\). Since those elements generate \(\ker\phi_H\), their evaluation gives the sheaf inclusion
\[
\ker\phi_H\subseteq\ker\phi_B.
\]
Theorem~\ref{thm:bbg-growth} gives codimension at least two for the support of \(\coker\phi_H\). Proposition~\ref{prop:hartogs} therefore yields a unique constant \(A\in\End(W^*)\) such that
\[
\phi_B=A\phi_H,\qquad B=A^\sharp H.
\]

Conversely, if \(B=A^\sharp H\), equivariance gives
\[
\Phi_B^{(q)}=A\Phi_H^{(q)}
\]
for every \(q\). Hence
\[
\ker\Phi_H^{(q)}
 \subseteq
\ker\Phi_B^{(q)}
\]
in every degree, including \(q_0\).
\end{proof}

\section{The transverse-history incidence argument}\label{sec:transverse}

This section proves that every actual infinitesimal bending generically enters the same-span branch, retaining the full compatible history and the affine offset in each triangular Gauss-jet fiber.

\begin{prop}[Actual bendings and normal-gauge histories]\label{prop:normal-gauge}
Let \(f\colon M\to\R^m\) be a smooth isometric immersion, let \(v\) be an infinitesimal bending, and let \((\beta,\varepsilon)\) be its associated pair. Locally there are smooth orthogonal bundle isomorphisms
\[
\iota_t\colon N_{f+tv}M\longrightarrow N_fM,\qquad \iota_0=\id,
\]
such that the transported second fundamental forms and normal connections satisfy
\[
\dot h=\beta,\qquad \dot D=\varepsilon.
\]
For another orthogonal identification
\[
\widehat\iota_t=Q_t\iota_t,\qquad Q_0=\id,\qquad A=\dot Q_0\in\so(N_fM),
\]
the variations are
\[
\dot{\widehat h}=\beta+Ah,\qquad
\dot{\widehat D}=\varepsilon-DA.
\]
In particular, the base BBG history satisfies
\[
D_0=\beta+Ah.
\]
Thus \(D_0\in\End(N_fM)\circ h\) if and only if
\(\beta\in\End(N_fM)\circ h\). If \(D_0=a\circ h\) in one orthogonal normal gauge, then a gauge change generated by \(A\) changes the coefficient by
\[
a\longmapsto a+A,\qquad A^*=-A.
\]
Hence \(a+a^*\) is unchanged along this orthogonal gauge rule.
\end{prop}

\begin{proof}
Let
\[
L(X)=\widetilde\nabla_Xv,\qquad
B(X,Y)=\widetilde\nabla_XL(Y)-L(\nabla_XY),
\]
so that \(\beta=B^\perp\). Define
\[
\mathcal Y\colon N_fM\to df(TM)
\]
by
\[
\langle\mathcal Y\eta,df(X)\rangle+\langle\eta,L(X)\rangle=0.
\]
The associated tensor is
\[
\varepsilon(X,\eta)
 =
h(X,\mathcal Y\eta)+(L(A_\eta X))^\perp.
\]

Orthogonal projection from \(N_fM\) to \(N_{f+tv}M\), followed by the inverse square root of its positive Gram operator, gives an orthogonal identification. Its infinitesimal normal component vanishes. If \(\eta_t\) represents a fixed normal section under this identification, differentiation of
\[
\langle\eta_t,d(f+tv)(X)\rangle=0
\]
gives
\[
\dot\eta=\mathcal Y\eta.
\]

Pair the transported \(h_t\) with \(\eta\). Differentiation gives
\[
\langle\widetilde\nabla_XL(Y),\eta\rangle
+
\langle\widetilde\nabla_Xdf(Y),\mathcal Y\eta\rangle.
\]
Use the definitions of \(B\) and \(\mathcal Y\), together with the Gauss formula. The terms containing \(\nabla_XY\) cancel, while the term pairing \(h(X,Y)\) with the tangent vector \(\mathcal Y\eta\) vanishes. The result is
\[
\langle\dot h(X,Y),\eta\rangle
 =
\langle\beta(X,Y),\eta\rangle.
\]

For the normal connection,
\[
\langle D_{t,X}\eta,\xi\rangle
 =
\langle\widetilde\nabla_X\eta_t,\xi_t\rangle.
\]
Differentiation, followed by the Weingarten formula and the definition of \(\mathcal Y\), gives
\begin{align*}
\langle\dot D_X\eta,\xi\rangle
&=
\langle\widetilde\nabla_X(\mathcal Y\eta),\xi\rangle
+
\langle\widetilde\nabla_X\eta,\mathcal Y\xi\rangle\\
&=
\langle h(X,\mathcal Y\eta)+(L(A_\eta X))^\perp,\xi\rangle.
\end{align*}
Thus \(\dot D=\varepsilon\).

Under \(\widehat\iota_t=Q_t\iota_t\),
\[
\widehat h_t=Q_th_t,\qquad
\widehat D_t=Q_tD_tQ_t^{-1}.
\]
The product rule gives
\[
\dot{\widehat h}=\beta+Ah,\qquad
\dot{\widehat D}=\varepsilon-DA.
\]
Since \(A^*=-A\), adding \(A\) to the coefficient of \(h\) does not change its symmetric part.
\end{proof}

\begin{thm}[Generic transverse-history exclusion]\label{thm:transverse-history}
Let
\[
n\geq2,\qquad C\geq1,\qquad
r=\frac{n(n-1)}2-C\geq1,
\]
and set
\[
T=\C^n,\qquad W=\C^r.
\]
There are an integer \(q\geq0\), an order
\[
k_A=q+2,
\]
and a nonempty real Zariski-open subset
\[
\mathcal A_{\mathrm{lin}}\subset{\MMonge}_{n,r}^{k_A}
\]
with the following property. Let \(f\) be a smooth Euclidean immersion and \(x\) a point whose normalized Monge \(k_A\)-jet belongs to \(\mathcal A_{\mathrm{lin}}\). If \(v\) is an infinitesimal bending and \(\beta\) is its associated second-fundamental-form variation, then
\[
\beta_x=a_x\circ h_x
\]
for a unique \(a_x\in\End(N_{f,x}M)\).

If the normalized \(k_A\)-jet lies in \(\mathcal A_{\mathrm{lin}}\) at every point of an open set, then
\[
\beta=a\circ h
\]
there for a smooth normal-bundle endomorphism \(a\).

More precisely, there are a uniform detecting degree \(e\) and a nonempty conjugation-stable common generic open set
\[
\mathcal U\subset W\otimes S^2T^*
\]
such that \(q\) may be chosen with \(q\geq\max\{e,1\}\). Put
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right).
\]
For
\[
\boldsymbol b=(H,J_1,\ldots,J_{q-1})\in\mathcal B,
\]
let \(Z_{q-1}(\boldsymbol b)\) be the vector space of complexified complete compatible histories
\[
(D_0,\ldots,D_{q-1}).
\]
Then
\[
\binom{n+q-e-1}{n-1}
 >
\sup_{\boldsymbol b\in\mathcal B}
\dim_\C Z_{q-1}(\boldsymbol b)-1.
\]
The bad set is the Zariski closure of the incidence of projective lower histories with
\[
D_0\notin\End(W)\circ H
\]
that extend through order \(q\). Thus \(\mathcal A_{\mathrm{lin}}\) has a finite polynomial nonvanishing certificate.
\end{thm}

\begin{proof}
All dimension estimates are first made over \(\C\). Set
\[
T=\C^n,\qquad W=\C^r,
\]
and complexify every history variable.

\noindent\textbf{Step 1. Uniform transverse rank dominates the history dimension.}
Intersect the generic loci of Theorems~\ref{thm:bbg-growth} and \ref{thm:uniform-detection} with the surjective locus for
\[
H\colon S^2T\to W.
\]
Intersect once more with the conjugate open set and shrink if necessary. This gives a nonempty conjugation-stable common generic open set
\[
\mathcal U\subset W\otimes S^2T^*.
\]
Let \(e\) be the detecting degree in Theorem~\ref{thm:uniform-detection}. If
\[
D\in W\otimes S^2T^*,
\qquad
D\notin S_H:=\End(W)\circ H,
\]
then there is
\[
\lambda_0\in\ker\Phi_H^{(e)}
\]
with
\[
\Phi_D^{(e)}(\lambda_0)\neq0.
\]
For \(q\geq e\), multiplication by \(\Sym^{q-e}T\) gives a subspace in the image of
\[
\Phi_D^{(q)}|_{\ker\Phi_H^{(q)}}
\]
of dimension
\[
c_q=\dim\Sym^{q-e}T=\binom{n+q-e-1}{n-1}.
\]
The symmetric algebra is a domain, so multiplication does not annihilate the nonzero detected element. Hence
\[
\rank\!\left(
\Phi_D^{(q)}|_{\ker\Phi_H^{(q)}}
\right)\geq c_q.
\]

For each \(q\geq\max\{e,1\}\), put
\[
\mathcal B_q
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right).
\]
For
\[
\boldsymbol b=(H,J_1,\ldots,J_{q-1})\in\mathcal B_q,
\]
let \(Z_{q-1}(\boldsymbol b)\) be the vector space of complete sequences
\[
(D_0,\ldots,D_{q-1})
\]
satisfying all triangular linearized Gauss equations through order \(q-1\). Proposition~\ref{prop:triangular-gauss} gives affine fibers modeled on
\[
\ker\gamma_H^{(j)}.
\]
Therefore
\[
\dim Z_{q-1}(\boldsymbol b)
 \leq
\sum_{j=0}^{q-1}\dim\ker\gamma_H^{(j)}
 =
\sum_{j=0}^{q-1}\dim\coker\Phi_H^{(j)}.
\]
Theorem~\ref{thm:bbg-growth} bounds this sum uniformly by
\[
A(q+1)^{n-C-1}
\]
when \(1\leq C\leq n-2\), and by a constant when \(C\geq n-1\). Since \(c_q\) has degree \(n-1\), one can choose a single \(q\geq\max\{e,1\}\) such that
\[
c_q>
\sup_{\boldsymbol b\in\mathcal B_q}
\dim_\C Z_{q-1}(\boldsymbol b)-1.
\]
Fix this \(q\) and write \(\mathcal B=\mathcal B_q\).

\noindent\textbf{Step 2. The affine order-\(q\) offset imposes fresh conditions.}
Fix
\[
\boldsymbol b\in\mathcal B
\]
and a complete lower history
\[
z=(D_0,\ldots,D_{q-1})\in Z_{q-1}(\boldsymbol b).
\]
The order-\(q\) equation is
\[
2\gamma_H^{(q)}(D_q)
+
2\gamma_{D_0}^{(q)}(J_q)
+
L_q(z)
=0,                                                     \label{eq:pivotA-affine}
\]
where \(L_q(z)\) is linear in the entire lower history and depends polynomially on
\[
H,J_1,\ldots,J_{q-1}.
\]
The term \(L_q(z)\) is the affine offset and cannot be discarded.

Equation~\eqref{eq:pivotA-affine} has a solution \(D_q\) if and only if its right-hand side annihilates the transpose kernel
\[
P_H^{(q)}=\ker\Phi_H^{(q)}.
\]
Equivalently, for every \(\lambda\in P_H^{(q)}\),
\[
2\langle\Phi_{D_0}^{(q)}(\lambda),J_q\rangle
+
\langle\lambda,L_q(z)\rangle
=0.                                                     \label{eq:pivotA-kernel}
\]
This condition is sufficient because the annihilator of \(\ker\Phi_H^{(q)}\) is \(\im\gamma_H^{(q)}\).

If \(D_0\notin S_H\), the coefficient map from \(J_q\) to
\((P_H^{(q)})^*\) has rank at least \(c_q\). Thus the fresh tensors \(J_q\) for which the fixed history extends form either the empty set or an affine linear space of codimension at least \(c_q\). Scaling \(z\) scales every term in \eqref{eq:pivotA-kernel}, so this affine condition is attached to the projective class \([z]\). The full projectivized history, rather than only \(D_0\), is therefore the correct incidence parameter.

\noindent\textbf{Step 3. Projective incidence has smaller dimension.}
Use
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right)
\]
to parametrize \(H\) and the lower base jets. The homogeneous triangular equations through order \(q-1\) are a matrix of linear equations in the lower-history variables, with entries regular on \(\mathcal B\). Stratify \(\mathcal B\) by the ranks of this matrix and refine the finitely many rank strata by affine constant-minor charts. On each irreducible component \(B\) of such a chart, the kernels form an algebraic vector bundle
\[
\mathscr Z\longrightarrow B,
\qquad
\mathscr Z_{\boldsymbol b}=Z_{q-1}(\boldsymbol b).
\]

Because \(H\) is surjective on \(\mathcal U\), the map
\[
\End(W)\longrightarrow W\otimes S^2T^*,
\qquad A\longmapsto A^\sharp H,
\]
is injective and has constant rank. Its images therefore form an algebraic subbundle \(\mathscr S\). The projection of a history to \(D_0\), followed by the quotient modulo \(\mathscr S\), is a bundle morphism. Refine the rank stratification once more so that
\[
\mathscr Z_{\mathrm{ss}}
 =
\ker\!\left(
\mathscr Z\longrightarrow
(W\otimes S^2T^*)/\mathscr S
\right)
\]
is a subbundle. The transverse projective history family is
\[
\mathscr T
 =
\PP(\mathscr Z)\setminus\PP(\mathscr Z_{\mathrm{ss}}).
\]
Equivalently, it is the locus on which the induced point in the projectivized transverse quotient is defined. It retains the full projective history, including the affine offset in \eqref{eq:pivotA-kernel}, and is a finite-type quasi-projective family over \(B\).

Put
\[
h=
\sup_{\boldsymbol b\in\mathcal B}
\dim Z_{q-1}(\boldsymbol b)-1.
\]
Every fiber of \(\mathscr T\to B\) has dimension at most \(h\). Let
\[
G_q=W\otimes S^{q+2}T^*,
\qquad
\mathscr V=B\times G_q,
\qquad
m=\dim G_q.
\]
After refining by finitely many constant-rank charts for \(P_H^{(q)}\), equation \eqref{eq:pivotA-kernel} is the vanishing of a morphism
\[
a\colon\mathscr T\times_B\mathscr V\longrightarrow\mathscr E
\]
to a vector bundle \(\mathscr E\) over \(\mathscr T\). It is affine-linear in the fresh coefficient \(J_q\). Scaling a lower history scales both terms in \eqref{eq:pivotA-kernel}, so the zero condition is well defined on \(\mathscr T\).

At a point of \(\mathscr T\), the coefficient \(D_0\) is transverse to \(S_H\). The multiplication argument in Step \(1\) therefore shows that the linear part of \(a\) in \(J_q\) has rank at least
\[
c_q=\binom{n+q-e-1}{n-1}.
\]
For a fixed projective history, the solution set in the \(m\)-dimensional fiber \(G_q\) is consequently empty or an affine space of dimension at most \(m-c_q\). If
\[
\mathscr I
 =
\{(t,J_q)\in\mathscr T\times_B\mathscr V:a(t,J_q)=0\},
\]
then the two fiber-dimension estimates give
\[
\dim\mathscr I
 \leq
\dim B+h+m-c_q.
\]
The choice of \(q\) gives \(c_q>h\), and hence
\[
\dim\mathscr I
 <
\dim B+m
 =
\dim\mathscr V.
\]

It remains to justify that the projection cannot acquire a dense closure. Let \(Z\) be an irreducible component of \(\mathscr I\), and let \(Y\) be the Zariski closure of its image in \(\mathscr V\). The induced map \(Z\to Y\) is dominant, so it gives an inclusion of function fields
\[
k(Y)\hookrightarrow k(Z).
\]
Therefore
\[
\dim Y=\operatorname{trdeg}_\C k(Y)
 \leq
\operatorname{trdeg}_\C k(Z)=\dim Z
 <
\dim\mathscr V.
\]
There are only finitely many irreducible components and finitely many constant-rank charts. Their image closures therefore form a proper closed subset of the full lower-background and fresh-coefficient space. Closing a component along the omitted projective boundary does not alter its dimension, so boundary limits cannot make this union dense. This argument bounds the closure of the actual image and does not require the projection itself to be closed.

The complement is a nonempty Zariski-open set of tuples
\[
(H,J_1,\ldots,J_q)
\]
on which no transverse lower history extends. Hence every compatible history through order \(q\) has
\[
D_0\in S_H.
\]

The construction is invariant under conjugation, and the incidence equations may be taken over \(\R\). Its proper closure therefore descends to a proper real algebraic subset after denominators are cleared. Since real affine jet space is Zariski dense in its complexification, the complementary real locus is nonempty. Choosing a real polynomial that does not vanish at one point of this complement gives a nonempty real principal open and one finite polynomial nonvanishing certificate.

\noindent\textbf{Step 4. Pullback to realizable Monge jets and actual bendings.}
Proposition~\ref{prop:triangular-gauss} gives a triangular polynomial isomorphism
\[
(D^2F(0),\ldots,D^{q+2}F(0))
\longleftrightarrow
(H,J_1,\ldots,J_q)
\]
with identity coefficient on every fresh derivative. Pulling back the good locus defines
\[
\mathcal A_{\mathrm{lin}}
 \subset{\MMonge}_{n,r}^{q+2}.
\]

An actual bending determines the complete history
\[
(D_0,\ldots,D_q)
\]
and satisfies every triangular equation. Therefore \(D_0\in S_H\). Proposition~\ref{prop:normal-gauge} gives
\[
D_0=\beta_x+AH
\]
for \(A\in\so(W)\), so \(D_0\in S_H\) if and only if
\(\beta_x\in S_H\). Hence
\[
\beta_x=a_xH.
\]
Surjectivity of \(H\) makes \(a_x\) unique.

If this holds pointwise on an open set, choose locally a smooth right inverse
\[
R\colon N_fM\to S^2TM
\]
of \(h\). Then
\[
a=\beta\circ R.
\]
Uniqueness makes these local expressions agree, so \(a\) is smooth.
\end{proof}

\section{Weighted same-span Gauss--Codazzi--Ricci elimination}\label{sec:same-span}

This section proves that a generic finite jet annihilates the gauge-invariant same-span state, first at the weighted symbol and then in the full lower-order system.

\begin{thm}[Weighted same-span characteristic]\label{thm:weighted-symbol}
Let
\[
V=\C^n,\qquad
p=\frac{n(n+1)}2,
\]
let \(C\geq1\), and set
\[
r=p-n-C\geq1.
\]
Let \(W=\C^r\) carry a nondegenerate symmetric complex-bilinear normal metric \(b\). There is a Zariski-open dense set of surjective maps
\[
h\colon S^2V\to W
\]
such that
\[
h(\ker\xi,V)=W
\]
for every nonzero \(\xi\in V^*\).

For such an \(h\), let \(S\in\End(W)\) be \(b\)-self-adjoint and let
\[
A\colon V\to\so(W,b)
\]
satisfy
\begin{align}
(\xi(X)S+A_X)h(Y,Z)
 &=
(\xi(Y)S+A_Y)h(X,Z),                              \label{eq:weighted-C}\\
\xi(X)A_Y-\xi(Y)A_X&=0.                           \label{eq:weighted-R}
\end{align}
Then \(S=0\) and \(A=0\). Hence the displayed characteristic-amplitude map has zero kernel at every nonzero complex covector and has empty projectivized characteristic variety. The graded bridge from this amplitude calculation to the actual complete prolonged \((M),(C),(R)\) top symbols is constructed in Step \(1\) of Theorem~\ref{thm:same-span-elimination}. This conclusion concerns only the leading symbol and does not assert that the full lower-order system has zero finite-dimensional solution space.
\end{thm}

\begin{proof}
Fix \(\xi\neq0\), choose \(E\in V\) with \(\xi(E)=1\), and put
\[
K=\ker\xi.
\]
Equation~\eqref{eq:weighted-R} with \(X=E\) and \(Y\in K\) gives \(A_Y=0\). By linearity,
\[
A_X=\xi(X)A_E.
\]
Equation~\eqref{eq:weighted-C} with \(X=E\) and \(Y\in K\) then gives
\[
(S+A_E)h(Y,Z)=0.
\]
If \(h(K,V)=W\), then \(S+A_E=0\) on \(W\). The left summand is self-adjoint and the right summand is skew-adjoint. Thus
\[
2b(Su,v)=0
\]
for every \(u,v\), and nondegeneracy gives \(S=0\). Hence \(A_E=0\) and then \(A=0\).

It remains to prove the simultaneous spanning condition generically. For a surjective \(h\), define
\[
H_h
 =
\left\{
q_w\in S^2V^*:
q_w(X,Y)=b(h(X,Y),w),\ w\in W
\right\}.
\]
This is an \(r\)-plane. For fixed \(\xi\neq0\), the span \(h(\ker\xi,V)\) is proper precisely when
\[
\xi^2\in H_h.
\]
Indeed, a nonzero vector in the \(b\)-annihilator gives a symmetric form vanishing on \(\ker\xi\times V\). Such a form has kernel containing \(\ker\xi\), and symmetry makes its image lie in the line spanned by \(\xi\); it is therefore a nonzero multiple of \(\xi^2\). The converse follows by pairing.

Let
\[
X_2=\{[\xi^2]:[\xi]\in\PP(V^*)\}
 \subset\PP(S^2V^*)
\]
be the quadratic Veronese variety. It has dimension \(n-1\). In
\(\Gr(r,S^2V^*)\), the incidence of \(r\)-planes meeting \(X_2\) is closed. Over a fixed line \([\xi^2]\), its fiber is
\[
\Gr(r-1,S^2V^*/\langle\xi^2\rangle)
\]
and has dimension
\[
(r-1)(p-r).
\]
Thus the incidence dimension is
\[
(n-1)+(r-1)(p-r),
\]
while
\[
\dim\Gr(r,p)=r(p-r).
\]
Its image has codimension at least
\[
p-r-n+1=C+1>0.
\]
Projectivity makes the image closed. Its complement is Zariski-open dense, and the map \(h\mapsto H_h\) is dominant. This gives the required generic set of \(h\).

The calculation above proves that the displayed rank-one amplitude system has zero kernel for every nonzero complex covector. Thus its projectivized characteristic variety is empty. By itself, this calculation does not identify the degree pieces of a graded module with the kernels of the complete prolonged tensor symbols. That identification, including the grading shifts and all non-pure tensors, is supplied in Step \(1\) of Theorem~\ref{thm:same-span-elimination}.
\end{proof}

\begin{thm}[Finite-jet elimination of the same-span state]\label{thm:same-span-elimination}
Let
\[
n\geq2,\qquad C\geq1,\qquad
p=\frac{n(n+1)}2,\qquad
r=p-n-C\geq1.
\]
For a normalized Monge immersion
\[
f_F(x)=(x,F(x))\colon(\R^n,0)\to\R^n\oplus\R^r,
\qquad F(0)=dF(0)=0,
\]
consider a self-adjoint normal endomorphism jet \(s\) and an \(\End(\R^r)\)-valued one-form jet \(c\) satisfying
\eqref{eq:ss-G}--\eqref{eq:ss-R}. There are integers
\[
Q\geq0,\qquad k_B=Q+2,
\]
and a nonempty real Zariski-open subset
\[
\mathcal A_{\mathrm{ss}}\subset{\MMonge}_{n,r}^{k_B}
\]
such that:
\begin{enumerate}
\item \(h_0\colon S^2\R^n\to\R^r\) is surjective, and its complexification satisfies
\[
h_0(\ker\xi,\C^n)=\C^r
\]
for every nonzero \(\xi\in(\C^n)^*\);

\item every formal \(Q\)-jet \((s,c)\) satisfying the prolongations of \eqref{eq:ss-G} through order \(Q\), of \eqref{eq:ss-M} and \eqref{eq:ss-C} through order \(Q-1\), and of \eqref{eq:ss-R} through order \(Q-2\), has
\[
s(0)=0.
\]
Negative prolongation orders are omitted.
\end{enumerate}

Consequently, if a smooth immersion has normalized \(k_B\)-jet in the invariant saturation of \(\mathcal A_{\mathrm{ss}}\) at every point of an open set, then every smooth solution of the same-span system satisfies
\[
s=0,\qquad c=0.
\]
Every same-span linearized Gauss--Codazzi--Ricci variation is therefore pure infinitesimal orthogonal normal gauge.
\end{thm}

\begin{proof}
\noindent\textbf{Step 1. Weighted top-symbol injectivity.}
After complexification, set
\[
V=\C^n,\qquad W=\C^r,
\]
and extend the normal metric complex-bilinearly. Let
\[
\mathsf B=\{S\in\End(W):S^*=S\},\qquad
\mathsf E=V^*\otimes\End(W),
\]
and define the three equation spaces
\[
\mathsf F_M=V^*\otimes\mathsf B,\qquad
\mathsf F_C=\Lambda^2V^*\otimes V^*\otimes W,\qquad
\mathsf F_R=\Lambda^2V^*\otimes\End(W).
\]
Put
\[
P=\Sym(V),\qquad P(-a)_q=P_{q-a},
\]
with \(P_j=0\) for \(j<0\).

At the origin use symmetrized covariant derivatives
\[
S_j=\Sym(D^js),\qquad
\mathsf C_j=\Sym(D^jc),
\]
where only the derivative slots of \(\mathsf C_j\) are symmetrized; its one-form slot remains separate. For \(q\geq2\), the fresh unknown space is
\[
\mathcal A_q
 =
\Sym^q(V^*)\otimes\mathsf B
 \ \oplus\
\Sym^{q-1}(V^*)\otimes\mathsf E.
\]
The complete combined highest-order map in the \((q-1)\)-fold prolongations of \((M)\) and \((C)\), and the \((q-2)\)-fold prolongation of \((R)\), is
\[
\begin{split}
\tau_q\colon\mathcal A_q\longrightarrow{}&
\Sym^{q-1}(V^*)\otimes\mathsf F_M\\
&\oplus
\Sym^{q-1}(V^*)\otimes\mathsf F_C\\
&\oplus
\Sym^{q-2}(V^*)\otimes\mathsf F_R.
\end{split}
\]
For \(S_q\in\Sym^q(V^*)\otimes\mathsf B\) and
\(\mathsf C_{q-1}\in\Sym^{q-1}(V^*)\otimes\mathsf E\), its three components are
\[
\begin{split}
m_q(S_q,\mathsf C_{q-1})(U_1,\ldots,U_{q-1};X)
={}&S_q(U_1,\ldots,U_{q-1},X)\\
&-\mathsf C_{q-1}(U_1,\ldots,U_{q-1};X)\\
&-\mathsf C_{q-1}(U_1,\ldots,U_{q-1};X)^*,
\end{split}
\]
\[
\begin{split}
c_q(\mathsf C_{q-1})(U_1,\ldots,U_{q-1};X,Y,Z)
={}&
\mathsf C_{q-1}(U_1,\ldots,U_{q-1};X)h(Y,Z)\\
&-
\mathsf C_{q-1}(U_1,\ldots,U_{q-1};Y)h(X,Z),
\end{split}
\]
and
\[
\begin{split}
r_q(\mathsf C_{q-1})(U_1,\ldots,U_{q-2};X,Y)
={}&
\mathsf C_{q-1}(U_1,\ldots,U_{q-2},X;Y)\\
&-
\mathsf C_{q-1}(U_1,\ldots,U_{q-2},Y;X).
\end{split}
\]
Indeed, the first formula is the highest part of \(D_Xs=c_X+c_X^*\). In the prolonged equation \((C)\), a derivative falling on \(h\) leaves fewer than \(q-1\) derivatives on \(c\), so only the displayed terms contribute at the top order. In \((R)\), alternating the final derivative slot with the one-form slot of \(c\) gives \(r_q\); the term \(R^D\circ s\), derivatives of background coefficients, and curvature commutators contain lower derivatives of the unknowns. Thus \(\tau_q\) is the actual complete top map for the combined \((M),(C),(R)\) subsystem on arbitrary tensors.

We now assemble its duals into one finite graded presentation. For \(\lambda\in\mathsf B^*\), define
\[
j(\lambda)(A)=\lambda(A+A^*),
\qquad A\in\End(W),
\]
and, for \(u\in W\) and \(\omega\in W^*\), define
\[
\varphi_{u,\omega}(A)=\omega(Au).
\]
The following formulas on homogeneous pure tensors define a degree-zero \(P\)-linear map:
\[
\begin{split}
\delta_h\colon{}&
P(-1)\otimes(\mathsf F_M^*\oplus\mathsf F_C^*)
 \ \oplus\
P(-2)\otimes\mathsf F_R^*\\
&\longrightarrow
P\otimes\mathsf B^*
 \ \oplus\
P(-1)\otimes\mathsf E^*,
\end{split}
\]
where
\[
\delta_M(f\otimes X\otimes\lambda)
 =
\bigl(Xf\otimes\lambda,\,
      -f\otimes X\otimes j(\lambda)\bigr),
\]
\[
\begin{split}
\delta_C(f\otimes(X\wedge Y)\otimes Z\otimes\omega)
 =
\bigl(0,\,
&f\otimes X\otimes\varphi_{h(Y,Z),\omega}\\
&-f\otimes Y\otimes\varphi_{h(X,Z),\omega}\bigr),
\end{split}
\]
and
\[
\delta_R(f\otimes(X\wedge Y)\otimes\mu)
 =
\bigl(0,\,
Xf\otimes Y\otimes\mu
-
Yf\otimes X\otimes\mu\bigr).
\]
Pairing these formulas with \(S_q\) and \(\mathsf C_{q-1}\) shows degree by degree that
\[
(\delta_h)_q=\tau_q^*.
\]
Define
\[
Z_h=\coker\delta_h.
\]
Finite-dimensional duality gives the canonical identification
\[
(Z_h)_q
 =
\coker(\tau_q^*)
 \cong
(\ker\tau_q)^*
\]
for every \(q\).

We next calculate the full projective fiber map. Fix
\[
0\neq\xi\in V^*.
\]
Using \(\xi\) to trivialize the shifted line-bundle fibers at
\([\xi]\in\Proj(P)\), multiplication by \(X\in V=P_1\) becomes multiplication by \(\xi(X)\). The transpose of the fiber of \(\delta_h\) is therefore the map whose kernel is the system
\begin{align}
\xi(X)S-C_X-C_X^*&=0,                                      \label{eq:pivotB-M}\\
C_Xh(Y,Z)-C_Yh(X,Z)&=0,                                    \label{eq:pivotB-C}\\
\xi(X)C_Y-\xi(Y)C_X&=0.                                    \label{eq:pivotB-R}
\end{align}
This is the fiber of the complete graded tensor presentation, not a pure-power restriction.

Set
\[
\widehat S=\frac S2,\qquad
\widehat A_X=C_X-\xi(X)\widehat S.
\]
Equation~\eqref{eq:pivotB-M} is equivalent to
\[
\widehat A_X^*=-\widehat A_X.
\]
Substitution in equations \eqref{eq:pivotB-C} and \eqref{eq:pivotB-R} gives
\[
(\xi(X)\widehat S+\widehat A_X)h(Y,Z)
 =
(\xi(Y)\widehat S+\widehat A_Y)h(X,Z)
\]
and
\[
\xi(X)\widehat A_Y-\xi(Y)\widehat A_X=0.
\]
Conversely, these two equations and skew-adjointness reconstruct all three equations above, so the change of variables is a two-way equivalence. Theorem~\ref{thm:weighted-symbol} gives
\[
\widehat S=0,\qquad \widehat A=0.
\]
Hence the amplitude map has zero kernel at every projective covector. Its transpose, the fiber of \(\delta_h\), is therefore surjective.

It follows by Nakayama's lemma that the sheafification of \(Z_h\) has zero stalk at every point of \(\Proj(P)\), so its projective support is empty. The module \(Z_h\) is finitely generated. Empty projective support means that every homogeneous prime containing \(\operatorname{Ann}(Z_h)\) contains the irrelevant ideal
\[
P_+=\bigoplus_{j>0}P_j.
\]
Thus \(P_+^k\subset\operatorname{Ann}(Z_h)\) for some \(k\). If homogeneous generators of \(Z_h\) have degrees at most \(d\), then
\[
(Z_h)_q=0\qquad(q\geq d+k).
\]
Using \((Z_h)_q\cong(\ker\tau_q)^*\), we conclude that
\[
\ker\tau_q=0
\]
for every sufficiently large \(q\). Increase the resulting threshold to an integer \(q_0\geq2\). Then the complete combined \((M),(C),(R)\) top map on
\[
(S_q,\mathsf C_{q-1})
\]
is injective for every \(q\geq q_0\).

\noindent\textbf{Step 2. The independent fresh Gauss coefficient.}
The \((q-1)\)-fold prolongations of \((M)\) and \((C)\), and the \((q-2)\)-fold prolongation of \((R)\), use derivatives of \(h\) only through order \(q-1\). The Ricci curvature is algebraic in \(h\), and connection coefficients are determined by the \((q+1)\)-jet of the Monge map. Changing only the homogeneous Taylor coefficient of degree \(q+2\) therefore fixes this entire determining subsystem.

By Proposition~\ref{prop:triangular-gauss}, the tensor
\[
H^{(q)}
 :=
\Sym((D,\nabla)^qh)_0
 \in W\otimes S^{q+2}V^*
\]
can be varied arbitrarily while all lower immersion jets remain fixed. For symmetric derivative slots \(\mathbf u=(u_1,\ldots,u_q)\), define
\[
\begin{split}
\Gamma_{h_0}(S_q)(\mathbf u;X,Y,Z,T)
={}&
\left\langle S_q(\mathbf u)h_0(X,Z),h_0(Y,T)\right\rangle\\
&-
\left\langle S_q(\mathbf u)h_0(X,T),h_0(Y,Z)\right\rangle.
\end{split}
\]
This is the tensor obtained by inserting the highest self-adjoint state tensor into the two occurrences of \(s\) in \((G)\). Put
\[
D_0=s(0)\circ h_0.
\]
Applying \(q\) symmetrized derivatives to \((G)\) gives
\[
\Gamma_{h_0}(S_q)
+
2\gamma_{D_0}^{(q)}(H^{(q)})
+
L_q
=0,                                                     \label{eq:pivotB-fresh}
\]
where \(L_q\) depends only on lower background and state jets. The fresh tensor \(H^{(q)}\) does not enter the equations that determine \((S_q,\mathsf C_{q-1})\).

If \(s(0)\neq0\), surjectivity of \(h_0\) gives \(D_0\neq0\). The linear map
\[
H^{(q)}\longmapsto2\gamma_{D_0}^{(q)}(H^{(q)})
\]
is nonzero. To see this, choose \(w\in W\) such that
\[
d(X,Z)=\langle D_0(X,Z),w\rangle
\]
is nonzero. Choose \(u\) with \(d(u,u)\neq0\), choose \(v\) independent of \(u\), and choose \(\ell\in V^*\) with
\[
\ell(u)=0,\qquad\ell(v)=1.
\]
For
\[
H^{(q)}=w\otimes\ell^{q+2},
\]
evaluation with all derivative slots equal to \(v\) and curvature slots
\((u,v,u,v)\) gives a nonzero multiple of \(d(u,u)\). Hence the fresh coefficient cannot vanish or be absorbed into the highest unknowns.

\noindent\textbf{Step 3. Restriction and stabilization of the finite state.}
Let \(\mathcal J_q\) be the affine space of Monge coefficients through order \(q+2\), restricted to the symbol-good locus. Let \(K_q\) be the fraction field of its real coordinate ring after localization, and place all \(K_q\) in a common overfield \(K_\infty\). The triangular Monge formula makes the coordinates of \(H^{(q)}\) algebraically independent over \(K_{q-1}\).

Let \(E_q\) be the \(K_q\)-vector space of state jets
\[
(S_0,\ldots,S_q,\mathsf C_0,\ldots,\mathsf C_{q-1})
\]
satisfying \((G)\) through order \(q\), \((M),(C)\) through order \(q-1\), and \((R)\) through order \(q-2\). Set
\[
\overline E_q:=E_q\otimes_{K_q}K_\infty.
\]
Restriction defines a \(K_\infty\)-linear map
\[
\rho_q\colon\overline E_q\to\overline E_{q-1}.
\]
For \(q\geq q_0\), an element of \(\ker\rho_q\) has only the top pair
\((S_q,\mathsf C_{q-1})\) nonzero. Top-symbol injectivity makes that pair zero, so \(\rho_q\) is injective.

The dimensions
\[
\dim_{K_\infty}\overline E_q
\]
form a nonincreasing sequence of nonnegative integers and stabilize after some \(q_1\). Fix \(q>q_1\). Suppose evaluation of \(s(0)\) is nonzero on \(\overline E_{q-1}\). It is then already nonzero on \(E_{q-1}\). Choose a state
\[
z\in E_{q-1}
\]
defined over \(K_{q-1}\) with \(s(0)\neq0\), and view it in
\(\overline E_{q-1}\). Stabilization makes \(\rho_q\) an isomorphism, so \(z\) lifts to \(\overline E_q\).

The new \((M),(C),(R)\) equations have coefficients in \(K_{q-1}\), omit \(H^{(q)}\), and determine the top pair uniquely. A uniquely solvable linear system over a field extension has its solution over the base field: invert a full-column-rank square minor. Hence the lifted pair
\[
(S_q,\mathsf C_{q-1})
\]
is independent of the algebraically independent variables \(H^{(q)}\).

Insert it into \eqref{eq:pivotB-fresh}. The first and third terms lie in \(K_{q-1}\), while the middle term is a nonzero linear polynomial in \(H^{(q)}\). It cannot vanish in
\[
K_{q-1}(H^{(q)}).
\]
This contradiction proves that evaluation of \(s(0)\) is zero on \(E_{q-1}\). Taking \(Q=q-1\) gives the required finite order.

\noindent\textbf{Step 4. Determinantal descent to real finite jets.}
Write the finite prolonged system as
\[
A(\theta)z=0,
\]
where \(\theta\) is the Monge \((Q+2)\)-jet, and let \(e\) be the constant matrix extracting \(s(0)\). Over the fraction field,
\[
\ker A\subseteq\ker e.
\]
Let
\[
a=\rank_{\rm gen}A.
\]
Linear duality makes the kernel inclusion equivalent to
\[
\rank\begin{bmatrix}A\\ e\end{bmatrix}=\rank A.
\]
Choose a nonzero \(a\times a\) minor \(\Delta\) of \(A\). After clearing all localization denominators, restrict to the open set on which those denominators and \(\Delta\) remain nonzero, and impose the vanishing of every \((a+1)\times(a+1)\) minor of
\[
\begin{bmatrix}A\\ e\end{bmatrix}.
\]
These larger minors vanish in the localized coordinate ring because the generic kernel inclusion already holds. On the resulting nonempty real Zariski-open set, \(A(\theta)\) has rank \(a\), the appended matrix also has rank \(a\), and therefore
\[
\ker A(\theta)\subseteq\ker e.
\]
Intersecting with the real surjective and spanning locus gives
\(\mathcal A_{\mathrm{ss}}\). Nonemptiness over \(\R\) follows because real affine Monge jet space is Zariski dense in its complexification.

\noindent\textbf{Step 5. Smooth solutions and gauge.}
For a smooth solution, its \(Q\)-jet at every point satisfies the finite prolonged system, so
\[
s(x)=0
\]
pointwise. Equation~\eqref{eq:ss-M} then makes \(c_X\) skew-adjoint, and equation~\eqref{eq:ss-C}, together with Proposition~\ref{prop:skew-triviality}, gives \(c=0\). Proposition~\ref{prop:same-span} identifies \(s=c=0\) with pure infinitesimal orthogonal normal gauge.
\end{proof}

\section{The finite-jet-to-exact \(C^\infty\) bridge}\label{sec:exact}

This section converts finite-jet infinitesimal rigidity into exact local rigidity and transfers normalized algebraic conditions to raw jets and compact-domain mapping spaces.

\begin{thm}[Midpoint polarization and Cayley transform]\label{thm:midpoint}
Let \(M\) be a smooth manifold and let \(\mathcal V\) be a convex collection of smooth immersions \(M\to\R^N\). Assume that every \(H\in\mathcal V\) is infinitesimally rigid in the following sense: if
\[
(L_Hv)(X,Y)
 =
\langle dH(X),dv(Y)\rangle
+
\langle dv(X),dH(Y)\rangle
=0,
\]
then
\[
v=a+AH
\]
for a constant \(a\in\R^N\) and a constant skew-adjoint
\(A\in\End(\R^N)\). If \(f,g\in\mathcal V\) induce the same metric, then
\[
f=Qg+b
\]
for one constant \(Q\in O(N)\) and one constant \(b\in\R^N\). Thus every convex neighborhood consisting of infinitesimally rigid immersions is a neighborhood of exact local rigidity.
\end{thm}

\begin{proof}
Set
\[
H=\frac{f+g}{2},\qquad v=f-g.
\]
Convexity gives \(H\in\mathcal V\). Since
\[
df=dH+\frac12dv,\qquad
dg=dH-\frac12dv,
\]
exact polarization gives
\[
\langle df(X),df(Y)\rangle-\langle dg(X),dg(Y)\rangle
 =
(L_Hv)(X,Y).
\]
Equal induced metrics imply \(L_Hv=0\), so
\[
f-g=a+\frac A2(f+g).
\]
Rearranging,
\[
\left(I-\frac A2\right)f
 =
a+\left(I+\frac A2\right)g.
\]
The map \(I-A/2\) is invertible. If
\[
\left(I-\frac A2\right)w=0,
\]
then taking the inner product with \(w\) gives
\[
\|w\|^2=\frac12\langle Aw,w\rangle=0.
\]
Applying the same argument to \(-A\) shows that \(I+A/2\) is also invertible. Define the Cayley transform
\[
Q=
\left(I-\frac A2\right)^{-1}
\left(I+\frac A2\right),
\qquad
b=
\left(I-\frac A2\right)^{-1}a.
\]
Both factors are polynomials in \(A\), so they commute. Since \(A^*=-A\),
\[
Q^*
 =
\left(I-\frac A2\right)
\left(I+\frac A2\right)^{-1}
 =
Q^{-1}.
\]
Thus \(Q\in O(N)\), and \(f=Qg+b\).
\end{proof}

\begin{thm}[Raw saturation, compact persistence, and marked-point genericity]\label{thm:jet-topology}
The following three assertions hold.

\begin{enumerate}
\item Let \(n\geq1\), \(r\geq0\), \(N=n+r\), and \(k\geq1\). Recall that
\[
{\MMonge}_{n,r}^k
\]
is the vector space of \(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying \(F(0)=dF(0)=0\). If
\[
\mathcal U\subset{\MMonge}_{n,r}^k
\]
is nonempty and real Zariski-open, let \(\Sat(\mathcal U)\) consist of raw immersion jets for which some Euclidean target normalization and source reparametrization give a Monge jet in \(\mathcal U\). Then \(\Sat(\mathcal U)\) is independent of the normalization and is ordinary Euclidean open and dense in
\[
J^k_{\mathrm{imm}}(\R^n,\R^N).
\]
Two normalized jets differ by the residual \(O(n)\times O(r)\)-action
\[
F_2(y)=BF_1(A^{-1}y).
\]
After lifting open dense loci of different jet orders to their common maximum order, their intersection remains open and dense. For manifold immersion jets, the raw saturation is open in the total immersion-jet bundle because local normalization varies continuously with the base point and the raw jet, and it is dense in every fiber.

\item Let \(\mathcal O\subset J^k_{\mathrm{imm}}(M,\R^N)\) be open and assume that every smooth \(F\) on a connected coordinate ball whose \(k\)-jets lie in \(\mathcal O\) has only ambient-Killing infinitesimal bendings. If
\[
j_p^kf\in\mathcal O,
\]
then there are a connected coordinate ball \(U\ni p\), with compact closure in the domain of \(f\), and \(\epsilon>0\) such that
\[
\mathcal V
 =
\left\{
F:
\|F-f\|_{C^k(\overline U)}<\epsilon
\right\}
\]
is convex and open in both the \(C^k\) and compact-domain \(C^\infty\) topologies. Every \(F\in\mathcal V\) is an immersion and satisfies
\[
j_x^kF\in\mathcal O
\]
on \(\overline U\). Equal-metric maps \(F,G\in\mathcal V\) differ by one constant Euclidean motion.

\item Let \(B\ni x_0\) be a coordinate ball with compact closure in one chart, put
\[
\mathcal E=C^\infty(\overline B,\R^N),
\]
and let \(\mathcal I\subset\mathcal E\) be the open set of immersions on \(\overline B\). If
\[
\mathcal O_{x_0}
 =
\mathcal O\cap J^k_{x_0,\mathrm{imm}}(M,\R^N)
\]
is dense in its immersion-jet fiber, then
\[
\mathcal G
 =
\{f\in\mathcal I:j_{x_0}^kf\in\mathcal O_{x_0}\}
\]
is \(C^\infty\)-open and dense in \(\mathcal I\). Under the infinitesimal-rigidity hypothesis in part \(2\), every \(f\in\mathcal G\) has an exactly locally rigid pointed germ at \(x_0\).
\end{enumerate}
\end{thm}

\begin{proof}
For part \(1\), a real Zariski-open set is Euclidean open. Its complement is a proper real algebraic set, which has empty Euclidean interior because a real polynomial vanishing on a ball is the zero polynomial. Thus \(\mathcal U\) is Euclidean dense.

Fix a raw immersion jet \(j_0^kf\). Translate its value to the origin and let
\[
T=df_0(\R^n).
\]
Choose \(Q\in O(N)\) with
\[
Q(T)=\R^n\oplus\{0\}.
\]
If \(\pi\) is the first projection, set
\[
u=\pi\circ Q\circ f.
\]
The derivative \(du_0\) is invertible. The finite-order inverse rule gives the source coordinate \(y=u(x)\), and
\[
Q\circ f\circ u^{-1}(y)=(y,F(y))
\]
for a unique Monge \(k\)-jet \(F\).

If \(Q_1,Q_2\) are two choices, then
\[
Q_2Q_1^{-1}=A\oplus B,\qquad
A\in O(n),\quad B\in O(r),
\]
and comparison of the first-coordinate reparametrizations gives
\[
F_2(y)=BF_1(A^{-1}y).
\]
Conversely, every such residual transformation comes from changing tangent and normal orthonormal frames. Hence membership is determined by
\[
\mathcal U_{\mathrm{res}}
 =
\bigcup_{(A,B)\in O(n)\times O(r)}(A,B)\mathcal U,
\]
which is open and dense.

Near a fixed raw jet in the total manifold immersion-jet bundle, choose local source coordinates. The base point, the raw jet, and its tangent plane then vary smoothly. A local section of
\[
O(N)\longrightarrow\Gr(n,N)
\]
selects \(Q\) smoothly, and the inverse jet depends smoothly on the jet of \(u\). The local normalization map therefore varies continuously with both the base point and the raw jet. The saturated set is locally the inverse image of \(\mathcal U_{\mathrm{res}}\), which proves openness in the total bundle.

For fiberwise density, normalize a raw jet using \(Q,u,F\), choose
\[
F_m\in\mathcal U_{\mathrm{res}},\qquad F_m\to F,
\]
and define
\[
f_m(x)=f(0)+Q^{-1}(u(x),F_m(u(x)))
\]
at the level of \(k\)-jets. Then \(f_m\to f\), each \(f_m\) remains an immersion jet, and normalization gives \(F_m\). Thus the saturation is dense.

Jet truncation is a surjective open linear projection in jet coordinates. The inverse image of an open dense set under such a projection is open and dense. Lifting two loci to the maximum order and intersecting them therefore preserves open density. Source-coordinate charts transfer the result to manifold jet fibers.

For part \(2\), continuity of the jet section makes
\[
\{x:j_x^kf\in\mathcal O\}
\]
an open neighborhood of \(p\). Choose a connected coordinate ball \(U\) whose compact closure lies in this set and in the domain of \(f\). The compact set
\[
\{j_x^kf:x\in\overline U\}
\]
has positive distance, in a fixed bundle metric, from the complement of \(\mathcal O\). Continuity of
\[
F\longmapsto j^kF
\]
from the \(C^k\)-norm to the uniform jet norm gives \(\epsilon>0\) such that every \(F\in\mathcal V\) has all \(k\)-jets in \(\mathcal O\). Since \(\mathcal O\) lies in the immersion-jet bundle, every such \(F\) is an immersion.

The set \(\mathcal V\) is a convex \(C^k\)-open ball. On smooth maps over \(\overline U\), the single strict \(C^k\)-inequality is also \(C^\infty\)-open because the Fréchet topology contains the \(C^k\)-seminorm. Every midpoint of two maps in \(\mathcal V\) remains in \(\mathcal V\) and is infinitesimally rigid. Theorem~\ref{thm:midpoint} gives exact congruence by one constant Euclidean motion.

For part \(3\), the evaluation map
\[
\operatorname{ev}_{x_0}^k
 \colon
\mathcal E\to J^k_{x_0}(M,\R^N)
\]
is continuous and linear. Choose source coordinates \(y\) centered at \(x_0\) and a cutoff \(\chi\) supported in \(B\) and equal to one near \(x_0\). If a jet \(\xi\) has coefficients \(\xi_\alpha\), define
\[
R(\xi)(y)
 =
\chi(y)\sum_{|\alpha|\leq k}
\xi_\alpha\frac{y^\alpha}{\alpha!}.
\]
Then
\[
\operatorname{ev}_{x_0}^k\circ R=\id,
\]
and \(R\) is continuous into the \(C^\infty\) topology.

Openness of \(\mathcal G\) follows from continuity. For density, fix \(f\in\mathcal I\) and a neighborhood \(\mathcal A\) of \(f\) in \(\mathcal I\). Compactness of \(\overline B\) gives a positive uniform lower singular-value bound for \(df\), so \(\mathcal I\) is \(C^1\)-open. Shrink to a neighborhood
\[
\mathcal A'\subset\mathcal A\cap\mathcal I
\]
in \(\mathcal E\). Choose
\[
\zeta\in\mathcal O_{x_0}
\]
arbitrarily close to \(j_{x_0}^kf\), set
\[
\delta=\zeta-j_{x_0}^kf,\qquad
g=f+R(\delta),
\]
and choose \(\zeta\) close enough that \(g\in\mathcal A'\). Then
\[
j_{x_0}^kg=\zeta,
\]
so \(g\in\mathcal A\cap\mathcal G\). Part \(2\) supplies the exact pointed-germ conclusion.
\end{proof}

\begin{prop}[Codimension-zero rigidity]\label{prop:codim-zero}
Let \(M\) be a smooth \(n\)-manifold, let \(x_0\in M\), and let \(f,g\) be smooth germs at \(x_0\) of immersions into \(\R^n\). If \(f\) and \(g\) induce the same metric as germs, then there are a connected neighborhood \(U\ni x_0\), a constant \(Q\in O(n)\), and a constant \(b\in\R^n\) such that
\[
g=Qf+b
\]
on \(U\). Thus every codimension-zero immersion germ is exactly locally rigid. In particular, this holds when \(n=N=2\).
\end{prop}

\begin{proof}
Shrink to a connected neighborhood \(U\) on which \(f\) is a diffeomorphism onto a connected open set \(\Omega\subset\R^n\). Define
\[
\Phi=g\circ f^{-1}.
\]
Equality of the induced metrics gives
\[
\langle D\Phi_yu,D\Phi_yw\rangle=\langle u,w\rangle,
\]
so
\[
Q(y):=D\Phi_y\in O(n).
\]
Let \(e_1,\ldots,e_n\) be the standard basis, set
\[
q_j(y)=Q(y)e_j=\partial_j\Phi(y),
\]
and define
\[
C_{ijk}=\langle\partial_iq_j,q_k\rangle.
\]
Differentiating \(\langle q_j,q_k\rangle=\delta_{jk}\) gives
\[
C_{ijk}=-C_{ikj}.
\]
Equality of mixed partials gives
\[
C_{ijk}=C_{jik}.
\]
Combining these symmetries,
\[
C_{ijk}
=C_{jik}
=-C_{jki}
=-C_{kji}
=C_{kij}
=C_{ikj}
=-C_{ijk}.
\]
Hence \(C_{ijk}=0\). Since the \(q_k\) form an orthonormal basis,
\[
\partial_iq_j=0.
\]
Thus \(Q(y)=Q_0\) is constant on \(\Omega\). The derivative of
\[
\Phi(y)-Q_0y
\]
vanishes, so connectedness gives a constant \(b\) with
\[
\Phi(y)=Q_0y+b.
\]
Composing with \(f\) proves the result.
\end{proof}

\section{Assembly and the main theorem}\label{sec:assembly}

This section separately lifts and saturates the two normalized finite-jet loci, then intersects their raw invariant saturations, and proves Theorem~\ref{thm:main}.

\begin{proof}[Proof of Theorem~\ref{thm:main}]
Put
\[
r=N-n,\qquad
C=p-N.
\]
Then
\[
r=p-n-C=\frac{n(n-1)}2-C.
\]
The dimensional hypothesis gives \(C\geq1\).

Assume first that \(r\geq1\). Theorem~\ref{thm:transverse-history} gives an order \(k_A\) and a nonempty real Zariski-open normalized Monge locus
\[
\mathcal A_{\mathrm{lin}}\subset{\MMonge}_{n,r}^{k_A}.
\]
Membership at every point forces the associated tensor of each infinitesimal bending to satisfy
\[
\beta=a\circ h
\]
for a unique smooth normal endomorphism \(a\).

Theorem~\ref{thm:same-span-elimination} gives an order \(k_B\) and a nonempty real Zariski-open normalized Monge locus
\[
\mathcal A_{\mathrm{ss}}\subset{\MMonge}_{n,r}^{k_B}.
\]
It has surjective second fundamental form and forces every same-span state to satisfy
\[
s=a+a^*=0,\qquad c=0.
\]

Let
\[
K=\max\{k_A,k_B\}.
\]
Pull \(\mathcal A_{\mathrm{lin}}\) back to order \(K\) and take its raw coordinate and Euclidean saturation \(\mathcal O_A\). Separately, pull \(\mathcal A_{\mathrm{ss}}\) back to order \(K\) and take its raw coordinate and Euclidean saturation \(\mathcal O_B\). Each pullback remains nonempty and real Zariski-open. Define
\[
\mathcal O_{n,N}(M)=\mathcal O_A\cap\mathcal O_B.
\]
Thus \(\mathcal O_{n,N}(M)\) is the intersection of two separately formed raw saturations, not the saturation of the normalized intersection. By Theorem~\ref{thm:jet-topology}, part \(1\), it is natural under coordinate changes and Euclidean motions, open in the total raw immersion-jet bundle, and dense in every fiber. The construction asserts no Zariski-openness for either saturation or their intersection.

Let \(W\) be a connected coordinate ball and suppose that
\[
j_x^Kf\in\mathcal O_{n,N}(M)
\]
for every \(x\in W\). Let \(v\) be an infinitesimal bending with associated pair
\[
(\beta,\varepsilon),
\]
and define the metric-connection variation by
\[
b_X\eta=\varepsilon(X,\eta).
\]
Membership in \(\mathcal O_A\) at every point gives
\[
\beta=a\circ h
\]
for a unique smooth normal endomorphism \(a\). Put
\[
s=a+a^*,\qquad c=Da+b.
\]
Proposition~\ref{prop:same-span} shows that \((s,c)\) satisfies
\eqref{eq:ss-G}--\eqref{eq:ss-R}. The relevant raw \(\mathcal O_B\) good-jet condition holds at every point of \(W\); in particular, \(h\) is fiberwise surjective. The smooth conclusion of Theorem~\ref{thm:same-span-elimination} therefore gives
\[
s=0,\qquad c=0.
\]
Proposition~\ref{prop:skew-triviality} now shows that \(v\) is the restriction of an ambient Killing field. Since a coordinate ball is simply connected, the reconstructed skew map and translation are single constants on all of \(W\). This proves part \(2\) in positive codimension.

Now suppose \(r=0\), so \(N=n\). Set
\[
K=2,\qquad
\mathcal O_{n,n}(M)=J^2_{\mathrm{imm}}(M,\R^n).
\]
Let \(v\) be an infinitesimal bending on a connected coordinate ball \(W\). Near each point, use \(y=f\) as coordinates and write
\[
w=v\circ f^{-1}.
\]
The bending equation becomes the Euclidean Killing equation
\[
K_{ij}:=\partial_iw_j+\partial_jw_i=0.
\]
Commutativity of mixed partials gives
\[
2\partial_i\partial_jw_k
 =
\partial_iK_{jk}
+\partial_jK_{ik}
-\partial_kK_{ij}
=0.
\]
Thus
\[
w(y)=Ay+b
\]
locally, with \(A\) constant and skew-adjoint.

These local pairs patch. On an overlap,
\[
(A-A')f+(b-b')=0.
\]
The image of a smaller overlap contains a nonempty open subset of \(\R^n\), and an affine map vanishing there has zero linear and constant parts. Hence the local pair is locally constant and, by connectedness, constant on \(W\). Proposition~\ref{prop:codim-zero} gives exact rigidity of every codimension-zero germ.

In either codimension, \(\mathcal O_{n,N}(M)\) is open, dense in the marked fiber, and has the finite-jet infinitesimal-rigidity property. Apply parts \(2\) and \(3\) of Theorem~\ref{thm:jet-topology}. They show that
\[
\mathcal G
 =
\{f\in\mathcal I:j_{x_0}^Kf\in\mathcal O_{n,N}(M)\}
\]
is \(C^\infty\)-open and dense, and they supply a smaller connected coordinate ball and a convex \(C^\infty\)-open neighborhood. The midpoint polarization and Cayley transform of Theorem~\ref{thm:midpoint} give exact equal-metric uniqueness modulo one constant Euclidean motion.

When \(n=2\), the critical value is \(p=3\), so the only integer \(N\) with
\[
2\leq N<3
\]
is \(N=2\), which is the codimension-zero case.

Every step fixes one marked point, shrinks to a source neighborhood, and works in a neighborhood of one immersion in function space. No step compares arbitrary distant points of the quotient smooth-map space \(C^\infty(V,\mathbb R^q)/\operatorname{Is}(q)\). The local injectivity conclusion therefore does not imply Gromov's stronger assertion of injectivity on an open dense subset of that quotient \cite[p.~132]{Gro85}.
\end{proof}

\begin{thebibliography}{99}

\bibitem[BBG83]{BBG83}
E.~Berger, R.~Bryant, and P.~Griffiths,
\emph{The Gauss equations and rigidity of isometric embeddings},
Duke Math. J. \textbf{50} (1983), no.~3, 803--892,
\href{https://doi.org/10.1215/S0012-7094-83-05039-1}{doi:10.1215/S0012-7094-83-05039-1}.

\bibitem[CS24]{CS24}
Y.~Cid-Ruiz and I.~Smirnov,
\emph{Effective generic freeness and applications to local cohomology},
J. London Math. Soc. \textbf{110} (2024), no.~4, e12995,
\href{https://doi.org/10.1112/jlms.12995}{doi:10.1112/jlms.12995};
arXiv:2302.08196.

\bibitem[DJ21]{DJ21}
M.~Dajczer and M.~I. Jimenez,
\emph{Infinitesimal variations of submanifolds},
Bull. Braz. Math. Soc. (N.S.) \textbf{52} (2021), no.~3, 573--589,
\href{https://doi.org/10.1007/s00574-020-00220-x}{doi:10.1007/s00574-020-00220-x};
arXiv:1911.01863.

\bibitem[Gro85]{Gro85}
M.~Gromov,
\emph{Isometric immersions of Riemannian manifolds},
in \emph{\'Elie Cartan et les math\'ematiques d'aujourd'hui--Lyon, 25--29 juin 1984},
Ast\'erisque, no.~S131 (1985), 129--133,
Soci\'et\'e Math\'ematique de France,
\url{https://www.numdam.org/article/AST_1985__S131__129_0.pdf}.

\end{thebibliography}

\end{document}

===== END main.tex =====


===== BEGIN REVISION_LOG.md (tail) =====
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
- Retained the neutral author, affiliation, and email place
… (truncated)

===== END REVISION_LOG.md (tail) =====


===== BEGIN TRIGGER =====
MODE: gap-fill

--- gap_fill (the whole-document verifier said the paper is NOT self-contained; below is the verifier's feedback, the main agent's guidance, and the VERIFIED statements/proofs of the facts the main agent chose to add. INCORPORATE them: prove the missing lemmas into the paper — inline where natural, or as new labelled results — so the development becomes self-contained. Adapt to the paper's notation; keep existing \label targets valid; never emit a fact id or a fabricated citation. Emit your changes as a PATCH of find/replace edits per the output contract — an insertion is a find/replace whose replacement re-includes the anchor.
HOW MUCH TO WRITE OUT (this is what decides whether the paper passes the whole-paper verifier). The verifier accepts a step only if it is (a) derived in the paper, (b) backed by a precise citation to a confirmed reference, or (c) so routine that a mathematics undergraduate could fill it unaided (the whole-paper verifier's own bar). It REJECTS — as a must-fix gap — any LOAD-BEARING, non-obvious step that is asserted or waved away with a summarizing phrase ('by the same argument', 'a high-level appeal to the ... computation', 'analogously', 'similarly', 'it follows that') IN PLACE OF the actual derivation. The supplied proofs below are already verified and correct, so for every such load-bearing step WRITE OUT the derivation they give you (the specific computation, inequality, construction, base case, induction step, or combinatorial check) — or cite a confirmed reference for it. You MAY still abbreviate a genuinely routine step; the rule is not 'never compress', it is 'never compress a load-bearing non-routine step into a phrase the verifier cannot check'. ---
VERIFIER FEEDBACK (why the whole-document verifier judged the paper not self-contained / wrong — close these gaps):
The whole-paper verifier reports exactly five remaining must-fix gaps:
(1) Theorem 3.1, uniform Hilbert assertion: the eventual polynomial, its growth controlled by projective-support dimension, and eventual vanishing for empty support currently invoke uncited Hilbert--Serre.
(2) Proposition 3.3: the general normal-scheme proof invokes uncited Depth Lemma, S2, height-one DVR, and reflexive intersection machinery.
(3) Theorem 4.2, Step 3: the incidence dimension bound invokes uncited constant-rank and fiber-dimension results.
(4) Theorem 5.1, generic spanning: closedness of the incidence image invokes the uncited proper-mapping theorem.
(5) Theorem 5.2, Step 1: eventual injectivity invokes uncited Nakayama and projective-support/irrelevant-ideal machinery.
The verifier otherwise found the differential-geometric chain and both finite-jet mechanisms coherent.

PUBLISHED CITATIONS AVAILABLE (each is a real reference the development's facts already cite, with what it establishes). For a STANDARD / already-published supporting result the verifier flagged, CITE the matching reference by its key (add a \bibitem if missing) with the precise theorem/def it gives — do NOT re-prove it. Only genuinely NOVEL central results need a full in-paper proof:
[BBG83] The Gauss equations and rigidity of isometric embeddings
    establishes: Main Theorem (i)–(ii), Theorem A, Corollary (3.13), and definition (3.24), pp. 804 and 835–842
[CS24] Effective generic freeness and applications to local cohomology (arXiv:2302.08196)
    establishes: Generic Freeness Lemma: for a Noetherian domain A, a finite-type A-algebra B, and a finite B-module M, some nonzero localization of M is free over the corresponding localization of A.
    establishes: Generic Freeness Lemma for finite modules over finite-type algebras over a Noetherian domain.
[DJ20] Infinitesimal variations of submanifolds (arXiv:1911.01863)
    establishes: equation (5), Proposition 2, equations (9)--(11), and Theorem 6
    establishes: Proposition 5: characterization of trivial infinitesimal bendings by associated pairs (u composed with h, -Du).

FACTS TO ADD (the main agent selected these NOVEL results to prove in full; their VERIFIED statements+proofs follow — prove them into the paper, inline where natural or as new labelled results, adapting to the paper's notation):
[source_fact: 5b1bdde823aef6ad]
predecessors (DAG): 442fb933624bd538, 05c8cf7de3038a1d, cc43163824c377fb, 7f6a211d3315ae3b, 46dafb510242359c

## statement
Let A_par be an integral finitely generated complex algebra, let T be a complex vector space of dimension n>=1, put S=Sym(T) with its standard grading and R=A_par tensor_C S, and let u:F->G be a degree-zero homogeneous R-linear map between finite graded free R-modules (arbitrary fixed grading shifts are allowed). Put Q=coker(u). There exist a nonzero a in A_par and integers q_0,e>=0 with the following properties. For every prime p in Spec(A_par[a^{-1}]), with residue field k(p), write S_p=k(p) tensor_C S, u_p=u tensor_A_par k(p), Q(p)=coker(u_p), P(p)=ker(u_p), and X_p=Proj(S_p).

(1) The number dim_{k(p)} Q(p)_q is independent of p for every integer q. In particular there is one polynomial HP_Q in Q[q] such that dim Q(p)_q=HP_Q(q) for every p and every q>=q_0.

(2) For every p and q>=q_0, the canonical map Q(p)_q -> H^0(X_p, tilde(Q(p))(q)) is an isomorphism, and H^i(X_p,tilde(Q(p))(q))=0 for every i>0.

(3) If tilde(Q(p)) is nonzero, its support dimension d is independent of p and deg(HP_Q)=d. There is a constant B, independent of p, such that dim Q(p)_q <= B(q+1)^d for every p and q>=0, and sum_{0<=j<=L_0} dim Q(p)_j = O((L_0+1)^(d+1)) with a constant independent of p. If the projective support is empty, then Q(p)_q=0 for every p and every q>=q_0, so the cumulative dimensions are uniformly bounded.

(4) After possibly increasing e, P(p) is generated as a graded S_p-module by homogeneous elements of degrees at most e for every p, these generators are specializations of one finite list over A_par[a^{-1}], and P(p)_e generates the sheaf tilde(P(p)) on X_p.

For the universal BBG map of Facts 7f6a211d3315ae3b and 46dafb510242359c, take A_par=C[W tensor Sym^2(T^*)], R=A_par tensor Sym(T), and
u=F_BBG:K^* tensor R -> W^* tensor R(2).
Its degree-q fiber at H is Phi_H^(q), and Q(H)_q=coker(Phi_H^(q)). After one further nonzero localization inside the BBG-general locus, if r=dim W=n(n-1)/2-C>=1 with C>=1, then d=n-C-2 for 1<=C<=n-2, giving the uniform bounds O(q^(n-C-2)) per degree and O(q^(n-C-1)) cumulatively; for C>=n-1 the projective support is empty and the cokernels vanish in all uniformly sufficiently high degrees. Clause (4) supplies the uniform single-degree kernel-sheaf generation used in Fact 46dafb510242359c.

## proof
Write k=Frac(A_par), choose homogeneous bases of F and G, and fix a degree-compatible monomial order on each free module over k tensor_C S. Let N_k be the image of u_k. We first construct finite algebraic certificates over k and then spread those certificates over one localization.

Step 1: a monic Groebner basis that survives every specialization. Apply the homogeneous Buchberger procedure to the finitely many columns of u_k. It terminates because a strictly increasing chain of monomial submodules stabilizes: a monomial submodule of a finite free module is a direct sum of monomial ideals, and Dickson's lemma says that every upward-closed subset of N^n has finitely many minimal elements. We obtain homogeneous vectors g_1,...,g_s in N_k. Retain the following finite data produced by the divisions:
(a) expressions of each g_i as a k tensor S-linear combination of the original columns;
(b) expressions of every original column as a combination of the g_i;
(c) for each critical pair of g_i and g_j with leading terms in the same free summand, an identity
S(g_i,g_j)=sum_l c_{ijl}g_l
in which every nonzero leading term of c_{ijl}g_l is strictly smaller than the canceled common leading term.
There are only finitely many coefficients in this data. Choose 0!=a_1 in A_par divisible by all their denominators and by all nonzero leading coefficients, and rescale each g_i so that its leading coefficient is one. All the displayed identities then hold over A_par[a_1^{-1}] tensor S.

For a prime p of this localization, specialization keeps every leading coefficient equal to one and hence keeps every leading module monomial unchanged. The specialized identities (a) and (b) show that the specialized g_i generate im(u_p), while (c) shows that every specialized critical pair reduces to zero. We include the Buchberger implication. If a nonzero element z of the generated module had leading term not divisible by any LT(g_i), choose a representation z=sum h_i g_i for which the largest module monomial among the LT(h_i g_i) is minimal. That largest monomial must cancel, because it is larger than LT(z). Two summands causing the cancellation have a combination which is a monomial multiple of a critical pair. Replacing that combination by the right side of (c) strictly lowers the largest monomial, contradicting the choice of representation. Thus the specialized g_i are a Groebner basis.

Division by a monic Groebner basis works over the coefficient ring A_par[a_1^{-1}] itself: at every step the leading coefficient one is subtracted without division in the coefficient ring. Existence of a remainder follows from well-ordering of module monomials. Uniqueness follows because the difference of two remainders would lie in N_k after extension to k and have no term divisible by any LT(g_i), contradicting the leading-term property. Consequently the module monomials not lying in the fixed monomial module
L=<LT(g_1),...,LT(g_s)>
form an A_par[a_1^{-1}]-basis of Q localized at a_1, and their specializations form a k(p)-basis of Q(p). In each degree q the number h(q) of these standard module monomials is therefore independent of p. This proves the first sentence of (1), including nonclosed primes.

Step 2: simultaneous syzygies and a fixed fiberwise exact free resolution. The same finite-certificate argument applies to syzygies. Augment each Buchberger reduction by its representation vector in the free module on the current generators. A critical-pair reduction to zero gives a syzygy whose leading term is the larger of the two representation terms in the induced Schreyer order. If z is any syzygy, cancellation of the largest term in its image produces one of these critical pairs; subtracting the corresponding monomial multiple of the recorded syzygy strictly lowers LT(z). Well-ordering then proves that the recorded syzygies form a Groebner basis of the whole syzygy module. In particular, applying this to the original columns of u gives a finite homogeneous Groebner basis of ker(u_k).

Iterate this construction on the successive syzygy modules. The pair-by-pair Schreyer construction is finite: at homological degree i its basis labels are strictly increasing (i+1)-tuples of labels from the preceding finite Groebner list, because the leading position of a critical syzygy is the earlier position and the new partner is appended; no tuple can have length exceeding the finite number of initial labels. Thus it gives a finite homogeneous free resolution C_bullet(k) of Q_k, and separately a finite homogeneous generating list for ker(u_k). The proof of exactness at every stage is the leading-term descent in the preceding paragraph.

Only finitely many coefficients, denominators, leading coefficients, and reduction identities occur in this entire finite construction. Enlarge a_1 to one nonzero a in A_par so that all of them lie in A_par[a^{-1}] and all leading coefficients are one. The same leading-term descent, now after specialization to any k(p), proves that C_bullet(p) is an exact homogeneous free resolution of Q(p), with one fixed finite list of grading shifts, and that the specialized kernel list is exactly P(p)=ker(u_p), not merely a submodule of it. Let e dominate the degrees in this kernel list.

If p_1,...,p_t are the specialized kernel generators and deg(p_j)=d_j<=e, then P(p)_e generates tilde(P(p)). Indeed, on the standard projective open D_+(x_i), the sheaf section represented by p_j/x_i^{d_j} is also represented by x_i^{e-d_j}p_j/x_i^e, whose numerator belongs to P(p)_e. These sections generate because the p_j generate P(p). This proves (4).

Step 3: an explicit uniform sheaf/global-section degree. Write every term of the fixed resolution as
C_i(p)=direct_sum_nu S_p(-b_{i,nu}),
where the integers b_{i,nu} do not depend on p. Increase q_0 so that q_0>=0 and q_0>=b_{i,nu} for every summand.

We compute the needed projective cohomology directly. On X_p=P^{n-1}_{k(p)}, use the standard cover D_+(x_1),...,D_+(x_n). The degree-m Cech complex for O(m) decomposes as a direct sum indexed by Laurent monomials x^alpha with sum alpha_i=m. Such a monomial occurs in the component indexed by a subset I exactly when I contains every index j with alpha_j<0. If m>=0, not all alpha_j can be negative. Hence the subsets containing the negative-index set form a simplex with at least one cone vertex. Its augmented cochain complex is exact. When every alpha_j>=0, the augmentation contributes exactly the ordinary monomial x^alpha in (S_p)_m. Therefore, for m>=0,
H^0(X_p,O(m))=(S_p)_m and H^i(X_p,O(m))=0 for all i>0.

For q>=q_0, every twist O(q-b_{i,nu}) in the sheafified resolution has nonnegative degree and is therefore acyclic by this Cech computation. Apply the Cech complex to the sheafified resolution. Computing first in the resolution direction gives the cohomology of tilde(Q(p))(q), because sheafification is localization and hence preserves exactness. Computing first in the Cech direction leaves the degree-q vector-space complex C_bullet(p)_q. That complex is exact except at its last cokernel Q(p)_q. Hence the canonical map
Q(p)_q -> H^0(X_p,tilde(Q(p))(q))
is an isomorphism and every higher cohomology group vanishes. This proves (2) without relative Serre vanishing or cohomology-and-base-change.

Step 4: the common polynomial and its degree. Exactness of the fixed specialized resolution gives, for every p and q,
h(q)=sum_i (-1)^i sum_nu dim_{k(p)}(S_p)_{q-b_{i,nu}},
where a negatively graded piece is zero. For q>=q_0,
dim(S_p)_{q-b}=binomial(n-1+q-b,n-1).
Thus the right side is one polynomial HP_Q(q), independent of p. This completes (1).

We justify the relation between its degree and projective support. A finite graded module over S_p has a finite homogeneous prime filtration: choose a homogeneous element whose annihilator is a homogeneous associated prime, insert the cyclic submodule it generates, and repeat on the Noetherian quotient. The factors are shifts of S_p/rho for homogeneous primes rho. If rho contains the irrelevant ideal, this factor contributes in only finitely many degrees and has empty projective support. Otherwise put delta=dim(S_p/rho). Since k(p) is infinite, homogeneous Noether normalization chooses delta degree-one elements y_1,...,y_delta whose images are algebraically independent and over whose polynomial ring k(p)[y_1,...,y_delta] the domain S_p/rho is finite. The inclusion of that polynomial ring gives a lower bound binomial(q+delta-1,delta-1) for the degree-q dimension. A finite homogeneous generating set over that polynomial ring gives an upper bound by a finite sum of shifted binomial polynomials of degree delta-1. Since the preceding paragraph already proves eventual polynomiality, the factor's polynomial has degree exactly delta-1 and positive leading coefficient. Additivity along the filtration shows that deg(HP_Q) is the maximum of delta-1 over primes in the projective support, namely d=dim Supp(tilde(Q(p))). It also shows that d is independent of p because HP_Q is common.

For d>=0, one fixed polynomial of degree d is bounded by B(q+1)^d after enlarging B, for q>=q_0. The common values h(q) in the finitely many degrees 0<=q<q_0 allow B to be enlarged once more, proving the bound for every q>=0. Summing gives a constant B' with sum_{0<=j<=L_0}h(j)<=B'(L_0+1)^{d+1}. If the projective support is empty, (2) gives Q(p)_q=H^0(X_p,0)=0 for all q>=q_0, uniformly. This proves (3).

Step 5: BBG specialization, with the realization quantifier made explicit. Let A_par=C[S_0], where S_0=W tensor Sym^2(T^*). The universal quadratic form gives the homogeneous map F_BBG in the statement; by R(2)_q=Sym^{q+2}(T), its degree-q fiber is Phi_H^(q), so Q(H)_q=coker(Phi_H^(q)).

Let Sigma be the proper complex algebraic exceptional set in Fact cc43163824c377fb. Choose a nonzero polynomial b in its vanishing ideal. Replace a by ab. Since A_par is a domain, ab is nonzero and D(ab) is a nonempty principal open contained in S_0 minus Sigma. The real vector space of real W-valued quadratic forms is Zariski dense in its complexification S_0: a complex polynomial vanishing on all real points is zero, by induction on the number of real coordinates. Therefore D(ab) contains a real closed point H_0.

Realize H_0 geometrically as follows. Identify neighborhoods of zero in the real forms of T and W with Euclidean vector spaces, and define the Monge immersion
f(x)=(x,(1/2)H_0(x,x))
from a neighborhood of zero in T_R to T_R direct_sum W_R. At zero, df is the inclusion of T_R, the normal space is W_R, and the normal component of the second derivative is H_0. Thus H_0 is the second fundamental form at zero of f for its induced Riemannian metric. Its complexification lies outside Sigma.

Facts 05c8cf7de3038a1d and cc43163824c377fb now apply at this one realizable point H_0. They give
dim Supp(tilde(Q(H_0)))=max{-1,r-1-(n-1)(n-2)/2}.
No assertion about arbitrary nonreal H is imported from those facts. Instead, Step 4 says that every prime of D(ab) has the same Hilbert polynomial as H_0, and Step 4 proves internally that the degree of that polynomial is the projective support dimension, with the zero polynomial equivalent to empty projective support. Hence the displayed support dimension propagates from H_0 to every prime of D(ab).

If r=n(n-1)/2-C, the propagated dimension is max{-1,n-C-2}. Clauses (1)-(3) give the per-degree, cumulative, and empty-support conclusions in the statement, making the uniform assertion of Fact 7f6a211d3315ae3b self-contained. Finally, Step 2 says that the localized universal kernel specializes to ker(Phi_H), and supplies one degree e whose fiber piece generates its sheaf. This is the uniform specialization and generation assertion used in Fact 46dafb510242359c. No relative Serre theorem, cohomology-and-base-change theorem, or unproved Hilbert-polynomial constancy statement is used.

## intuition
A generic module Groebner basis can be made monic after inverting finitely many parameter functions. Its finite Buchberger and Schreyer certificates then survive every specialization, fixing all standard monomials and all resolution shifts. The standard Cech cover of projective space converts that fixed resolution into a uniform global-section threshold. One real Monge realization fixes the BBG support dimension, and the common Hilbert polynomial propagates it to the whole localization.

[source_fact: 978faa72037df509]
predecessors (DAG): (none)

## statement
Let X be a normal integral Noetherian scheme, let E and F be finite-rank locally free O_X-modules, and let phi:E->F be an O_X-linear morphism. Then K:=ker(phi) is reflexive. If Z is a closed subset of X of codimension at least two, U:=X\Z, and j:U->X is the inclusion, then the natural map K->j_*(K|_U) is an isomorphism. Consequently: (i) for two such kernels K_1 and K_2, every isomorphism K_1|_U->K_2|_U extends uniquely to an isomorphism K_1->K_2; and (ii) if K_1 and K_2 are subsheaves of one locally free sheaf E and K_1|_U=K_2|_U as subsheaves of E|_U, then K_1=K_2 as subsheaves of E.

## proof
All claims are local except the extension assertions, so first work at a point x of X. Put A=O_{X,x}. Since X is normal and integral, A is a Noetherian normal local domain and satisfies Serre's condition S_2. Let I be the image of phi_x. There is an exact sequence 0 -> K_x -> E_x -> I -> 0. The module I is a submodule of the free A-module F_x, hence is torsion-free. Likewise K_x is torsion-free because it is a submodule of the free module E_x.

We show that K is S_2. If dim A is at least two, then depth(E_x)=depth(A) is at least two. If I is nonzero, choose a nonzero element a of the maximal ideal of A. Torsion-freeness of I makes multiplication by a injective on I, so depth(I) is at least one; if I=0 the same depth inequality is automatic. The depth lemma applied to 0 -> K_x -> E_x -> I -> 0 gives depth(K_x) at least min{depth(E_x),depth(I)+1}, hence at least two. If dim A=1, torsion-freeness of K_x gives depth(K_x) at least one; if dim A=0 there is no positive depth requirement. Thus depth(K_x) is at least min{2,dim A} for every x, so K is S_2.

For completeness, we justify the normal-scheme criterion now used. If M is a finite torsion-free S_2 module over a Noetherian normal domain A, the evaluation map M->M** is injective. At every prime of height at most one it is an isomorphism: at height zero this is linear algebra over the fraction field, while at height one the localization is a discrete valuation ring and every finite torsion-free module over it is free. Hence Q:=M**/M, if nonzero, is supported in height at least two. Choose an associated prime p of Q. Then depth(Q_p)=0, while S_2 gives depth(M_p)>=2 and torsion-freeness gives depth((M**)_p)>=1. The depth lemma applied to 0 -> M_p -> (M**)_p -> Q_p -> 0 would give depth(Q_p)>=min{depth(M_p)-1,depth((M**)_p}>=1, a contradiction. Therefore Q=0 and M is reflexive. Applying this to K proves the first assertion.

Now let j:U->X have complement of codimension at least two. We prove the required Hartogs property for a reflexive coherent sheaf R. On an affine open Spec(A), write R as the sheaf associated to a finite reflexive A-module M. A section over U is a rational section lying in M_p for every prime p belonging to U. Every prime of height at most one belongs to U. The preceding height-one description of a reflexive module gives M=intersection_{ht(p)<=1} M_p inside M tensor_A Frac(A): one inclusion is immediate; for the reverse, the quotient of the intersection by M would be supported in height at least two, and the same associated-prime depth argument just used rules it out. Thus sections over U extend uniquely, and R -> j_*(R|_U) is an isomorphism. Taking R=K proves the second assertion.

For (i), use K_a=j_*(K_a|_U) for a=1,2 and apply j_* to the given isomorphism on U. Applying the same construction to its inverse shows that the extension is an isomorphism. Uniqueness follows because two extensions have the same restriction to U and each K_a is identified with its pushforward from U.

For (ii), the common inclusion K_1|_U=K_2|_U -> E|_U has a unique extension into E, since K_a=j_*(K_a|_U) and E=j_*(E|_U). The two inclusions K_a->E are therefore the same extension under the canonical identification of K_1 and K_2 furnished by (i), so their images in E coincide. Hence K_1=K_2 as subsheaves of E.

## intuition
A kernel between vector bundles is a second syzygy: the image is torsion-free, so the depth lemma forces depth two for the kernel. On a normal scheme, torsion-free plus depth two is precisely what prevents information from being hidden on a codimension-two subset.

[source_fact: 46dafb510242359c]
predecessors (DAG): b38b20088526020d, cc43163824c377fb

## statement
Let T be a complex vector space of dimension n>=2, let W be a complex vector space of dimension r with 1<=r<n(n-1)/2 and a fixed nondegenerate symmetric bilinear form, and let K be the space of algebraic curvature tensors on T. For H in W tensor Sym^2(T^*) and q>=0, let Phi_H^(q):K^* tensor Sym^q(T)->W^* tensor Sym^(q+2)(T) be the degree-q BBG dual prolonged-Gauss map, using the fixed bilinear form to put the normal coefficient in W^*, and put P_H^(q)=ker(Phi_H^(q)). Let flat:W->W^* be the bilinear-form isomorphism and, for A in End(W^*), define A^*=flat^{-1} A flat in End(W). Then there exist an integer q_0>=0 and a nonempty Zariski-open dense subset U of W tensor Sym^2(T^*) such that, for every H in U and every B in W tensor Sym^2(T^*), the following are equivalent: (i) P_H^(q_0) is contained in P_B^(q_0); (ii) B=A^*H for a unique A in End(W^*). Equivalently, every direction B transverse to the End(W)-orbit of H is detected by failure of this one-sided kernel inclusion at the single uniform degree q_0.

## proof
Let S_0=W tensor Sym^2(T^*) be the affine parameter space, let A_0 be its integral Noetherian coordinate ring, and let R=A_0 tensor Sym(T) with its standard grading. The universal quadratic form defines a homogeneous R-linear BBG map
F:K^* tensor R -> W^* tensor R(2).
Let P,I,Q be its kernel, image, and cokernel. By the generic freeness lemma, after localizing A_0 at one nonzero element f, the finite R-modules I and Q are flat over A_0,f. The two exact sequences involving P,I,Q then remain exact after specialization, so for every H in the principal open S_f the specialized module P tensor k(H) is exactly the graded kernel module of Phi_H, not merely a submodule of it.

Choose finitely many homogeneous generators of P_f and let q_0 dominate all their degrees. For every H in S_f, the degree-q_0 piece P_H^(q_0) generates the associated kernel sheaf ker(Phi_H) on X=Proj(Sym T). Indeed, on a standard open where a linear coordinate ell is invertible, a homogeneous generator p of degree d<=q_0 is represented after twisting by the degree-q_0 element ell^(q_0-d)p. Intersect S_f with the BBG-general locus from fact cc43163824c377fb and call the resulting nonempty dense open U. Since r<n(n-1)/2, every H in U has coker(Phi_H) supported in codimension at least two.

Fix H in U and let B be arbitrary. Suppose P_H^(q_0) is contained in P_B^(q_0). Every element of P_B^(q_0) is a global section of ker(Phi_B)(q_0), regardless of whether the degree-q_0 sections generate that latter sheaf. Therefore the evaluation image of P_H^(q_0) is contained in ker(Phi_B). The former evaluation image is all of ker(Phi_H), by the preceding uniform-generation argument. Hence
ker(Phi_H) is contained in ker(Phi_B)
as subsheaves of K^* tensor O_X.

Fact b38b20088526020d now applies to the reference map Phi_H: its cokernel support has codimension at least two, and no genericity or cokernel condition is required for Phi_B. It yields a unique constant A in End(W^*) with Phi_B=A Phi_H and B=A^*H. This proves (i) implies (ii).

Conversely, if B=A^*H, equivariance of the BBG dual Gauss construction gives Phi_B^(q)=A composed with Phi_H^(q) for every q. Thus every vector killed by Phi_H^(q) is killed by Phi_B^(q), so P_H^(q) is contained in P_B^(q) for every q, in particular at q=q_0. Uniqueness of A follows either from fact b38b20088526020d or from generic surjectivity of Phi_H away from its codimension-two cokernel support.

## intuition
After shrinking the parameter space once, a single graded kernel piece generates the entire reference kernel sheaf. Inclusion of that one piece in another kernel therefore implies inclusion of the full sheaves. The verified one-sided Hartogs factorization then says the second Gauss map is obtained by a constant normal endomorphism, and polarization faithfulness recovers the second quadratic form. Thus transverse directions cannot hide beyond the uniform degree.

[source_fact: 490d61d9329ff7c7]
predecessors (DAG): 46dafb510242359c, b38b20088526020d

## statement
Let T_R be a real vector space of dimension n>=2, let W_R be a real vector space of dimension r with a positive-definite inner product, and assume 1<=r<n(n-1)/2. Let K_R be the space of real algebraic curvature tensors on T_R. For a real W_R-valued quadratic form H and q>=0, let Phi_H^(q):K_R^* tensor Sym^q(T_R)->W_R^* tensor Sym^(q+2)(T_R) be the real degree-q BBG dual prolonged-Gauss map, and put P_H^(q)=ker(Phi_H^(q)). For A in End(W_R^*), define A^*=flat^{-1} A flat in End(W_R), where flat is induced by the inner product. Then there exist an integer e>=0 and a nonempty real Zariski-open dense set U_R of W_R tensor Sym^2(T_R^*) with the following properties.

For each H in U_R there are finitely many real homogeneous elements p_1,...,p_m in P_H^(e), indeed a basis of P_H^(e), such that for every real D in W_R tensor Sym^2(T_R^*), simultaneous vanishing Phi_D^(e)(p_i)=0 for all i is equivalent to D=A^*H for a unique A in End(W_R^*). Put S_H={A^*H:A in End(W_R^*)}. For every D not in S_H and every q>=e, the restriction R_H,D^(q):=Phi_D^(q)|_{P_H^(q)} has
rank_R R_H,D^(q) >= dim_R Sym^(q-e)(T_R)=binomial(n+q-e-1,n-1).
The restricted map depends only on the class of D modulo S_H, so this bound is uniform over every nonzero projective transverse class [D] in P((W_R tensor Sym^2(T_R^*))/S_H).

These assertions have finite algebraic rank certificates. At degree e the linear evaluation map L_H:D->(Phi_D^(e)(p_1),...,Phi_D^(e)(p_m)) has kernel S_H; after choosing a complement to S_H, its full-column-rank maximal minors certify the first assertion. For q>=e, after choosing bases, the common vanishing of all binomial(n+q-e-1,n-1)-minors of R_H,D^(q) is exactly the failure of the displayed rank bound, and this determinantal locus is disjoint from the projective transverse space. On algebraic charts where the kernel spaces have chosen frames, these minors are polynomial in H and homogeneous polynomial in D. In particular the statement applies at r=n(n-1)/2-C for every integer C>=1 with r>=1.

## proof
Complexify T_R and W_R. Fact 46dafb510242359c supplies an integer e and a nonempty complex Zariski-open set U_C such that, for H in U_C and arbitrary complex D,
P_H^(e) contained in P_D^(e)
if and only if D=A^*H for a unique complex A in End(W^*). Replace U_C by its intersection with its complex conjugate. This is still nonempty because the complex parameter space is irreducible. The real points are Zariski dense in the complex parameter space, so the real locus U_R=U_C intersect (W_R tensor Sym^2(T_R^*)) is nonempty and real Zariski-open dense. Shrink it further, if necessary, to the constant-rank locus of Phi_H^(e); then the spaces P_H^(e) form an algebraic vector bundle of constant rank.

Fix real H in U_R and choose a real basis p_1,...,p_m of P_H^(e). If Phi_D^(e)(p_i)=0 for every i, then P_H^(e) is contained in P_D^(e). Fact 46dafb510242359c over the complexification gives D=A^*H for a unique complex A. Since D and H are real, conjugating gives D=conjugate(A)^*H; uniqueness implies A=conjugate(A), so A is real. Conversely, D=A^*H gives Phi_D^(q)=A Phi_H^(q) in every degree, hence it kills every p_i. This proves the finite witness assertion over the real numbers.

Now let D not belong to S_H. Some p_i must have v:=Phi_D^(e)(p_i) nonzero. Let q>=e. Because the BBG maps are homogeneous Sym(T_R)-module maps, for every s in Sym^(q-e)(T_R) one has s p_i in P_H^(q) and
Phi_D^(q)(s p_i)=s v.
The map s->s p_i is injective: p_i is a nonzero vector with polynomial components and Sym(T_R) is an integral domain. Likewise s->s v is injective, because a nonzero component of the vector-valued polynomial v remains nonzero after multiplication by a nonzero polynomial. Therefore the image of R_H,D^(q) contains a subspace isomorphic to Sym^(q-e)(T_R). This proves
rank R_H,D^(q)>=dim Sym^(q-e)(T_R)=binomial(n+q-e-1,n-1).
The bound is independent of D and q except through the displayed binomial.

If D is replaced by D+A^*H, then on P_H^(q)
Phi_{D+A^*H}^(q)=Phi_D^(q)+A Phi_H^(q)=Phi_D^(q).
Thus R_H,D^(q) depends only on the quotient class of D modulo S_H, and scaling D scales the restricted map without changing its rank. Hence the assertion is well defined and uniform on the projective quotient.

For the algebraic certificates, the map L_H is linear in D and its kernel is exactly S_H by the first part. The reference H has full normal span on U_R: otherwise every characteristic fiber would fail surjectivity, contradicting the codimension-at-least-two characteristic support built into fact 46dafb510242359c. Hence A->A^*H is injective and dim S_H=r^2. After choosing a complement, L_H has full column rank dim(W_R tensor Sym^2(T_R^*))-r^2, which is certified by its maximal minors.

For fixed q, R_H,D^(q) is a linear map between finite-dimensional spaces and its entries are linear in D once a basis of P_H^(q) is chosen. Rank below c_q:=binomial(n+q-e-1,n-1) is exactly the simultaneous vanishing of all c_q by c_q minors. The rank bound proves that these minors have no common zero at any nonzero projective transverse class. As H varies on a constant-rank algebraic chart, the kernels P_H^(q) admit algebraic frames; in such a frame the matrix entries, and hence the minors, are regular in H and homogeneous of degree c_q in D. Clearing a chart denominator gives ordinary polynomial minors without changing their nonvanishing locus on that chart. These are the stated finite determinantal equations for projective incidence.

## intuition
A single bounded-degree kernel element that a transverse direction fails to kill propagates to every higher degree by multiplication with arbitrary polynomials. Because the symmetric algebra has no zero divisors, these multiples remain linearly independent after applying the comparison Gauss map. This converts qualitative one-sided faithfulness into a sharp, uniform polynomial-rank lower bound and explicit determinantal witnesses.

[source_fact: ed5631bed4ae435c]
predecessors (DAG): (none)

## statement
Let k be a field, let B be an irreducible k-variety, let V→B be a vector bundle of rank m, and let T→B be a quasi-projective morphism of finite type whose every fiber has dimension at most h. Let E→T be a vector bundle and let a:T×_B V→E be a morphism over T that is affine-linear in the V-variable. Assume that at every t∈T the linear part L_t:V_{b(t)}→E_t has rank at least c. Let I={ (t,v)∈T×_B V:a(t,v)=0 }. If c>h, then the Zariski closure in V of the projection of I is a proper closed subset. More precisely, dim I≤dim B+h+m−c<dim V. This remains valid when T is a transverse open locus inside a projective history family: taking the closure of I along the omitted projective boundary cannot increase its dimension or make its projection dense.

## proof
For fixed t∈T, the fiber I_t is the solution set of the affine equation L_t(v)+a(t,0)=0 in the m-dimensional vector space V_{b(t)}. It is either empty or an affine translate of ker L_t, hence dim I_t≤m−rank L_t≤m−c. The fiber-dimension inequality for I→T gives dim I≤dim T+m−c. Since every fiber of T→B has dimension at most h, the same inequality gives dim T≤dim B+h. Therefore dim I≤dim B+h+m−c.

The vector-bundle total space V is irreducible of dimension dim B+m. If c>h, then dim I<dim V. By Chevalley's theorem the image of I in V is constructible, and the dimension of its Zariski closure is at most dim I. Hence that closure has dimension strictly smaller than dim V and is a proper closed subset.

No properness assumption on T→B is needed. In particular, suppose T is obtained from a projective history family by deleting a boundary, such as the locus where a transverse projective coordinate vanishes. The incidence I is still quasi-projective and of the dimension just proved. Its closure in any projective compactification has the same dimension as I: every irreducible component of a closure contains the corresponding component of I as a dense open subset. Thus boundary points arising in that closure cannot create a component of larger dimension. Equivalently, the constructible-image argument already bounds the closure of the projection directly. Therefore the omitted boundary cannot turn the bad projection into a dense subset of V.

[source_fact: 41b7336e80a21b52]
predecessors (DAG): (none)

## statement
Let T and W be complex vector spaces of dimensions n and r, put p=n(n+1)/2, and assume 1<=r<=p-n=n(n-1)/2. For a surjective linear map h:S^2(T)->W, let U_h be the r-dimensional subspace im(h^*:W^*->S^2(T^*)). Then the following are equivalent for a nonzero covector xi in T^*: (i) h(ker(xi),T) is not all of W; (ii) the projective subspace P(U_h) contains the Veronese point [xi^2]. Moreover, among all surjective h, the condition h(ker(xi),T)=W for every nonzero xi is a nonempty Zariski-open condition. Equivalently, a general r-dimensional subspace of S^2(T^*) is disjoint from the Veronese variety {[xi^2]:[xi] in P(T^*)}.

## proof
Because h is surjective, h^*:W^*->S^2(T^*) is injective and U_h has dimension r. Fix nonzero xi. If h(ker(xi),T) is a proper subspace of W, choose nonzero lambda in W^* annihilating it. The nonzero symmetric bilinear form b:=h^*(lambda)=lambda composed with h then satisfies b(v,w)=0 for every v in ker(xi) and w in T. Hence ker(xi) is contained in the kernel of the linear map v↦b(v,·). Since ker(xi) has codimension one, b has rank at most one. It is nonzero because h^* is injective, so symmetry implies b=c xi^2 for some nonzero scalar c. Thus [xi^2] belongs to P(U_h). Conversely, if h^*(lambda)=c xi^2 with lambda and c nonzero, then lambda annihilates h(ker(xi),T), so that image is proper. This proves the equivalence.

It remains to prove generic avoidance. Let V=S^2(T^*), so dim V=p, let X be the Veronese variety in P(V), and let Gr(r,V) be the Grassmannian of r-dimensional subspaces of V. The incidence variety I={(U,x) in Gr(r,V) times X : x belongs to P(U)} is closed. For fixed x in X, the set of U containing the line represented by x is Gr(r-1,V/<x>) and has dimension (r-1)(p-r). Therefore dim I=(n-1)+(r-1)(p-r), while dim Gr(r,V)=r(p-r). The assumed inequality r<=p-n is equivalent to n-1<p-r, so dim I<dim Gr(r,V). Since X is projective, the projection of I to Gr(r,V) is closed; the dimension inequality makes it proper. Its complement is consequently a nonempty Zariski-open set of r-planes disjoint from X. Surjective h are in bijection, up to the irrelevant choice of an isomorphism W^*≅U_h, with such r-planes, so the same condition is nonempty Zariski open among surjective h.

## intuition
Failure to span W along a hyperplane means some normal covector sees a scalar second fundamental form with that hyperplane in its kernel, hence a rank-one square. The target codimension bound is exactly the Grassmannian dimension threshold for a general shape-form subspace to avoid all such squares.

[source_fact: a4288ce6dcd9e603]
predecessors (DAG): c5b0dc4890fa8b00, 45ea3b0d271f8fd2

## statement
Let \(V\) be a complex vector space of dimension \(n\), let \(W\) be a complex vector space with a nondegenerate symmetric complex-bilinear form \(b\), and let \(h:S^2V\to W\) satisfy
\[
h(\ker\xi,V)=W\qquad\text{for every }0\ne\xi\in V^*.
\]
Let \(U_b=\{B\in\operatorname{End}(W):B^*=B\}\), let \(E_W=\operatorname{End}(W)\), and put \(P=\operatorname{Sym}(V)\), with \(P_j=\operatorname{Sym}^j(V)\) for \(j\ge0\) and \(P_j=0\) for \(j<0\).  For every integer \(q\ge0\), put
\[
\mathcal A_q=\operatorname{Sym}^q(V^*)\otimes U_b\ \oplus\
\operatorname{Sym}^{q-1}(V^*)\otimes V^*\otimes E_W.
\]
Define the weighted degree-\(q\) full-tensor top-symbol map
\[
\tau_q:\mathcal A_q\longrightarrow\mathcal T_{M,q}\oplus\mathcal T_{C,q}\oplus\mathcal T_{R,q},
\]
where
\[
\begin{aligned}
\mathcal T_{M,q}&=\operatorname{Sym}^{q-1}(V^*)\otimes V^*\otimes U_b,\\
\mathcal T_{C,q}&=\operatorname{Sym}^{q-1}(V^*)\otimes\Lambda^2(V^*)\otimes V^*\otimes W,\\
\mathcal T_{R,q}&=\operatorname{Sym}^{q-2}(V^*)\otimes\Lambda^2(V^*)\otimes E_W,
\end{aligned}
\]
with a summand interpreted as zero when its symmetric exponent is negative, by the following formulas for \(S_q\in\operatorname{Sym}^q(V^*)\otimes U_b\) and \(C_{q-1}\in\operatorname{Sym}^{q-1}(V^*)\otimes V^*\otimes E_W\):
\[
\begin{aligned}
m_q(S_q,C_{q-1})(U_1,\ldots,U_{q-1};X)
 &=S_q(U_1,\ldots,U_{q-1},X)\\
 &\quad-C_{q-1}(U_1,\ldots,U_{q-1};X)
       -C_{q-1}(U_1,\ldots,U_{q-1};X)^*,\\
c_q(C_{q-1})(U_1,\ldots,U_{q-1};X,Y,Z)
 &=C_{q-1}(U_1,\ldots,U_{q-1};X)h(Y,Z)\\
 &\quad-C_{q-1}(U_1,\ldots,U_{q-1};Y)h(X,Z),\\
r_q(C_{q-1})(U_1,\ldots,U_{q-2};X,Y)
 &=C_{q-1}(U_1,\ldots,U_{q-2},X;Y)\\
 &\quad-C_{q-1}(U_1,\ldots,U_{q-2},Y;X),
\end{aligned}
\]
and \(\tau_q=(m_q,c_q,r_q)\).

For \(q\ge2\), this is the actual combined highest-order map on the pair \((S_q,C_{q-1})\) in the \((q-1)\)-fold prolongations of equations \((M)\), \((C)\), and the \((q-2)\)-fold prolongation of equation \((R)\) in verified fact \(83262d07e4a149ea\).

There is an explicit finite graded \(P\)-presentation
\[
\delta_h:\mathcal B\longrightarrow\mathcal A^\vee,\qquad
Z_h:=\operatorname{coker}(\delta_h),
\]
where the shifts are defined by \(P(-a)_q=P_{q-a}\) and
\[
\begin{aligned}
\mathcal A^\vee&=(P\otimes U_b^*)\oplus(P(-1)\otimes V\otimes E_W^*),\\
\mathcal B&=(P(-1)\otimes V\otimes U_b^*)\\
&\quad\oplus(P(-1)\otimes\Lambda^2V\otimes V\otimes W^*)\\
&\quad\oplus(P(-2)\otimes\Lambda^2V\otimes E_W^*),
\end{aligned}
\]
such that \((\delta_h)_q=\tau_q^*\).  Consequently,
\[
(Z_h)_q\cong(\ker\tau_q)^*
\]
canonically for every \(q\ge0\).  Multiplication by \(v\in P_1=V\) on \(Z_h\), under this identification, is dual to simultaneous contraction by \(v\) in one symmetric derivative slot of \(S_{q+1}\) and \(C_q\).

For every \(0\ne\xi\in V^*\), after choosing \(\xi\) to trivialize the fibers of the shifted line bundles at \([\xi]\in\operatorname{Proj}(P)\), the fiber map \(\delta_h([\xi])\) is exactly the transpose of
\[
\begin{aligned}
\xi(X)S-C_X-C_X^*&=0,\\
C_Xh(Y,Z)-C_Yh(X,Z)&=0,\\
\xi(X)C_Y-\xi(Y)C_X&=0.
\end{aligned}
\]
Under the invertible full-fiber change of variables
\[
\widehat S=S/2,\qquad \widehat A_X=C_X-\xi(X)\widehat S,
\]
these equations say that \(\widehat A_X^*=-\widehat A_X\) and become exactly
\[
(\xi(X)\widehat S+\widehat A_X)h(Y,Z)
=(\xi(Y)\widehat S+\widehat A_Y)h(X,Z),\qquad
\xi(X)\widehat A_Y-\xi(Y)\widehat A_X=0.
\]
Thus the fiber is the transpose of the rank-one amplitude system of verified fact \(c5b0dc4890fa8b00\), as an equality of the full projective fiber maps and not as an inference from a pure-power ansatz.  It follows that \(\ker\tau_q=0\) for every sufficiently large \(q\).  In particular, for every \(h\) in the generic spanning locus of \(c5b0dc4890fa8b00\), the actual prolonged \((M),(C),(R)\) top symbol used in Step 1 of \(83262d07e4a149ea\) is injective in every sufficiently high weighted degree.

## proof
We prove the assertions in five steps.

1. Identification of the actual full-tensor top symbol.

The same-span equations relevant here are
\[
(M)\quad D_Xs=c_X+c_X^*,\qquad
(C)\quad c_Xh(Y,Z)=c_Yh(X,Z),\qquad
(R)\quad (d^Dc)(X,Y)=R^D(X,Y)\circ s.
\]
Use fully symmetrized covariant derivative slots.  In the \((q-1)\)-fold prolongation of \((M)\), the only terms containing \(q\) derivatives of \(s\) or \(q-1\) derivatives of \(c\) are
\[
S_q(U_1,\ldots,U_{q-1},X)
-C_{q-1}(U_1,\ldots,U_{q-1};X)
-C_{q-1}(U_1,\ldots,U_{q-1};X)^*.
\]
The connection coefficients multiply lower derivatives of the unknowns and hence do not change this highest part.

Equation \((C)\) is algebraic in \(c\) and \(h\).  After \(q-1\) derivatives, the terms in which every derivative falls on \(c\) give exactly \(c_q(C_{q-1})\); every term in which a derivative falls on \(h\) contains at most \(q-2\) derivatives of \(c\).

In the \((q-2)\)-fold prolongation of \((R)\), the highest derivative of \(c\) is obtained by differentiating the exterior derivative once more than the \(q-2\) displayed derivative slots.  Alternating that last derivative slot with the one-form slot of \(c\) gives exactly \(r_q(C_{q-1})\).  The right side \(R^D\circ s\) contains at most \(q-2\) derivatives of \(s\), and derivatives of the background coefficients multiply lower derivatives of the unknowns.  Commuting two covariant derivatives replaces their antisymmetric part by curvature acting on an unknown with fewer free derivative slots, so commutator terms are also lower order.  Therefore the three formulas in the statement give the actual top map on arbitrary tensors \(S_q,C_{q-1}\), not only on tensors that are pure powers of one covector.

2. The finite graded presentation and all shifts.

Define \(j_b:U_b^*\to E_W^*\) by
\[
j_b(\lambda)(B)=\lambda(B+B^*).
\]
For \(u\in W\) and \(\omega\in W^*\), define \(\phi_{u,\omega}\in E_W^*\) by
\[
\phi_{u,\omega}(B)=\omega(Bu).
\]
The graded map \(\delta_h\) is specified on homogeneous pure tensors by the following three formulas:
\[
\begin{aligned}
\delta_M(f\otimes X\otimes\lambda)
 &=\bigl(Xf\otimes\lambda,\,-f\otimes X\otimes j_b(\lambda)\bigr),\\
\delta_C(f\otimes(X\wedge Y)\otimes Z\otimes\omega)
 &=\bigl(0,\,
 f\otimes X\otimes\phi_{h(Y,Z),\omega}
 -f\otimes Y\otimes\phi_{h(X,Z),\omega}\bigr),\\
\delta_R(f\otimes(X\wedge Y)\otimes\mu)
 &=\bigl(0,\,
 Xf\otimes Y\otimes\mu-Yf\otimes X\otimes\mu\bigr).
\end{aligned}
\]
In the first two formulas \(f\in P_{q-1}\); in the third \(f\in P_{q-2}\).  The first component of \(\delta_M\) lies in \(P_q\otimes U_b^*\), while every displayed second component lies in \(P_{q-1}\otimes V\otimes E_W^*\).  Thus all three maps have graded degree zero for the shifts in the statement.  The formulas are \(P\)-linear, so their direct sum is a homomorphism between finite-rank graded free \(P\)-modules.

Pair the displayed formulas against arbitrary \(S_q,C_{q-1}\).  The first formula pairs to \(m_q(S_q,C_{q-1})\), the second to \(c_q(C_{q-1})\), and the third to \(r_q(C_{q-1})\), using the canonical pairing of an alternating form with \(X\wedge Y\).  Hence \((\delta_h)_q=\tau_q^*\).

For every linear map between finite-dimensional vector spaces, restriction of linear functionals gives
\[
\operatorname{coker}(\tau_q^*)\cong(\ker\tau_q)^*.
\]
Since \((Z_h)_q=\operatorname{coker}((\delta_h)_q)\), this proves the claimed canonical isomorphism.

The \(P\)-module action is the quotient action induced by multiplication on the two summands of \(\mathcal A^\vee\).  Under the standard pairings
\(\operatorname{Sym}^q(V)\times\operatorname{Sym}^q(V^*)\to\mathbb C\), multiplication by \(v\in V\) is adjoint to contraction by \(v\).  Therefore multiplication by \(v\) on \((Z_h)_q\cong(\ker\tau_q)^*\) is dual to
\[
(S_{q+1},C_q)\longmapsto
(\iota_vS_{q+1},\iota_vC_q).
\]
The defining formulas for \(\tau_q\) show directly that this contraction maps \(\ker\tau_{q+1}\) into \(\ker\tau_q\), which is the dual form of the already established \(P\)-linearity.

3. Exact projective-fiber calculation.

The sheafified presentation on \(\operatorname{Proj}(P)=\mathbb P(V^*)\) contains the twists \(\mathcal O(-1)\) and \(\mathcal O(-2)\) corresponding to \(P(-1)\) and \(P(-2)\).  Fix \(0\ne\xi\in V^*\) and use the representative \(\xi\) to identify the fibers of these line bundles with \(\mathbb C\).  Evaluating each polynomial factor \(X\in P_1=V\) at \(\xi\) replaces it by \(\xi(X)\).  Transposing the three evaluated formulas for \(\delta_h\) therefore gives, on an arbitrary fiber amplitude \((S,C)\in U_b\oplus(V^*\otimes E_W)\),
\[
\begin{aligned}
\xi(X)S-C_X-C_X^*,\\
C_Xh(Y,Z)-C_Yh(X,Z),\\
\xi(X)C_Y-\xi(Y)C_X.
\end{aligned}
\]
This is an equality of finite-dimensional fiber maps obtained by base change from the full graded presentation.

Put \(\widehat S=S/2\) and
\(\widehat A_X=C_X-\xi(X)\widehat S\).  The first fiber equation is equivalent to
\[
C_X+C_X^*=2\xi(X)\widehat S,
\]
and hence to
\[
\widehat A_X^*
=C_X^*-\xi(X)\widehat S
=\xi(X)\widehat S-C_X
=-\widehat A_X.
\]
Substitution \(C_X=\xi(X)\widehat S+\widehat A_X\) in the second equation gives
\[
(\xi(X)\widehat S+\widehat A_X)h(Y,Z)
=(\xi(Y)\widehat S+\widehat A_Y)h(X,Z).
\]
The terms containing \(\xi(X)\xi(Y)\widehat S\) cancel in the third equation and give
\[
\xi(X)\widehat A_Y-\xi(Y)\widehat A_X=0.
\]
Conversely these equations and skew-adjointness reconstruct all three original fiber equations.  Thus this is an invertible equivalence of the whole fiber amplitude spaces.  The resulting two equations are precisely the amplitude system in verified fact \(c5b0dc4890fa8b00\).

4. Empty projective support.

By verified fact \(c5b0dc4890fa8b00\), under the spanning hypothesis \(h(\ker\xi,V)=W\), the transformed amplitude system has only
\(\widehat S=0\) and \(\widehat A=0\).  Hence \(S=0\) and \(C=0\), so the transpose of \(\delta_h([\xi])\) is injective.  All fiber spaces are finite-dimensional; therefore \(\delta_h([\xi])\) is surjective.  Consequently the fiber of \(Z_h\) at \([\xi]\) is zero.

The module \(Z_h\) is finitely generated because it is the cokernel of a map between finite-rank free \(P\)-modules.  At a homogeneous prime representing a point of \(\operatorname{Proj}(P)\), vanishing of its residue-field fiber implies vanishing of its localization by Nakayama's lemma.  Since this holds at every projective point, the projective support of \(Z_h\) is empty.

5. High-degree injectivity.

Apply verified fact \(45ea3b0d271f8fd2\) to the finitely generated graded \(P\)-module \(Z_h\).  Empty projective support implies \((Z_h)_q=0\) for every sufficiently large \(q\).  The canonical identification
\[
(Z_h)_q\cong(\ker\tau_q)^*
\]
then gives \(\ker\tau_q=0\) for every sufficiently large \(q\).

Finally, verified fact \(c5b0dc4890fa8b00\) supplies a Zariski-open dense locus of surjective \(h:S^2V\to W\) with the required spanning property when
\(r=n(n+1)/2-n-C\ge1\) and \(C\ge1\).  Therefore the conclusion applies on exactly the generic locus used in Step 1 of verified fact \(83262d07e4a149ea\).

## intuition
Dualizing the entire prolonged tensor symbol, with shifts recording the one-order offset between s and c, turns the symbol sequence into one finite graded module. Evaluating its sheaf presentation at a projective covector gives the amplitude system exactly; no pure-power extrapolation is needed. Generic spanning kills every fiber, and graded support theory then kills every sufficiently high full symbol.

[source_fact: 45ea3b0d271f8fd2]
predecessors (DAG): (none)

## statement
Let S=C[x_1,...,x_n] with its standard grading, let S_+=(x_1,...,x_n), and let M be a finitely generated graded S-module. The projective support of M is empty if and only if M_q=0 for every sufficiently large degree q. In particular, an empty complex projective characteristic variety for a finitely generated graded symbol module implies finite type at the symbolic level: all sufficiently high homogeneous symbol spaces vanish.

## proof
First assume that the projective support of M is empty. Equivalently, every homogeneous prime ideal containing Ann(M) also contains S_+, so the radical of Ann(M) contains S_+. Since S_+ is finitely generated, there is an integer k>=1 such that S_+^k is contained in Ann(M). Choose homogeneous generators m_1,...,m_l of M and let d be the maximum of their degrees. If q>=d+k, every homogeneous element of M_q is a sum of terms f_i m_i with f_i homogeneous of degree q-deg(m_i)>=k. Every such f_i lies in S_+^k and therefore annihilates M. Hence M_q=0.

Conversely, assume M_q=0 for q>=q_0. Because M is finitely generated by homogeneous elements, there is an integer N such that S_+^N M=0: choose N so large that multiplying any chosen homogeneous generator by a homogeneous polynomial of degree N lands in degree at least q_0. Let P be a homogeneous prime representing a point of Proj(S). By definition P does not contain S_+, so some variable x_i is not in P. The element x_i^N belongs to S_+^N and annihilates M, while it becomes a unit in the localization S_P. Therefore M_P=0. This holds at every point of Proj(S), so the projective support is empty.

## intuition
With no nonzero characteristic covector, the symbol module is supported only at the irrelevant origin. A finitely generated graded module supported there is killed by a power of the irrelevant ideal, so prolongations eventually vanish.

--- notes (operator editorial direction for this round) ---
GAP-FILL ONLY. Preserve the preamble, bibliography, confirmed citations, main statements, labels, notation, and all mathematics outside the five localized repairs. Do not globally rewrite, compress, add an external reference, or mention the verification pipeline. Use prose-first explanations and explicit formulas. The goal is to replace each named graduate-level black box by the following paper-specific elementary argument.

1. THEOREM 3.1 (uniform Hilbert assertion). Keep the existing generic-freeness argument proving that the entire Hilbert function h(q) is common to every H in the principal open, and keep the conjugation-stable open and real Monge point H_0. Replace the two Hilbert--Serre invocations by a self-contained elementary graded lemma and apply it only to M=coker Phi_{H_0}. It is enough to obtain eventual polynomial degree AT MOST d, not equality; the theorem only needs the O(q^d) bound, and BBG already identifies the support dimension d on the general locus.

Include a direct homogeneous Nullstellensatz consequence, with its short proof rather than merely naming it: if J is a homogeneous ideal of P=C[x_1,...,x_n] whose affine zero set is {0}, then every x_i has a power x_i^{e_i} in J and hence P_+^N subset J for N=1+sum(e_i-1). Prove radical membership by the Rabinowitsch identity: J+(1-yf) has no common zero and hence is the unit ideal; justify the needed weak Nullstellensatz in-line via Zariski's lemma (a field finitely generated as a C-algebra is a finite algebraic extension of C and hence C), including a compact proof of Zariski's lemma rather than only naming it.

For nonempty X=Proj(P/Ann M) of dimension d, choose d+1 linear forms y_0,...,y_d with no common point on X, explaining the successive hyperplane choice: at each stage avoid the finitely many top-dimensional irreducible components, so a nonzero hyperplane section lowers every remaining component dimension, and after d+1 choices the intersection is empty. Apply the preceding homogeneous consequence to Ann M+(y_0,...,y_d). It implies that P/Ann M, and therefore M, is finite as a graded module over C[t_0,...,t_d] acting by t_i=y_i: explicitly, in sufficiently high degree every class is a sum y_i times a class of one lower degree, and downward induction reduces to finitely many low-degree generators.

Then prove, by induction on s, that any finite graded module N over C[t_0,...,t_{s-1}] has an eventually polynomial Hilbert function of degree at most s-1. Use the exact multiplication sequence with K=(0:_N t_{s-1}) and C=N/t_{s-1}N to derive
dim N_q-dim N_{q-1}=dim C_q-dim K_{q-1};
K and C are finite modules over s-1 variables, and a discrete antiderivative completes the induction. Treat s=0 explicitly. If X is empty, apply the homogeneous consequence directly to Ann M and use a bound on generator degrees to get M_q=0 eventually. Since h(q) is common in every degree, the one-fiber result gives one polynomial, threshold, O((q+1)^d) bound, and empty-support vanishing uniformly for all H. Enlarge the constant for the finitely many low degrees and sum. Remove every remaining reliance here on “Hilbert--Serre”.

2. PROPOSITION 3.3. Narrow it to exactly the BBG projective-space factorization used downstream, retain label prop:hartogs, and retitle it “Codimension-two BBG factorization”. Delete the unused general normal-scheme statement and all Depth/S2/reflexive material. State for X=P(T^*) and the two BBG maps phi_H, phi_B that codim Supp(coker phi_H)>=2 plus ker phi_H subset ker phi_B gives a unique constant A with phi_B=A phi_H and B=A^sharp H.

Prove it directly. At the generic point phi_H is surjective, so kernel containment gives a unique rational matrix A_eta. At every codimension-one point x, phi_{H,x} is surjective; choose a right inverse s_x, put A_x=phi_{B,x}s_x, and use u-s_x phi_H(u) in ker phi_H to prove phi_B=A_x phi_H. Hence A_eta is regular at every divisor. For each matrix entry write a=p/q with coprime homogeneous p,q of equal degree in the UFD Sym T. If q were nonconstant, an irreducible homogeneous factor would define a projective codimension-one divisor and give a pole, contradiction. Thus p and q have degree zero and a is constant. Equality at the generic point then holds everywhere. Preserve the existing direct identities phi_{A^sharp H}=A phi_H and injectivity of H↦phi_H for n>=2 to obtain B=A^sharp H. Uniqueness follows from generic surjectivity. End by retaining the BBG-general codimension estimate. Do not leave any general Hartogs/reflexive claim.

3. THEOREM 4.2, STEP 3. Replace the abstract vector-bundle/constant-rank/fiber-dimension passage by explicit finite minor charts and elimination. Write the lower-history equations in a fixed ambient history vector space as M(b)z=0. On the locally closed chart where a chosen rho-by-rho minor is nonzero and all (rho+1)-minors vanish, split z=(z_P,z_F) and write z_P=-M_{R,P}^{-1}M_{R,F}z_F. On a projective chart normalize one nonzero free coordinate to 1, leaving d-1<=h history parameters. Express transversality without a quotient bundle: on a chart where an r-by-r minor H_I is invertible, D_0 lies in End(W)∘H iff
D_{0,I^c}-D_{0,I}H_I^{-1}H_{I^c}=0;
cover the transverse locus by choosing a nonzero scalar entry of this residual.

Likewise use finite nonzero-minor charts for the kernel of Phi_H^(q), substitute its explicitly solved free coordinates into the fresh equation, and obtain R(b,u)J_q+ell(b,u)=0. The earlier multiplication argument gives rank R>=c_q. On a chart with a chosen nonzero c_q-by-c_q minor, split J_q=(J_P,J_F) and explicitly solve
J_P=-R_{R,P}^{-1}(R_{R,F}J_F+ell_R).
The actual incidence is a locally closed subset of this parameter space, so each chart has dimension at most dim(base chart)+(d-1)+(m-c_q), which is strictly below dim(base chart)+m since d-1<=h<c_q. This is a direct parameter count, not an invocation of a constant-rank or fiber-dimension theorem. For each irreducible chart component Z, retain the existing function-field inclusion for the closure Y of its image, yielding dim Y<=dim Z; finitely many charts/components give a proper closed union. Delete the unnecessary sentence about adding a projective boundary.

4. THEOREM 5.1 generic spanning. Let E=S^2 V^* and define the incidence of ([xi],L) with <xi^2> subset L. On standard row-reduced affine Grassmann charts, explicitly note that after fixing [xi], L/<xi^2> has (r-1)(p-r) free coordinates; together with n-1 coordinates for [xi], every incidence chart has dimension (n-1)+(r-1)(p-r). Let Y be the Zariski closure of its image in Gr(r,E), by definition. For each irreducible component, dominance onto its image closure gives C(Y)⊂C(Z), hence dim Y<=dim Z. Since dim Gr=r(p-r), codim Y>=p-r-n+1=C+1>0. Thus its complement is nonempty open. Do not say projectivity makes the image closed and do not invoke proper mapping. Explain that, after b identifies W with W^*, any r-plane L in E is the image of the dual of some surjective h:S^2 V→W, so h↦H_h is surjective onto the Grassmannian and the inverse image of the good open is nonempty open dense.

5. THEOREM 5.2 STEP 1. Keep the explicit full graded module and the identification (Z_h)_q ≅ (ker tau_q)^*. Replace only the Nakayama/support paragraph. Choose homogeneous bases, let D(x) be the matrix of delta_h and G=P⊗B^* ⊕ P(-1)⊗E^* its target, of free rank m. Let Delta_J be all maximal minors from m source columns. Fiberwise surjectivity at every nonzero xi says these homogeneous minors have no common nonzero zero. Apply the homogeneous Nullstellensatz consequence already proved in Theorem 3.1 to I_D=(Delta_J), obtaining P_+^N subset I_D. For each square submatrix D_J, the adjugate identity D_J adj(D_J)=Delta_J I_m, after reinserting its columns, gives Delta_J G subset im delta_h. Therefore P_+^N G subset im delta_h. Since G_q=P_q⊗B^* ⊕ P_{q-1}⊗E^*, one has G_q=(P_+^N G)_q for q>=N+1. Thus delta_{h,q} is surjective and tau_q is injective in all such degrees; set q_0=max(2,N+1). Remove Nakayama and all sheaf-support/annihilator claims from this step.

After making only these five repairs, check cross-references and compile. Do not alter the author placeholder, add citations, change the reference ledger, or introduce any internal fact identifiers.
===== END TRIGGER =====

codex
I’m applying the gap-fill contract exactly as scoped: five localized proof repairs, with no changes to the preamble, bibliography, author placeholders, citations, or unrelated mathematics.
codex
%%%PATCH%%%
<<<<<<< FIND
For the uniform Hilbert assertion, set
\[
S_0=W\otimes S^2T^*,\qquad A_0=\C[S_0],\qquad
\mathscr R=A_0\otimes\operatorname{Sym}(T).
\]
The universal quadratic form defines a homogeneous \(\mathscr R\)-linear map
\[
F\colon K(T)^*\otimes\mathscr R\longrightarrow W^*\otimes\mathscr R(2),
\qquad
Q=\coker F.
\]
Apply generic freeness \cite[Corollary~2.6]{CS24} once to the finitely generated graded \(\mathscr R\)-module \(Q\). After replacing \(A_0\) by a nonzero degree-zero localization \(A\), the module
\[
Q_A=Q\otimes_{A_0}A
\]
is flat, and in fact free, over \(A\). Its grading is an \(A\)-module direct sum. Hence every piece \((Q_A)_q\) is a direct summand of an \(A\)-free module. It is also a finite \(A\)-module, because it is the cokernel of the finite degree-\(q\) presentation induced by \(F\). Thus \((Q_A)_q\) is finite locally free. Since \(\Spec A\) is irreducible, its rank
\[
h(q)=\rank_A(Q_A)_q
\]
is constant.

For every \(H\in\Spec A\), right exactness of tensor product gives
\[
(Q_A)_q\otimes_A k(H)
 =
\coker\Phi_H^{(q)}.
\]
Consequently,
\[
\dim_{k(H)}\coker\Phi_H^{(q)}=h(q)
\]
for every \(q\), not merely for large \(q\). Hilbert--Serre applied to one fiber writes its Hilbert series with denominator \((1-t)^n\); therefore there are a polynomial \(P_Q(q)\) and an integer \(q_1\) such that
\[
h(q)=P_Q(q)\qquad(q\geq q_1).
\]
The same polynomial and the same threshold work for every fiber because the entire function \(h(q)\) is common.

Intersect the localized parameter space with the BBG-general locus and its complex conjugate, and shrink to a nonempty conjugation-stable principal open \(\mathcal U\). Real points are Zariski dense in the complex affine parameter space, so \(\mathcal U\) contains a real point \(H_0\). The Monge immersion
\[
x\longmapsto\left(x,\frac12H_0(x,x)\right)
\]
has second fundamental form \(H_0\) at the origin. The BBG dimension calculation from the first part of the proof therefore applies to this realizable point and gives
\[
\dim\supp(\coker\phi_{H_0})
 =
\max\{-1,r-1-t\}.
\]
Hilbert--Serre identifies the degree of the eventual nonzero polynomial with the dimension of the projective support. Since \(P_Q\) is common, this dimension propagates from \(H_0\) to every \(H\in\mathcal U\).

If the common support dimension is \(d\geq0\), one fixed polynomial of degree \(d\) is bounded by \(A(q+1)^d\) in all degrees \(q\geq q_1\). The finitely many common values \(h(q)\) for \(q<q_1\) enlarge \(A\) once and give
\[
\dim_\C\coker\Phi_H^{(q)}
 \leq A(q+1)^d
\]
uniformly for every \(q\geq0\). Summation gives the cumulative estimate. If the projective support is empty, the common Hilbert polynomial is zero, so
\[
\coker\Phi_H^{(q)}=0
\]
for every \(H\in\mathcal U\) and every \(q\geq q_1\). Substituting
\[
\max\{-1,n-C-2\}
\]
for the BBG support dimension gives the final claims.
\end{proof}
=======
For the uniform Hilbert assertion, set
\[
S_0=W\otimes S^2T^*,\qquad A_0=\C[S_0],\qquad
\mathscr R=A_0\otimes\operatorname{Sym}(T).
\]
The universal quadratic form defines a homogeneous \(\mathscr R\)-linear map
\[
F\colon K(T)^*\otimes\mathscr R\longrightarrow W^*\otimes\mathscr R(2),
\qquad
Q=\coker F.
\]
Apply generic freeness \cite[Corollary~2.6]{CS24} once to the finitely generated graded \(\mathscr R\)-module \(Q\). After replacing \(A_0\) by a nonzero degree-zero localization \(A\), the module
\[
Q_A=Q\otimes_{A_0}A
\]
is flat, and in fact free, over \(A\). Its grading is an \(A\)-module direct sum. Hence every piece \((Q_A)_q\) is a direct summand of an \(A\)-free module. It is also a finite \(A\)-module, because it is the cokernel of the finite degree-\(q\) presentation induced by \(F\). Thus \((Q_A)_q\) is finite locally free. Since \(\Spec A\) is irreducible, its rank
\[
h(q)=\rank_A(Q_A)_q
\]
is constant.

For every \(H\in\Spec A\), right exactness of tensor product gives
\[
(Q_A)_q\otimes_A k(H)
 =
\coker\Phi_H^{(q)}.
\]
Consequently,
\[
\dim_{k(H)}\coker\Phi_H^{(q)}=h(q)
\]
for every \(q\), not merely for large \(q\).

We next prove the elementary graded assertion needed to control this common
function. Let
\[
P=\C[x_1,\ldots,x_n],\qquad P_+=(x_1,\ldots,x_n),
\]
and let \(M\) be a finite graded \(P\)-module. If
\[
X_M=\Proj\bigl(P/\operatorname{Ann}_P(M)\bigr)
\]
is nonempty of dimension \(d\), then \(\dim_\C M_q\) is eventually a
polynomial in \(q\) of degree at most \(d\). If \(X_M\) is empty, then
\(M_q=0\) for all sufficiently large \(q\).

We begin with the homogeneous Nullstellensatz consequence used below. If
\(J\subset P\) is homogeneous and its affine zero set is \(\{0\}\), then
\[
P_+^N\subset J
\]
for some \(N\). Here is a proof. The weak Nullstellensatz follows from the
following form of Zariski's lemma. If a field \(L\) is finitely generated as a
\(\C\)-algebra, choose a maximal algebraically independent subfamily
\(t_1,\ldots,t_s\) of a finite set of algebra generators. The remaining
generators are algebraic over \(\C(t_1,\ldots,t_s)\). After inverting one
nonzero polynomial \(g\), the field \(L\) is therefore finite, hence integral,
over
\[
R=\C[t_1,\ldots,t_s,g^{-1}].
\]
Since \(L\) is a field, integrality makes \(R\) a field: for \(0\ne r\in R\),
the element \(r^{-1}\in L\) is integral over \(R\), and multiplying its monic
equation by a suitable power of \(r\) shows that \(r^{-1}\in R\). If \(s>0\),
choose \(c\in\C\) such that \(t_1-c\) does not divide \(g\). Then \(t_1-c\) is
a nonunit of \(R\), a contradiction. Thus \(s=0\), so \(L\) is a finite
algebraic extension of the algebraically closed field \(\C\), and hence
\(L=\C\). It follows that every maximal ideal of a polynomial ring over
\(\C\) is the ideal of a point, which is the weak Nullstellensatz.

If a polynomial \(f\) vanishes on the zero set of an ideal \(J\), the ideal
\[
J+(1-yf)\subset\C[x_1,\ldots,x_n,y]
\]
has no common zero. The weak Nullstellensatz therefore makes it the unit
ideal. Substituting \(y=f^{-1}\) in the resulting identity shows that \(1\)
belongs to the extension of \(J\) in \(P[f^{-1}]\); clearing a power of \(f\)
gives \(f^e\in J\) for some \(e\). Apply this to each coordinate \(x_i\).
There are integers \(e_i\geq1\) such that \(x_i^{e_i}\in J\). Every monomial
of degree at least
\[
N=1+\sum_{i=1}^n(e_i-1)
\]
is divisible by some \(x_i^{e_i}\), proving \(P_+^N\subset J\).

Suppose now that \(X_M\) is nonempty of dimension \(d\). Choose linear forms
\(y_0,\ldots,y_d\) having no common point on \(X_M\). To construct them,
at each stage choose a hyperplane that contains none of the finitely many
top-dimensional irreducible components of the current intersection. Its
intersection lowers the dimension of every positive-dimensional component.
After \(d\) such choices the remaining intersection is finite, and one final
hyperplane can be chosen to avoid all of its points. Thus the affine zero set
of
\[
\operatorname{Ann}_P(M)+(y_0,\ldots,y_d)
\]
is \(\{0\}\). The homogeneous consequence just proved gives an integer \(N\)
such that, in
\[
A_M=P/\operatorname{Ann}_P(M),
\]
every homogeneous class of degree at least \(N\) is a sum of the \(y_i\)
times classes of degree one less. Downward induction shows that \(A_M\) is
generated, as a graded module over
\[
B=\C[y_0,\ldots,y_d],
\]
by its components of degrees less than \(N\). Since \(M\) is finite over
\(A_M\), it is a finite graded \(B\)-module.

For completeness, let
\[
B_s=\C[t_0,\ldots,t_{s-1}]
\]
and let \(N\) be any finite graded \(B_s\)-module. We prove by induction on
\(s\) that \(\dim_\C N_q\) is eventually polynomial of degree at most \(s-1\).
For \(s=0\), the module is a finite-dimensional graded vector space, so its
high-degree components vanish. For \(s\geq1\), put
\[
K=(0:_N t_{s-1}),\qquad C=N/t_{s-1}N.
\]
Both are finite graded modules over \(B_{s-1}\), and the exact multiplication
sequence gives
\[
\dim_\C N_q-\dim_\C N_{q-1}
 =
\dim_\C C_q-\dim_\C K_{q-1}.
\]
By induction the right side is eventually a polynomial of degree at most
\(s-2\). Every polynomial of degree at most \(s-2\) has a polynomial discrete
antiderivative of degree at most \(s-1\), as follows by expanding it in the
binomial-polynomial basis. Hence \(\dim_\C N_q\) is eventually polynomial of
degree at most \(s-1\). Taking \(s=d+1\) proves the asserted bound for \(M\).

If \(X_M\) is empty, the affine zero set of
\(\operatorname{Ann}_P(M)\) is \(\{0\}\). Thus
\[
P_+^N\subset\operatorname{Ann}_P(M)
\]
for some \(N\). If homogeneous generators of \(M\) have degrees at most
\(a\), then every element of \(M_q\) for \(q\geq a+N\) is a sum of
coefficients in \(P_+^N\) times those generators. Hence \(M_q=0\). This
completes the elementary graded argument.

Intersect the localized parameter space with the BBG-general locus and its
complex conjugate, and shrink to a nonempty conjugation-stable principal open
\(\mathcal U\). Real points are Zariski dense in the complex affine parameter
space, so \(\mathcal U\) contains a real point \(H_0\). The Monge immersion
\[
x\longmapsto\left(x,\frac12H_0(x,x)\right)
\]
has second fundamental form \(H_0\) at the origin. The BBG dimension
calculation from the first part of the proof applies to this realizable point
and gives
\[
\dim\supp(\coker\phi_{H_0})
 =
\max\{-1,r-1-t\}.
\]
Apply the elementary graded assertion to
\[
M=\coker\Phi_{H_0}.
\]
If its projective support has dimension \(d\geq0\), there are a polynomial
\(P_Q(q)\) of degree at most \(d\) and an integer \(q_1\) such that
\[
h(q)=P_Q(q)\qquad(q\geq q_1).
\]
Because the entire function \(h(q)\) is common to all fibers, this polynomial
and threshold work for every \(H\in\mathcal U\). One fixed polynomial of
degree at most \(d\) is bounded by \(A(q+1)^d\) for \(q\geq q_1\). Enlarging
\(A\) to cover the finitely many common values with \(q<q_1\) gives
\[
\dim_\C\coker\Phi_H^{(q)}
 \leq A(q+1)^d
\]
uniformly for every \(H\in\mathcal U\) and every \(q\geq0\). Summation gives
the cumulative estimate.

If the projective support is empty, the elementary assertion gives
\[
\coker\Phi_{H_0}^{(q)}=0
\]
for every sufficiently large \(q\). The common Hilbert function then gives
one threshold \(q_1\) such that
\[
\coker\Phi_H^{(q)}=0
\]
for every \(H\in\mathcal U\) and every \(q\geq q_1\). Substituting
\[
\max\{-1,n-C-2\}
\]
for the BBG support dimension gives the final claims.
\end{proof}
>>>>>>> REPLACE
<<<<<<< FIND
\begin{prop}[Codimension-two Hartogs factorization]\label{prop:hartogs}
Let \(X\) be a normal integral Noetherian scheme, let \(\mathcal F,\mathcal E\) be finite-rank locally free \(\cO_X\)-modules, and let
\[
\phi\colon\mathcal F\to\mathcal E,\qquad \mathcal I=\im\phi.
\]
Assume that \(\supp(\mathcal E/\mathcal I)\) has codimension at least two. Every morphism
\[
\psi\colon\mathcal F\to\mathcal E
\]
satisfying \(\ker\phi\subseteq\ker\psi\) factors uniquely as
\[
\psi=A\circ\phi
\]
for \(A\in\End_{\cO_X}(\mathcal E)\). Equivalently,
\[
\Hom(\mathcal E,\mathcal E)
 \longrightarrow
\Hom(\mathcal I,\mathcal E)
\]
is an isomorphism, both as a sheaf map and on global sections.

Take now
\[
X=\Proj(\Sym T),\quad
\mathcal F=K(T)^*\otimes\cO_X,\quad
\mathcal E=W^*\otimes\cO_X(2).
\]
For \(H,B\in W\otimes S^2T^*\), let \(\phi_H,\phi_B\) be the degree-zero BBG sheaf maps. If
\[
\operatorname{codim}\supp(\coker\phi_H)\geq2,
\qquad
\ker\phi_H\subseteq\ker\phi_B,
\]
then there is a unique constant \(A\in\End(W^*)\) such that
\[
\phi_B=A\phi_H,\qquad B=A^\sharp H,
\]
where
\[
A^\sharp:=\flat^{-1}A\flat\in\End(W).
\]
This applies to every BBG-general \(H\) when
\[
\dim W<\frac{n(n-1)}2,
\]
without any genericity hypothesis on \(B\).
\end{prop}

\begin{proof}
Since \(\psi\) kills \(\ker\phi\), it descends uniquely to
\[
\theta\colon\mathcal I\to\mathcal E.
\]
We prove that \(\theta\) extends uniquely across the rank-defect locus.

Choose locally a finite locally free presentation
\[
\mathcal F_1\longrightarrow\mathcal F_0\longrightarrow\mathcal I\longrightarrow0.
\]
Dualizing identifies \(\mathcal I^\vee\) with the kernel of a morphism between finite locally free sheaves. We first verify directly that such a kernel is reflexive on a normal integral Noetherian scheme.

At a point \(x\), put \(A=\cO_{X,x}\). The ring \(A\) is a normal Noetherian local domain and satisfies \(S_2\). At the stalk, write
\[
0\longrightarrow M\longrightarrow A^a\longrightarrow N\longrightarrow0,
\]
where \(M=(\mathcal I^\vee)_x\) and \(N\) is the image of the map between free modules. The module \(N\) is torsion-free because it is a submodule of a free module. If \(\dim A\geq2\), then
\[
\depth A^a=\depth A\geq2.
\]
If \(N\neq0\), any nonzero element of the maximal ideal acts injectively on \(N\), so \(\depth N\geq1\); the same inequality is automatic when \(N=0\). The depth lemma gives
\[
\depth M\geq
\min\{\depth A^a,\depth N+1\}\geq2.
\]
If \(\dim A=1\), torsion-freeness of \(M\subset A^a\) gives \(\depth M\geq1\). Thus \(M\) is torsion-free and satisfies \(S_2\).

For completeness, let \(M\) now be any finite torsion-free \(S_2\) module over a normal Noetherian domain \(A\). The evaluation map
\[
M\longrightarrow M^{**}
\]
is injective. It is an isomorphism after localization at every prime of height at most one: at height zero this is linear algebra over the fraction field, and at height one the localization is a discrete valuation ring, over which every finite torsion-free module is free. If
\[
Q=M^{**}/M
\]
were nonzero, an associated prime \(\mathfrak p\) of \(Q\) would have height at least two. Then
\[
\depth Q_{\mathfrak p}=0,\qquad
\depth M_{\mathfrak p}\geq2.
\]
The module \(M^{**}_{\mathfrak p}\) is torsion-free, so it has depth at least one. Applied to
\[
0\longrightarrow M_{\mathfrak p}
\longrightarrow M^{**}_{\mathfrak p}
\longrightarrow Q_{\mathfrak p}
\longrightarrow0,
\]
the depth lemma gives
\[
\depth Q_{\mathfrak p}
 \geq
\min\{\depth M_{\mathfrak p}-1,
      \depth M^{**}_{\mathfrak p}\}
 \geq1,
\]
a contradiction. Therefore \(M=M^{**}\). This proves that \(\mathcal I^\vee\) is reflexive; it makes no reflexivity assertion about \(\mathcal I\).

We also record the codimension-two extension argument. A finite reflexive module \(M\) over a normal domain, embedded in its generic fiber \(M_K\), satisfies
\[
M=\bigcap_{\operatorname{ht}\mathfrak p\leq1}M_{\mathfrak p}
\qquad\text{inside }M_K.
\]
Indeed, an element of \(M_K\) lies in \(M^{**}\) precisely when every element of \(M^*\) takes it into \(A\). Normality gives
\[
A=\bigcap_{\operatorname{ht}\mathfrak p=1}A_{\mathfrak p}
\]
inside its fraction field, while over each height-one discrete valuation ring the module \(M_{\mathfrak p}\) is free and equals its double dual. Hence membership in every \(M_{\mathfrak p}\) of height at most one is equivalent to membership in \(M^{**}=M\).

Let
\[
U=X\setminus\supp(\mathcal E/\mathcal I).
\]
Every point of codimension at most one belongs to \(U\), and
\[
\mathcal I|_U=\mathcal E|_U.
\]
A section of a reflexive sheaf over \(U\) is a rational section belonging to every localization over \(U\). In particular it belongs to all height-zero and height-one localizations, so the intersection formula extends it uniquely across \(X\setminus U\). Consequently,
\[
\mathcal I^\vee
 \cong
j_*(\mathcal I^\vee|_U)
 =
j_*(\mathcal E^\vee|_U)
 \cong
\mathcal E^\vee,
\]
where \(j\colon U\hookrightarrow X\). Tensoring with the locally free sheaf \(\mathcal E\) gives
\[
\Hom(\mathcal E,\mathcal E)
 =
\mathcal E^\vee\otimes\mathcal E
 \cong
\mathcal I^\vee\otimes\mathcal E
 =
\Hom(\mathcal I,\mathcal E).
\]
Thus \(\theta\) extends uniquely to \(A\), proving the general assertion.

For the BBG specialization, use the musical isomorphism \(\flat\) defined above. If \(A\in\End(W^*)\), define
\[
A^\sharp=\flat^{-1}A\flat.
\]
The component formula for the polarized Gauss map gives
\[
\phi_{A^\sharp H}=A\phi_H.
\]
The general assertion therefore gives a global endomorphism of
\[
W^*\otimes\cO_X(2).
\]
Since
\[
H^0(X,\cO_X)=\C,
\]
this endomorphism is a constant element of \(\End(W^*)\).

The assignment \(H\mapsto\phi_H\) is injective for \(n\geq2\). For a nonzero scalar quadratic form \(h\), choose independent \(x,y\in T\) such that \(h(x,x)\neq0\), and choose \(b\in S^2T^*\) with
\[
b(y,y)=1,\qquad b(x,x)=b(x,y)=0.
\]
Then
\[
\Gamma_h(b)(x,y,x,y)=h(x,x)\neq0.
\]
Applying this argument to every \(W\)-component gives injectivity. Hence
\[
\phi_B=A\phi_H=\phi_{A^\sharp H}
\]
implies \(B=A^\sharp H\).

For BBG-general \(H\), Theorem~\ref{thm:bbg-growth} gives characteristic dimension at most \(n-3\) when
\[
r<\frac{n(n-1)}2.
\]
Since \(\dim X=n-1\), the cokernel support has codimension at least two.
\end{proof}
=======
\begin{prop}[Codimension-two BBG factorization]\label{prop:hartogs}
Let
\[
X=\Proj(\Sym T)=\PP(T^*),
\]
and, for \(H,B\in W\otimes S^2T^*\), let
\[
\phi_H,\phi_B\colon
K(T)^*\otimes\cO_X\longrightarrow W^*\otimes\cO_X(2)
\]
be the degree-zero BBG sheaf maps. Assume that
\[
\operatorname{codim}\supp(\coker\phi_H)\geq2,
\qquad
\ker\phi_H\subseteq\ker\phi_B.
\]
Then there is a unique constant \(A\in\End(W^*)\) such that
\[
\phi_B=A\phi_H,\qquad B=A^\sharp H,
\]
where
\[
A^\sharp:=\flat^{-1}A\flat\in\End(W).
\]
This applies to every BBG-general \(H\) when
\[
\dim W<\frac{n(n-1)}2,
\]
without any genericity hypothesis on \(B\).
\end{prop}

\begin{proof}
At the generic point \(\eta\) of \(X\), the map \(\phi_{H,\eta}\) is
surjective. The kernel inclusion therefore gives a unique rational
endomorphism
\[
A_\eta\in\End(W^*)\otimes_\C\C(X)
\]
such that
\[
\phi_{B,\eta}=A_\eta\phi_{H,\eta}.
\]

Let \(x\in X\) have codimension one. The support of \(\coker\phi_H\) has
codimension at least two, so the stalk map \(\phi_{H,x}\) is surjective.
Because its target is free over the local ring \(\cO_{X,x}\), choose a right
inverse
\[
s_x\colon W^*\otimes\cO_{X,x}(2)
 \longrightarrow K(T)^*\otimes\cO_{X,x}.
\]
Set
\[
A_x=\phi_{B,x}s_x.
\]
For every local section \(u\) of the source,
\[
u-s_x\phi_{H,x}(u)\in\ker\phi_{H,x}\subseteq\ker\phi_{B,x}.
\]
Consequently,
\[
\phi_{B,x}(u)=A_x\phi_{H,x}(u).
\]
After passing to the generic point, uniqueness of the factorization through
the surjective map \(\phi_{H,\eta}\) identifies \(A_x\) with \(A_\eta\).
Thus every matrix entry of \(A_\eta\) is regular at every codimension-one
point of \(X\).

Write one such entry as
\[
a=\frac pq
\]
with coprime homogeneous polynomials \(p,q\in\Sym T\) of the same degree.
If \(q\) were nonconstant, an irreducible homogeneous factor of \(q\) would
define a projective codimension-one divisor. Coprimality would make \(a\)
have a pole at its generic point, contrary to the preceding paragraph.
Therefore \(q\) is constant. Equality of the degrees then makes \(p\)
constant as well. Hence \(A_\eta\) is a constant element
\[
A\in\End(W^*).
\]
The identity
\[
\phi_B=A\phi_H
\]
holds at the generic point and therefore everywhere on the integral scheme
\(X\).

Use the musical isomorphism \(\flat\) defined above and put
\[
A^\sharp=\flat^{-1}A\flat.
\]
The component formula for the polarized Gauss map gives
\[
\phi_{A^\sharp H}=A\phi_H.
\]
The assignment \(H\mapsto\phi_H\) is injective for \(n\geq2\). Indeed, for a
nonzero scalar quadratic form \(h\), choose independent \(x,y\in T\) with
\(h(x,x)\neq0\), and choose \(b\in S^2T^*\) such that
\[
b(y,y)=1,\qquad b(x,x)=b(x,y)=0.
\]
Then
\[
\Gamma_h(b)(x,y,x,y)=h(x,x)\neq0.
\]
Applying this argument to every \(W\)-component proves injectivity. Hence
\[
\phi_B=A\phi_H=\phi_{A^\sharp H}
\]
implies
\[
B=A^\sharp H.
\]
Uniqueness of \(A\) follows from the generic surjectivity of \(\phi_H\).

For BBG-general \(H\), Theorem~\ref{thm:bbg-growth} gives characteristic
dimension at most \(n-3\) when
\[
r<\frac{n(n-1)}2.
\]
Since \(\dim X=n-1\), the cokernel support has codimension at least two.
\end{proof}
>>>>>>> REPLACE
<<<<<<< FIND
\noindent\textbf{Step 3. Projective incidence has smaller dimension.}
Use
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right)
\]
to parametrize \(H\) and the lower base jets. The homogeneous triangular equations through order \(q-1\) are a matrix of linear equations in the lower-history variables, with entries regular on \(\mathcal B\). Stratify \(\mathcal B\) by the ranks of this matrix and refine the finitely many rank strata by affine constant-minor charts. On each irreducible component \(B\) of such a chart, the kernels form an algebraic vector bundle
\[
\mathscr Z\longrightarrow B,
\qquad
\mathscr Z_{\boldsymbol b}=Z_{q-1}(\boldsymbol b).
\]

Because \(H\) is surjective on \(\mathcal U\), the map
\[
\End(W)\longrightarrow W\otimes S^2T^*,
\qquad A\longmapsto A^\sharp H,
\]
is injective and has constant rank. Its images therefore form an algebraic subbundle \(\mathscr S\). The projection of a history to \(D_0\), followed by the quotient modulo \(\mathscr S\), is a bundle morphism. Refine the rank stratification once more so that
\[
\mathscr Z_{\mathrm{ss}}
 =
\ker\!\left(
\mathscr Z\longrightarrow
(W\otimes S^2T^*)/\mathscr S
\right)
\]
is a subbundle. The transverse projective history family is
\[
\mathscr T
 =
\PP(\mathscr Z)\setminus\PP(\mathscr Z_{\mathrm{ss}}).
\]
Equivalently, it is the locus on which the induced point in the projectivized transverse quotient is defined. It retains the full projective history, including the affine offset in \eqref{eq:pivotA-kernel}, and is a finite-type quasi-projective family over \(B\).

Put
\[
h=
\sup_{\boldsymbol b\in\mathcal B}
\dim Z_{q-1}(\boldsymbol b)-1.
\]
Every fiber of \(\mathscr T\to B\) has dimension at most \(h\). Let
\[
G_q=W\otimes S^{q+2}T^*,
\qquad
\mathscr V=B\times G_q,
\qquad
m=\dim G_q.
\]
After refining by finitely many constant-rank charts for \(P_H^{(q)}\), equation \eqref{eq:pivotA-kernel} is the vanishing of a morphism
\[
a\colon\mathscr T\times_B\mathscr V\longrightarrow\mathscr E
\]
to a vector bundle \(\mathscr E\) over \(\mathscr T\). It is affine-linear in the fresh coefficient \(J_q\). Scaling a lower history scales both terms in \eqref{eq:pivotA-kernel}, so the zero condition is well defined on \(\mathscr T\).

At a point of \(\mathscr T\), the coefficient \(D_0\) is transverse to \(S_H\). The multiplication argument in Step \(1\) therefore shows that the linear part of \(a\) in \(J_q\) has rank at least
\[
c_q=\binom{n+q-e-1}{n-1}.
\]
For a fixed projective history, the solution set in the \(m\)-dimensional fiber \(G_q\) is consequently empty or an affine space of dimension at most \(m-c_q\). If
\[
\mathscr I
 =
\{(t,J_q)\in\mathscr T\times_B\mathscr V:a(t,J_q)=0\},
\]
then the two fiber-dimension estimates give
\[
\dim\mathscr I
 \leq
\dim B+h+m-c_q.
\]
The choice of \(q\) gives \(c_q>h\), and hence
\[
\dim\mathscr I
 <
\dim B+m
 =
\dim\mathscr V.
\]

It remains to justify that the projection cannot acquire a dense closure. Let \(Z\) be an irreducible component of \(\mathscr I\), and let \(Y\) be the Zariski closure of its image in \(\mathscr V\). The induced map \(Z\to Y\) is dominant, so it gives an inclusion of function fields
\[
k(Y)\hookrightarrow k(Z).
\]
Therefore
\[
\dim Y=\operatorname{trdeg}_\C k(Y)
 \leq
\operatorname{trdeg}_\C k(Z)=\dim Z
 <
\dim\mathscr V.
\]
There are only finitely many irreducible components and finitely many constant-rank charts. Their image closures therefore form a proper closed subset of the full lower-background and fresh-coefficient space. Closing a component along the omitted projective boundary does not alter its dimension, so boundary limits cannot make this union dense. This argument bounds the closure of the actual image and does not require the projection itself to be closed.
=======
\noindent\textbf{Step 3. Projective incidence has smaller dimension.}
Use
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right)
\]
to parametrize \(H\) and the lower base jets. Fix bases in the finite
lower-history space and write all homogeneous triangular equations through
order \(q-1\) as
\[
M(\boldsymbol b)z=0.
\]
The entries of \(M(\boldsymbol b)\) are regular functions of
\(\boldsymbol b\in\mathcal B\).

Cover \(\mathcal B\) by finitely many locally closed minor charts as follows.
On a chart of rank \(\rho\), choose row and column sets \(R,P\) such that
\[
\det M_{R,P}(\boldsymbol b)\neq0
\]
and impose the vanishing of all \((\rho+1)\)-minors. Split the history
coordinates as \(z=(z_P,z_F)\). The selected row equations give
\[
z_P=-M_{R,P}(\boldsymbol b)^{-1}
      M_{R,F}(\boldsymbol b)z_F.
\]
Because the full matrix has rank \(\rho\), these formulas describe its entire
kernel. If
\[
d=\dim Z_{q-1}(\boldsymbol b)
\]
on this chart, then \(z_F\) has \(d\) coordinates. In each projective chart
choose one nonzero free coordinate and normalize it to \(1\). The remaining
projective history is described by \(d-1\) parameters \(u\), and
\[
d-1\leq
\sup_{\boldsymbol b\in\mathcal B}
\dim Z_{q-1}(\boldsymbol b)-1
=:h.
\]

Transversality can also be expressed by explicit minors. Regard the
surjective map \(H\colon S^2T\to W\) as a matrix and choose \(r\) columns
\(I\) such that
\[
\det H_I\neq0.
\]
For a history coefficient \(D_0\), one has
\[
D_0\in\End(W)\circ H
\]
if and only if
\[
D_{0,I^c}-D_{0,I}H_I^{-1}H_{I^c}=0.                  \label{eq:transverse-residual}
\]
Indeed, if \(D_0=AH\), then \(A=D_{0,I}H_I^{-1}\), which gives the displayed
identity; conversely, that identity reconstructs \(D_0=AH\). The transverse
locus is therefore covered by the finitely many charts obtained by requiring
one scalar entry of the residual in \eqref{eq:transverse-residual} to be
nonzero.

Next write \(\Phi_H^{(q)}\) as a matrix in fixed bases. Cover its possible
ranks by the same finite nonzero-minor construction. On each such chart, the
kernel coordinates are obtained by solving the pivot coordinates in terms
of explicitly chosen free coordinates. Substituting the resulting kernel
basis and the solved projective history \(z=z(\boldsymbol b,u)\) into
\eqref{eq:pivotA-kernel} gives a finite affine-linear system
\[
R(\boldsymbol b,u)J_q+\ell(\boldsymbol b,u)=0.         \label{eq:explicit-incidence}
\]
Let
\[
G_q=W\otimes S^{q+2}T^*,\qquad m=\dim G_q.
\]
Since the selected projective history is transverse, Step \(1\) gives
\[
\rank R(\boldsymbol b,u)\geq
c_q:=\binom{n+q-e-1}{n-1}.
\]
Cover this locus by charts on which a chosen \(c_q\times c_q\) minor
\(R_{R,P}\) is nonzero. Splitting \(J_q=(J_P,J_F)\), the corresponding
\(c_q\) equations in \eqref{eq:explicit-incidence} give
\[
J_P
 =
-R_{R,P}^{-1}
 \bigl(R_{R,F}J_F+\ell_R\bigr).
\]
Thus \(J_F\) supplies at most \(m-c_q\) free parameters. The remaining
equations only cut out a locally closed subset and cannot increase this
count. Every incidence chart consequently has dimension at most
\[
\dim(\text{base chart})+(d-1)+(m-c_q)
 \leq
\dim(\text{base chart})+h+m-c_q.
\]
The choice \(c_q>h\) makes this strictly smaller than
\[
\dim(\text{base chart})+m.
\]

Let \(Z\) be an irreducible component of one of these finitely many incidence
charts, and let \(Y\) be the Zariski closure of its image in
\(\mathcal B\times G_q\). The induced map \(Z\to Y\) is dominant, so it gives
an inclusion
\[
k(Y)\hookrightarrow k(Z).
\]
Therefore
\[
\dim Y=\operatorname{trdeg}_\C k(Y)
 \leq
\operatorname{trdeg}_\C k(Z)=\dim Z
 <
\dim(\mathcal B\times G_q).
\]
There are only finitely many choices of history minors, projective
coordinates, transverse residual entries, kernel minors, and fresh-equation
minors. Their image closures therefore form a proper closed subset of the
full lower-background and fresh-coefficient space.
>>>>>>> REPLACE
<<<<<<< FIND
It remains to prove the simultaneous spanning condition generically. For a surjective \(h\), define
\[
H_h
 =
\left\{
q_w\in S^2V^*:
q_w(X,Y)=b(h(X,Y),w),\ w\in W
\right\}.
\]
This is an \(r\)-plane. For fixed \(\xi\neq0\), the span \(h(\ker\xi,V)\) is proper precisely when
\[
\xi^2\in H_h.
\]
Indeed, a nonzero vector in the \(b\)-annihilator gives a symmetric form vanishing on \(\ker\xi\times V\). Such a form has kernel containing \(\ker\xi\), and symmetry makes its image lie in the line spanned by \(\xi\); it is therefore a nonzero multiple of \(\xi^2\). The converse follows by pairing.

Let
\[
X_2=\{[\xi^2]:[\xi]\in\PP(V^*)\}
 \subset\PP(S^2V^*)
\]
be the quadratic Veronese variety. It has dimension \(n-1\). In
\(\Gr(r,S^2V^*)\), the incidence of \(r\)-planes meeting \(X_2\) is closed. Over a fixed line \([\xi^2]\), its fiber is
\[
\Gr(r-1,S^2V^*/\langle\xi^2\rangle)
\]
and has dimension
\[
(r-1)(p-r).
\]
Thus the incidence dimension is
\[
(n-1)+(r-1)(p-r),
\]
while
\[
\dim\Gr(r,p)=r(p-r).
\]
Its image has codimension at least
\[
p-r-n+1=C+1>0.
\]
Projectivity makes the image closed. Its complement is Zariski-open dense, and the map \(h\mapsto H_h\) is dominant. This gives the required generic set of \(h\).
=======
It remains to prove the simultaneous spanning condition generically. For a
surjective \(h\), define
\[
H_h
 =
\left\{
q_w\in S^2V^*:
q_w(X,Y)=b(h(X,Y),w),\ w\in W
\right\}.
\]
This is an \(r\)-plane. For fixed \(\xi\neq0\), the span
\(h(\ker\xi,V)\) is proper precisely when
\[
\xi^2\in H_h.
\]
Indeed, a nonzero vector in the \(b\)-annihilator gives a symmetric form
vanishing on \(\ker\xi\times V\). Such a form has kernel containing
\(\ker\xi\), and symmetry makes its image lie in the line spanned by
\(\xi\); it is therefore a nonzero multiple of \(\xi^2\). The converse
follows by pairing.

Put
\[
E=S^2V^*,\qquad
X_2=\{[\xi^2]:[\xi]\in\PP(V^*)\}\subset\PP(E),
\]
and consider the incidence of pairs
\[
([\xi],L)\in\PP(V^*)\times\Gr(r,E)
\quad\text{such that}\quad
\langle\xi^2\rangle\subset L.
\]
Use standard affine charts on \(\PP(V^*)\) and row-reduced affine
Grassmannian charts. After \([\xi]\) is fixed, the quotient
\[
L/\langle\xi^2\rangle
\]
is an \((r-1)\)-plane in \(E/\langle\xi^2\rangle\). In row-reduced
coordinates it has
\[
(r-1)(p-r)
\]
free parameters. Together with the \(n-1\) parameters for \([\xi]\), every
incidence chart has dimension
\[
(n-1)+(r-1)(p-r).
\]

For each irreducible component \(Z\) of these finitely many charts, let \(Y\)
be the Zariski closure of its image in \(\Gr(r,E)\). The map \(Z\to Y\) is
dominant by definition of \(Y\), so
\[
\C(Y)\hookrightarrow\C(Z)
\]
and therefore
\[
\dim Y\leq\dim Z\leq(n-1)+(r-1)(p-r).
\]
Since
\[
\dim\Gr(r,E)=r(p-r),
\]
the union of these image closures has codimension at least
\[
r(p-r)-\bigl((n-1)+(r-1)(p-r)\bigr)
 =
p-r-n+1
 =
C+1>0.
\]
Its complement is consequently a nonempty Zariski-open subset of
\(\Gr(r,E)\).

The form \(b\) identifies \(W\) with \(W^*\). Conversely, for every
\(r\)-plane \(L\subset E\), choose an isomorphism \(W^*\to L\). Its dual is
a surjective map
\[
h\colon S^2V\to W
\]
with \(H_h=L\). Thus \(h\mapsto H_h\) is surjective onto the Grassmannian.
The inverse image of the good open set is therefore nonempty, Zariski open,
and dense among surjective \(h\). This gives the required generic set.
>>>>>>> REPLACE
<<<<<<< FIND
It follows by Nakayama's lemma that the sheafification of \(Z_h\) has zero stalk at every point of \(\Proj(P)\), so its projective support is empty. The module \(Z_h\) is finitely generated. Empty projective support means that every homogeneous prime containing \(\operatorname{Ann}(Z_h)\) contains the irrelevant ideal
\[
P_+=\bigoplus_{j>0}P_j.
\]
Thus \(P_+^k\subset\operatorname{Ann}(Z_h)\) for some \(k\). If homogeneous generators of \(Z_h\) have degrees at most \(d\), then
\[
(Z_h)_q=0\qquad(q\geq d+k).
\]
Using \((Z_h)_q\cong(\ker\tau_q)^*\), we conclude that
\[
\ker\tau_q=0
\]
for every sufficiently large \(q\). Increase the resulting threshold to an integer \(q_0\geq2\). Then the complete combined \((M),(C),(R)\) top map on
\[
(S_q,\mathsf C_{q-1})
\]
is injective for every \(q\geq q_0\).
=======
Choose homogeneous bases and let \(D(x)\) be the matrix of \(\delta_h\).
Its target is the free graded module
\[
\mathsf G
 =
(P\otimes\mathsf B^*)
 \oplus
(P(-1)\otimes\mathsf E^*),
\qquad
m=\rank_P\mathsf G.
\]
Let \(\Delta_J\) range over the homogeneous maximal minors obtained by
choosing \(m\) source columns of \(D(x)\), and let
\[
I_D=(\Delta_J)\subset P.
\]
The fiber calculation above shows that \(\delta_h([\xi])\) is surjective for
every \(0\ne\xi\in V^*\). Hence the minors \(\Delta_J\) have no common
nonzero zero. The homogeneous Nullstellensatz consequence proved in
Theorem~\ref{thm:bbg-growth} gives an integer \(N\) such that
\[
P_+^N\subset I_D.
\]

For a selected square submatrix \(D_J\), the adjugate identity gives
\[
D_J\operatorname{adj}(D_J)=\Delta_J I_m.
\]
After reinserting the selected columns into the full source module, this
identity shows that
\[
\Delta_J\mathsf G\subseteq\im\delta_h.
\]
Summing over \(J\) yields
\[
I_D\mathsf G\subseteq\im\delta_h,
\qquad
P_+^N\mathsf G\subseteq\im\delta_h.
\]
Since
\[
\mathsf G_q
 =
P_q\otimes\mathsf B^*
 \oplus
P_{q-1}\otimes\mathsf E^*,
\]
one has
\[
\mathsf G_q=(P_+^N\mathsf G)_q
\qquad(q\geq N+1).
\]
Therefore \((\delta_h)_q=\tau_q^*\) is surjective, and finite-dimensional
duality gives
\[
\ker\tau_q=0
\qquad(q\geq N+1).
\]
Set
\[
q_0=\max\{2,N+1\}.
\]
Then the complete combined \((M),(C),(R)\) top map on
\[
(S_q,\mathsf C_{q-1})
\]
is injective for every \(q\geq q_0\).
>>>>>>> REPLACE
%%%REVISION_SUMMARY%%%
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
tokens used
81,997


## RESULT
- status: ok
- returncode: 0

## TOOL DECISIONS
- mode/trigger: gap-fill (trigger: notes)
- split: patch: 5 edit(s) applied
- leak_findings: []
- compile: ok
- compile_attempts: 1
- compile_outcomes: ['ok']

## RETURNED ENVELOPE

```json
{
  "tex_path": "/workspace/danus/runtime/projects/gromov_generic_local_rigidity/paper/main.tex",
  "revision_log_path": "/workspace/danus/runtime/projects/gromov_generic_local_rigidity/paper/REVISION_LOG.md",
  "status": "ok",
  "returncode": 0,
  "leak_findings": [],
  "compile": "ok",
  "compile_attempts": 1,
  "stderr_tail": "step in Theorem~`\\ref{thm:same-span-elimination}` with maximal minors, the homogeneous Nullstellensatz consequence, adjugate identities, and direct high-degree surjectivity of the graded presentation.\n- No other theorem statements, proof steps, labels, notation, citations, bibliography entries, preamble material, disclosure text, or author placeholders were changed.\n\nCitation fixes:\n- None requested or applied.\n- All existing citation keys and bibliography entries were preserved.\n- No citation blocker was introduced.\n\nAuthor block:\n- The neutral author, affiliation, and email placeholders were preserved exactly as directed. Operator-supplied authorship remains outstanding.\n\nSelf-check:\n1. PASS — not applicable in gap-fill mode; no global style audit was performed.\n2. PASS — introduction structure was untouched.\n3. PASS — introduction theorem statements and symbol definitions were untouched.\n4. PASS — each of the five reported graduate-level black boxes was replaced by explicit formulas and derivations; confirmed citations elsewhere were preserved.\n5. PASS — theorem titles outside the requested Hartogs retitling and all restatement relationships were preserved.\n6. PASS — the abstract was untouched.\n7. PASS — the preamble and house-style notation were preserved; no banned cross-reference form, em-dash, or `\\varepsilon` was introduced.\n8. PASS — there were no manuscript annotations to route or pair.\n9. PASS — the five additions faithfully render the supplied verified arguments; every formal result and proof outside those localized repairs remains unchanged.\n10. PASS — the patch contains balanced LaTeX environments and preserved cross-reference labels. No compile result is claimed; the external compile gate must verify the applied file.\n\nOpen blockers:\n- The neutral author placeholders still require operator-supplied information.\n- Compilation and the renewed whole-paper mathematical verification remain external gate actions; neither is claimed here.\ntokens used\n81,997\n",
  "gap_fill_facts": [
    "5b1bdde823aef6ad",
    "978faa72037df509",
    "46dafb510242359c",
    "490d61d9329ff7c7",
    "ed5631bed4ae435c",
    "41b7336e80a21b52",
    "a4288ce6dcd9e603",
    "45ea3b0d271f8fd2"
  ]
}
```
