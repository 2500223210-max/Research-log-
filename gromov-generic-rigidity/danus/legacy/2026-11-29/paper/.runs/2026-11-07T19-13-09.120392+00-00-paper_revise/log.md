## Header
- utc: 2026-11-07T19:13:09.123930+00:00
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
The generic condition is determined by a finite jet at the marked point and is open and dense in the compact-domain \(C^\infty\) topology. Its proof combines a transverse-history incidence argument with a finite-type elimination of same-span Gauss--Codazzi--Ricci variations, followed by an exact midpoint polarization and Cayley-transform argument. The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system.
\end{abstract}

\maketitle

\note{[author/blocker] no author supplied}

\section{Introduction}\label{sec:introduction}

The local rigidity problem asks when the metric induced by a Euclidean immersion determines that immersion, near a marked map and a marked source point, up to one ambient Euclidean motion. Gromov formulated a stronger global question concerning injectivity of the metric-inducing map on an open dense subset of the quotient immersion space \cite{Gro85}. Formal characteristic calculations for the Gauss equations and the tensorial description of infinitesimal bendings provide two distinct inputs to the local problem \cite{BBG83,DJ20}. The result below concerns pointed germs and a neighborhood in a smooth mapping space. It does not settle the global quotient-space question.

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
For every smooth \(n\)-manifold \(M\), there are an integer \(K\geq2\) and a subset
\[
\mathcal O_{n,N}(M)\subset J^K_{\mathrm{imm}}(M,\R^N)
\]
which are natural under source-coordinate changes and ambient Euclidean motions and have the following properties.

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

These conclusions concern pointed-germ and function-space local rigidity. They do not assert that the metric-inducing map modulo Euclidean motions is injective on one open dense subset of the entire quotient immersion space.
\end{thm}

For a fixed compact coordinate domain, Theorem~\ref{thm:main} gives a direct geometric consequence: an open dense collection of immersions, selected by the finite jet at one prescribed point, has a neighborhood on a smaller fixed domain in which the induced metric determines the immersion up to one Euclidean motion. The motion is constant over that domain, rather than chosen pointwise.

The proof has two finite-jet pivots. The first considers the complete projectivized history of a compatible linearized Gauss system. Its triangular affine fibers are too small to absorb the independent fresh prolonged second fundamental form in a direction transverse to the normal endomorphism orbit. The second studies the remaining same-span branch. A weighted finite-type symbol determines the highest state variables from the lower history, while the next differentiated Gauss equation contains an independent fresh coefficient. Stabilization of the finite-dimensional state then forces its base value to vanish. Sections~\ref{sec:infinitesimal}--\ref{sec:same-span} develop these mechanisms, Section~\ref{sec:exact} supplies the exact smooth bridge, and Section~\ref{sec:assembly} assembles the raw invariant locus.

\begin{rem}\label{rem:disclosure}
The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system. \note{[ack/blocker] No independent verification statement was supplied.} Because automated systems have limitations, it is possible that we have missed related references in the literature, and we welcome comments from experts.
\end{rem}

\subsection*{Acknowledgements}

The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system.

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
Call \(E\colon TV\times N_fV\to N_fV\) normal-skew if
\[
\langle E(X,\eta),\xi\rangle+\langle E(X,\xi),\eta\rangle=0.
\]
Every infinitesimal bending has an associated pair \((\beta,E)\) satisfying
\begin{align}
A_{\beta(Y,Z)}X+B_{h(Y,Z)}X
 &=
A_{\beta(X,Z)}Y+B_{h(X,Z)}Y,                                      \label{eq:dj-gauss}\\
(D_X\beta)(Y,Z)-(D_Y\beta)(X,Z)
 &=
E(Y,h(X,Z))-E(X,h(Y,Z)),                                          \label{eq:dj-codazzi}\\
(D_XE)(Y,\eta)-(D_YE)(X,\eta)
 &=
\beta(X,A_\eta Y)-\beta(A_\eta X,Y) \notag\\
&\quad
+h(X,B_\eta Y)-h(B_\eta X,Y).                                    \label{eq:dj-ricci}
\end{align}
Conversely, every nonzero symmetric \(\beta\) and normal-skew \(E\) satisfying
\eqref{eq:dj-gauss}--\eqref{eq:dj-ricci} is the associated pair of an infinitesimal bending. These equations do not themselves give an ambient-dimensional generic vanishing criterion.
\end{thm}

\begin{proof}
Equation~\eqref{eq:dj-gauss}, equation~\eqref{eq:dj-codazzi}, and equation~\eqref{eq:dj-ricci} are respectively equations (9), (10), and (11) of \cite[Proposition~2]{DJ20}; normal skewness is equation (5) there. The converse is \cite[Theorem~6]{DJ20}. The cited results impose no numerical relation between \(m\) and \(n\), so generic vanishing requires an additional argument.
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
and let \(b\in\Omega^1(M,\so(E))\) be a metric-connection variation. Put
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

\item Let \(f\colon(M,g)\to\R^N\) be an isometric immersion of a simply connected manifold. Assume that its second fundamental form is fiberwise surjective. Let \(v\) be an infinitesimal bending whose associated tensor satisfies
\[
\beta=a\circ h,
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

For the second assertion, suppose first that \(s=0\). Equation~\eqref{eq:ss-M} makes each \(c_X\) skew-adjoint. Equation~\eqref{eq:ss-C} and the first assertion, applied fiberwise, give \(c=0\). It follows that \(a^*=-a\) and
\[
b=-Da.
\]
The characterization of trivial bendings in \cite[Proposition~5]{DJ20} now applies: an infinitesimal bending is ambient-Killing precisely when its associated pair is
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

Let \(T\) be a complex vector space of dimension \(n\), let \(W\) have dimension \(r\), and let \(K(T)\) denote the space of algebraic curvature tensors on \(T\). For
\[
H\in W\otimes S^2T^*
\]
the prolonged polarized-Gauss construction has dual maps
\[
\Phi_H^{(q)}
 \colon
K(T)^*\otimes\Sym^qT
\longrightarrow
W^*\otimes\Sym^{q+2}T.
\]
A fixed nondegenerate symmetric form identifies \(W\) and \(W^*\) when convenient.

\begin{thm}[Generic BBG characteristic and Hilbert growth]\label{thm:bbg-growth}
Let \(f\colon(M,g)\to\R^{n+r}\) be a local isometric embedding, let \(x\in M\), and let
\[
H\colon S^2T_xM\to N_xM
\]
be its second fundamental form. Put
\[
t=\frac{(n-1)(n-2)}2,\qquad r\leq\frac{n(n-1)}2.
\]
After complexification, define
\[
\Xi_{H,\C}
 =
 \left\{
 [\xi]\in\PP(T_\C^*):
 H_\C|_{S^2(\ker\xi)}
 \text{ is not surjective}
 \right\}.
\]
There is a proper complex algebraic subset \(\Sigma_\C\) such that, outside it,
\[
\dim_\C\Xi_{H,\C}
 =
\max\{-1,r-1-t\},
\]
where dimension \(-1\) means that the variety is empty. Thus \(\Xi_{H,\C}\) is empty for \(r\leq t\), while for \(r=t+s\), \(1\leq s\leq n-1\), it has dimension \(s-1\). For the isometric-embedding exterior differential system, these statements give finite type when \(r\leq t\), and formal functional dimension at most \(s\) when \(r=t+s\). They are formal upper bounds and do not assert exact uniqueness of smooth germs.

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
for all \(H\in\mathcal U\) and \(q\geq0\), and
\[
\sum_{j=0}^{Q}\dim_\C\coker\Phi_H^{(j)}
 =
O((Q+1)^{d+1})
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
The characteristic identification, the exceptional subset, and the dimension formula are \cite[Theorem~A, Corollary~(3.13), and equation~(3.24)]{BBG83}. For fixed \([\xi]\), the rank-deficient locus for
\[
S^2(\ker\xi)\longrightarrow W_\C
\]
has codimension
\[
\frac{n(n-1)}2-r+1.
\]
Varying \([\xi]\) in \(\PP(T_\C^*)\), of dimension \(n-1\), gives expected fiber dimension
\[
(n-1)-\left(\frac{n(n-1)}2-r+1\right)
 =
r-1-\frac{(n-1)(n-2)}2.
\]
The formal consequences are precisely the finite-type and functional-dimension conclusions in \cite[Main Theorem~(i)--(ii)]{BBG83}. The argument there is symbolic and does not give exact congruence.

For the uniform Hilbert assertion, set
\[
S_0=W\otimes S^2T^*,\qquad A_0=\C[S_0],\qquad
R=A_0\otimes\Sym(T).
\]
The universal quadratic form defines a homogeneous \(R\)-linear map
\[
F\colon K(T)^*\otimes R\longrightarrow W^*\otimes R(2).
\]
Let \(Q=\coker F\). Generic freeness \cite[Generic Freeness Lemma]{CS24} supplies a nonzero localization of \(A_0\) over which \(Q\) is flat. Sheafifying on
\[
\PP(T^*)\times\Spec(A_0)
\]
and intersecting with the BBG-general locus gives a connected nonempty open set \(\mathcal U\) on which the coherent family is flat. Flatness over the projective parameter space makes the Hilbert polynomial locally constant, hence constant on \(\mathcal U\). Relative Serre vanishing and cohomology and base change give a uniform \(q_1\) after which the degree-\(q\) cokernel dimension equals this polynomial.

If its support has dimension \(d\), the Hilbert polynomial has degree \(d\). Enlarging its coefficient bound and then enlarging once more for the finitely many degrees below \(q_1\) gives
\[
\dim\coker\Phi_H^{(q)}\leq A(q+1)^d.
\]
Summation gives the cumulative estimate. Empty projective support gives the zero Hilbert polynomial, hence uniform high-degree vanishing. Substituting the BBG dimension
\[
\max\{-1,n-C-2\}
\]
gives the final claims.
\end{proof}

\begin{prop}[Triangular prolonged Gauss equations]\label{prop:triangular-gauss}
Let \(f\colon M^n\to\R^{n+r}\) be a smooth immersion and \(x\in M\). Put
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
with \(J_0=H\). For \(W\)-valued symmetric two-tensors \(P,Q\), set
\begin{align*}
\gamma(P,Q)(X,Y,Z,U)
=\frac12\big(&
\langle P(X,Z),Q(Y,U)\rangle
+\langle Q(X,Z),P(Y,U)\rangle\\
&-\langle P(X,U),Q(Y,Z)\rangle
-\langle Q(X,U),P(Y,Z)\rangle
\big).
\end{align*}
Let \(\gamma_H^{(j)}\) be the symmetrized order-\(j\) prolongation of \(\gamma(H,\cdot)\). For every \(j\geq1\), there is a universal natural polynomial \(\Psi_j\) such that
\[
K_j:=\Sym(\nabla^jR)_x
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
there are universal polynomials \(\Theta_j\) satisfying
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
Let \(A_j=(D,\nabla)^jh|_x\) before symmetrization. Adjacent transpositions of its derivative and tensor slots reduce to three operations. Symmetry exchanges the two \(h\)-slots. A differentiated Codazzi identity exchanges a derivative slot with an \(h\)-slot. Exchanging two derivative slots gives a curvature commutator. The Ricci commutation formula expresses each commutator through \(R^D\), \(R\), and a derivative of \(h\) of lower order.

Both curvatures are lower extrinsic data. The Gauss equation is
\[
R=\gamma(h,h),
\]
while the Ricci equation expresses \(R^D\) quadratically through the shape operators of \(h\). Their derivatives are universal contractions of lower derivatives of \(h\). Induction therefore gives
\[
A_j=J_j+\text{a universal polynomial in }H,J_1,\ldots,J_{j-1}
\]
after any permutation of the slots. No commutator term contains the fresh symmetric jet \(J_j\).

Differentiate \(R=\gamma(h,h)\) \(j\) times and symmetrize. The two Leibniz summands placing all derivatives on one factor agree and give
\[
2\gamma_H^{(j)}(J_j).
\]
Every split derivative and every commutator uses only lower jets. Their sum is \(\Psi_j\). At \(j=1\), Codazzi makes the first derivative fully symmetric and there is no split term, so \(\Psi_1=0\).

For \(f_t=f+tv\), the infinitesimal-bending equation gives \(\dot g=0\). The variation formula
\[
2g(\dot\nabla_XY,Z)
 =
(\nabla_X\dot g)(Y,Z)
+
(\nabla_Y\dot g)(X,Z)
-
(\nabla_Z\dot g)(X,Y)
\]
gives \(\dot\nabla=0\), and hence
\[
\dot R=0,\qquad
\frac{d}{dt}\bigg|_0\nabla^jR=0.
\]
Differentiating the triangular identity yields the displayed linearized equations. Their dependence on \(D_j\) is only through
\[
2\gamma_H^{(j)}(D_j),
\]
so each nonempty fiber is an affine translate of the kernel.

The construction of \(J_j(t)\) uses the normal connection before transport. Its variation and all projection terms are therefore included in \(D_j\). Replacing \(\iota_t\) by \(Q_t\iota_t\) gives
\[
D_j'=D_j+AJ_j
\]
by the product rule. Orthogonal equivariance preserves the equations.

For a Monge immersion, the tangent and normal spaces at the origin are the coordinate factors and
\[
h_0=D^2F(0).
\]
In the \(j\)-th covariant derivative of \(h\), the only term containing a derivative of \(F\) of order \(j+2\) is \(D^{j+2}F(0)\), with identity coefficient. Derivatives of projections and induced connections use derivatives through order \(j+1\). Symmetrization leaves the fresh derivative unchanged. This proves the triangular formula and its free-realization assertion.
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
\phi_B=A\phi_H,\qquad B=A^*H.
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
It remains to extend \(\theta\) across the rank-defect locus. Choose locally a finite locally free presentation
\[
\mathcal F_1\longrightarrow\mathcal F_0\longrightarrow\mathcal I\longrightarrow0.
\]
Dualizing identifies \(\mathcal I^\vee\) with the kernel of a morphism between locally free sheaves. Over a normal local ring, that kernel is torsion-free in depth one and has depth at least two at points of depth at least two, by the depth lemma. It is therefore reflexive.

Let
\[
U=X\setminus\supp(\mathcal E/\mathcal I).
\]
The complement has codimension at least two and
\[
\mathcal I|_U=\mathcal E|_U.
\]
Reflexive sheaves on a normal integral scheme are determined by their restriction away from codimension two: locally they are the intersection of their height-one localizations inside the generic fiber. Hence restriction gives
\[
\mathcal E^\vee\cong\mathcal I^\vee.
\]
Tensoring with the locally free sheaf \(\mathcal E\) gives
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

For the BBG specialization, use the fixed bilinear form to write
\[
\flat\colon W\longrightarrow W^*.
\]
If \(A\in\End(W^*)\), define
\[
A^*=\flat^{-1}A\flat.
\]
The component formula for the polarized Gauss map gives
\[
\phi_{A^*H}=A\phi_H.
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
The polarized curvature tensor satisfies
\[
\Gamma_h(b)(x,y,x,y)=h(x,x)\neq0.
\]
Applying this argument to every \(W\)-component gives injectivity. Hence
\[
\phi_B=A\phi_H=\phi_{A^*H}
\]
implies \(B=A^*H\).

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
B=A^*H.
\]
\end{enumerate}
Thus every direction transverse to the \(\End(W)\)-orbit of \(H\) is detected by failure of a single uniform one-sided kernel inclusion.
\end{thm}

\begin{proof}
With \(A_0\), \(R\), and the universal map \(F\) as in the proof of Theorem~\ref{thm:bbg-growth}, let
\[
P=\ker F,\qquad I=\im F,\qquad Q=\coker F.
\]
Generic freeness \cite{CS24} permits localization at one nonzero element so that \(I\) and \(Q\) are flat over the parameter ring. The exact sequences defining \(P,I,Q\) then remain exact after specialization. Thus the specialized module \(P\otimes k(H)\) is the full graded kernel of \(\Phi_H\).

Choose finitely many homogeneous generators of the localized module \(P\), and let \(q_0\) dominate their degrees. The degree-\(q_0\) part generates the associated kernel sheaf. On a standard affine open where a linear coordinate \(\ell\) is invertible, a generator \(p\) of degree \(d\leq q_0\) is represented after twisting by
\[
\ell^{q_0-d}p.
\]
Intersect the parameter open with the BBG-general locus and call the result \(\mathcal U\).

Fix \(H\in\mathcal U\). Suppose
\[
\ker\Phi_H^{(q_0)}
 \subseteq
\ker\Phi_B^{(q_0)}.
\]
Evaluation of the degree-\(q_0\) sections generates the sheaf \(\ker\phi_H\), so
\[
\ker\phi_H\subseteq\ker\phi_B.
\]
Theorem~\ref{thm:bbg-growth} gives codimension at least two for the support of \(\coker\phi_H\). Proposition~\ref{prop:hartogs} yields a unique constant \(A\) with
\[
\phi_B=A\phi_H,\qquad B=A^*H.
\]

Conversely, if \(B=A^*H\), equivariance gives
\[
\Phi_B^{(q)}=A\Phi_H^{(q)}
\]
for every \(q\). Hence the kernel inclusion holds in every degree, including \(q_0\).
\end{proof}

\section{The transverse-history incidence argument}\label{sec:transverse}

This section proves that every actual infinitesimal bending generically enters the same-span branch, retaining the full compatible history and the affine offset in each triangular Gauss-jet fiber.

\begin{prop}[Actual bendings and normal-gauge histories]\label{prop:normal-gauge}
Let \(f\colon M\to\R^m\) be a smooth isometric immersion, let \(v\) be an infinitesimal bending, and let \((\beta,E)\) be its associated pair. Locally there are smooth orthogonal bundle isomorphisms
\[
\iota_t\colon N_{f+tv}M\longrightarrow N_fM,\qquad \iota_0=\id,
\]
such that the transported second fundamental forms and normal connections satisfy
\[
\dot h=\beta,\qquad \dot D=E.
\]
For another orthogonal identification
\[
\widehat\iota_t=Q_t\iota_t,\qquad Q_0=\id,\qquad A=\dot Q_0\in\so(N_fM),
\]
the variations are
\[
\dot{\widehat h}=\beta+Ah,\qquad
\dot{\widehat D}=E-DA.
\]
In particular, the base BBG history satisfies
\[
D_0=\beta+Ah.
\]
Thus \(D_0\in\End(N_fM)\circ h\) if and only if
\(\beta\in\End(N_fM)\circ h\). If \(D_0=a\circ h\), then \(a+a^*\) is independent of the chosen orthogonal normal identification.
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
E(X,\eta)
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
Thus \(\dot D=E\).

Under \(\widehat\iota_t=Q_t\iota_t\),
\[
\widehat h_t=Q_th_t,\qquad
\widehat D_t=Q_tD_tQ_t^{-1}.
\]
The product rule gives
\[
\dot{\widehat h}=\beta+Ah,\qquad
\dot{\widehat D}=E-DA.
\]
Since \(A^*=-A\), adding \(A\) to the coefficient of \(h\) does not change its symmetric part.
\end{proof}

\begin{thm}[Generic transverse-history exclusion]\label{thm:transverse-history}
Let
\[
n\geq2,\qquad C\geq1,\qquad
r=\frac{n(n-1)}2-C\geq1.
\]
There are an integer \(q\geq0\), an order
\[
k_A=q+2,
\]
and a nonempty real Zariski-open subset
\[
\mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}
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

More precisely, \(q\) may be chosen so that, on one common generic locus, the vector space \(Z_{q-1}(H,J_1,\ldots,J_{q-1})\) of complete compatible histories
\[
(D_0,\ldots,D_{q-1})
\]
satisfies
\[
\binom{n+q-e-1}{n-1}
 >
\dim_\C Z_{q-1}(H,J_1,\ldots,J_{q-1})-1,
\]
where \(e\) is a uniform detecting degree. The bad set is the Zariski closure of the incidence of projective lower histories with
\[
D_0\notin\End(W)\circ H
\]
that extend through order \(q\). Thus \(\mathcal A_{\mathrm{lin}}\) has a finite polynomial nonvanishing certificate.
\end{thm}

\begin{proof}
All dimension estimates are first made over \(\C\).

\noindent\textbf{Step 1. Uniform transverse rank dominates the history dimension.}
Intersect the generic loci of Theorems~\ref{thm:bbg-growth} and \ref{thm:uniform-detection} with the surjective locus for
\[
H\colon S^2T\to W.
\]
Let \(e\) be the detecting degree in Theorem~\ref{thm:uniform-detection}. If
\[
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
Multiplication by \(\Sym^{q-e}T\) gives a subspace in the image of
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

Fix \(H,J_1,\ldots,J_{q-1}\). Let \(Z_j\) be the vector space of complete sequences
\[
(D_0,\ldots,D_j)
\]
satisfying all triangular linearized Gauss equations through order \(j\). Proposition~\ref{prop:triangular-gauss} gives affine fibers modeled on
\[
\ker\gamma_H^{(j)}.
\]
Therefore
\[
\dim Z_{q-1}
 \leq
\sum_{j=0}^{q-1}\dim\ker\gamma_H^{(j)}
 =
\sum_{j=0}^{q-1}\dim\coker\Phi_H^{(j)}.
\]
Theorem~\ref{thm:bbg-growth} bounds this sum by
\[
A(q+1)^{n-C-1}
\]
when \(1\leq C\leq n-2\), and by a constant when \(C\geq n-1\). Since \(c_q\) has degree \(n-1\), one can choose a single \(q\geq e\) such that
\[
c_q>\dim Z_{q-1}-1
\]
uniformly over the common generic locus.

\noindent\textbf{Step 2. The affine order-\(q\) offset imposes fresh conditions.}
Fix a complete lower history
\[
z=(D_0,\ldots,D_{q-1})\in Z_{q-1}.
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
Let
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right)
\]
parametrize \(H\) and the lower base jets. Impose the homogeneous triangular equations through order \(q-1\) on all history variables. Projectivize the nonzero histories, and retain the constructible subset on which
\[
D_0\notin S_H.
\]
Call it \(\mathcal Z_{\mathrm{tr}}\). Its dimension is at most
\[
\dim\mathcal B+\sup_b\dim Z_{q-1}(b)-1.
\]

Let
\[
G_q=W\otimes S^{q+2}T^*
\]
and form the incidence \(\mathcal I\subset\mathcal Z_{\mathrm{tr}}\times G_q\) cut out by \eqref{eq:pivotA-kernel}. The codimension estimate gives
\[
\dim\mathcal I
\leq
\dim\mathcal B+\sup_b\dim Z_{q-1}(b)-1+\dim G_q-c_q
<
\dim\mathcal B+\dim G_q.
\]
The projection of a projective incidence is constructible, and its Zariski closure is proper. Its complement is a nonempty Zariski-open set of tuples
\[
(H,J_1,\ldots,J_q)
\]
on which no transverse lower history extends. Hence every compatible history through order \(q\) has
\[
D_0\in S_H.
\]

All equations are defined over \(\R\) and are invariant under conjugation. After clearing denominators, the proper closed incidence is defined by real polynomials. Real affine jet space is Zariski dense in its complexification, so the complement contains a nonempty real Zariski-open locus. Shrinking to a principal open gives one finite polynomial nonvanishing certificate.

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
 \subset\MMonge_{n,r}^{q+2}.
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
R\colon E\to S^2TM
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
Let \(V\) be a complex vector space of dimension \(n\), put
\[
p=\frac{n(n+1)}2,
\]
let \(C\geq1\), and set
\[
r=p-n-C\geq1.
\]
Let \(W\) be a complex vector space of dimension \(r\) with a nondegenerate symmetric complex-bilinear form \(b\). There is a Zariski-open dense set of surjective maps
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
Then \(S=0\) and \(A=0\). Hence the weighted symbol has empty complex characteristic variety, and its finitely generated graded symbol module has finite length. Equivalently, all sufficiently high weighted prolongation symbols vanish. This conclusion concerns only the leading symbol and does not assert that the full lower-order system has zero finite-dimensional solution space.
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

The absence of nonzero amplitudes at every nonzero complex covector means that the projectivized characteristic variety is empty. The weighted symbol module is finitely generated over \(\Sym(V)\). Empty projective support places its support at the homogeneous maximal ideal. The homogeneous Nullstellensatz then makes a power of that ideal annihilate all sufficiently high degrees. The remaining finite collection of degrees is not controlled by this symbol argument, which proves the qualification.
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
\mathcal A_{\mathrm{ss}}\subset\MMonge_{n,r}^{k_B}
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
At the origin use symmetrized covariant derivatives
\[
S_j=\Sym(D^js),\qquad
C_j=\Sym(D^jc).
\]
Commuting adjacent derivatives replaces their antisymmetric part by curvature acting on a lower derivative of the unknown. Thus these symmetric tensors are valid highest-order coordinates.

At level \(q\geq2\), the fresh unknowns are
\[
S_q,\qquad C_{q-1}.
\]
The pure characteristic equations of the prolonged \((M),(C),(R)\) subsystem at a nonzero complex covector \(\xi\) are
\begin{align}
\xi(X)S&=C_X+C_X^*,                                  \label{eq:pivotB-M}\\
\xi(X)C_Y-\xi(Y)C_X&=0,                               \label{eq:pivotB-R}\\
C_Xh(Y,Z)&=C_Yh(X,Z).                                 \label{eq:pivotB-C}
\end{align}
Choose \(E\) with \(\xi(E)=1\). Equation~\eqref{eq:pivotB-R} gives
\[
C_X=\xi(X)C_E.
\]
For \(Y\in\ker\xi\), equation~\eqref{eq:pivotB-C} gives
\[
C_Eh(Y,Z)=0.
\]
On the locus of Theorem~\ref{thm:weighted-symbol}, this implies \(C_E=0\), then \(C=0\), and finally \(S=0\) by \eqref{eq:pivotB-M}. Finite length of the weighted symbol module therefore supplies an integer \(q_0\) such that the full prolonged top-symbol map on
\[
(S_q,C_{q-1})
\]
is injective for \(q\geq q_0\).

\noindent\textbf{Step 2. The independent fresh Gauss coefficient.}
The \((q-1)\)-fold prolongations of \((M)\) and \((C)\), and the \((q-2)\)-fold prolongation of \((R)\), use derivatives of \(h\) only through order \(q-1\). The Ricci curvature is algebraic in \(h\), and connection coefficients are determined by the \((q+1)\)-jet of the Monge map. Changing only the homogeneous Taylor coefficient of degree \(q+2\) therefore fixes this entire determining subsystem.

By Proposition~\ref{prop:triangular-gauss}, the tensor
\[
H^{(q)}:=\Sym(D^qh)_0
\]
can be varied arbitrarily while all lower immersion jets remain fixed. Put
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
where \(L_q\) depends only on lower background and state jets. The fresh tensor \(H^{(q)}\) does not enter the equations that determine \((S_q,C_{q-1})\).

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
(S_0,\ldots,S_q,C_0,\ldots,C_{q-1})
\]
satisfying \((G)\) through order \(q\), \((M),(C)\) through order \(q-1\), and \((R)\) through order \(q-2\). After base change to \(K_\infty\), restriction defines
\[
\rho_q\colon E_q\to E_{q-1}.
\]
For \(q\geq q_0\), an element of \(\ker\rho_q\) has only the top pair
\((S_q,C_{q-1})\) nonzero. Top-symbol injectivity makes that pair zero, so \(\rho_q\) is injective.

The dimensions \(\dim E_q\) form a nonincreasing sequence of nonnegative integers and stabilize after some \(q_1\). Fix \(q>q_1\). Suppose evaluation of \(s(0)\) is nonzero on \(E_{q-1}\). Choose a state
\[
z\in E_{q-1}
\]
defined over \(K_{q-1}\) with \(s(0)\neq0\). Stabilization makes \(\rho_q\) an isomorphism after base change, so \(z\) lifts to \(E_q\).

The new \((M),(C),(R)\) equations have coefficients in \(K_{q-1}\), omit \(H^{(q)}\), and determine the top pair uniquely. A uniquely solvable linear system over a field extension has its solution over the base field: invert a full-column-rank square minor. Hence the lifted pair
\[
(S_q,C_{q-1})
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
Linear duality makes this equivalent to
\[
\rank\begin{bmatrix}A\\ e\end{bmatrix}=\rank A.
\]
Choose a nonzero generic-rank minor \(\Delta\) of \(A\), clear the localization denominators, and require all of them and \(\Delta\) to remain nonzero. Every larger minor of the appended matrix vanishes identically in the localized coordinate ring. Hence on a nonempty real Zariski-open set,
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
Define the Cayley transform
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
\item Let \(n\geq1\), \(r\geq0\), \(N=n+r\), and \(k\geq1\). Let
\[
\MMonge_{n,r}^k
\]
be the vector space of \(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying \(F(0)=dF(0)=0\). If
\[
\mathcal U\subset\MMonge_{n,r}^k
\]
is nonempty and real Zariski-open, let \(\Sat(\mathcal U)\) consist of raw immersion jets for which some Euclidean target normalization and source reparametrization give a Monge jet in \(\mathcal U\). Then \(\Sat(\mathcal U)\) is independent of the normalization and is ordinary Euclidean open and dense in
\[
J^k_{\mathrm{imm}}(\R^n,\R^N).
\]
Two normalized jets differ by the residual \(O(n)\times O(r)\)-action
\[
F_2(y)=BF_1(A^{-1}y).
\]
After lifting open dense loci of different jet orders to their common maximum order, their intersection remains open and dense. The assertion holds fiberwise for manifold immersion jets.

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

Near a fixed raw jet, the tangent plane varies smoothly. A local section of
\[
O(N)\longrightarrow\Gr(n,N)
\]
selects \(Q\) smoothly, and the inverse jet depends smoothly on the jet of \(u\). The local normalization map is therefore continuous, and the saturated set is locally the inverse image of \(\mathcal U_{\mathrm{res}}\). This proves openness.

For density, normalize a raw jet using \(Q,u,F\), choose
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

This section intersects the two normalized finite-jet loci, passes to their raw invariant saturation, and proves Theorem~\ref{thm:main}.

\begin{proof}[Proof of Theorem~\ref{thm:main}]
Put
\[
r=N-n,\qquad
C=p-N.
\]
The dimensional hypothesis gives \(C\geq1\).

Assume first that \(r\geq1\). Theorem~\ref{thm:transverse-history} gives an order \(k_A\) and a nonempty real Zariski-open normalized Monge locus
\[
\mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}.
\]
Membership at every point forces the associated tensor of each infinitesimal bending to satisfy
\[
\beta=a\circ h
\]
for a unique smooth normal endomorphism \(a\).

Theorem~\ref{thm:same-span-elimination} gives an order \(k_B\) and a nonempty real Zariski-open normalized Monge locus
\[
\mathcal A_{\mathrm{ss}}\subset\MMonge_{n,r}^{k_B}.
\]
It has surjective second fundamental form and forces every same-span state to satisfy
\[
s=a+a^*=0,\qquad c=0.
\]

Let
\[
K=\max\{k_A,k_B\}.
\]
Pull both loci back to order \(K\) by jet truncation. The pullbacks remain nonempty real Zariski-open. Apply Theorem~\ref{thm:jet-topology}, part \(1\), to their raw coordinate and Euclidean saturations, denoted by \(\mathcal O_A\) and \(\mathcal O_B\). Define
\[
\mathcal O_{n,N}(M)=\mathcal O_A\cap\mathcal O_B.
\]
This set is natural under coordinate changes and Euclidean motions. It is ordinary open and dense in every raw immersion-jet fiber. The construction asserts no Zariski-openness for either saturation or their intersection.

Let \(W\) be a connected coordinate ball and suppose that
\[
j_x^Kf\in\mathcal O_{n,N}(M)
\]
for every \(x\in W\). If \(v\) is an infinitesimal bending, membership in \(\mathcal O_A\) gives
\[
\beta=a\circ h.
\]
Membership in \(\mathcal O_B\) gives surjectivity of \(h\) and
\[
s=a+a^*=0.
\]
Proposition~\ref{prop:skew-triviality} then gives
\[
c=0
\]
and shows that \(v\) is the restriction of an ambient Killing field. Since a coordinate ball is simply connected, the reconstructed skew map and translation are single constants on all of \(W\). This proves part \(2\) in positive codimension.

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

Every step fixes one marked point, shrinks to a source neighborhood, and works in a neighborhood of one immersion in function space. No step compares arbitrary distant points of the quotient immersion space. The local injectivity conclusion therefore does not imply the stronger global injectivity assertion on one open dense quotient subset.
\end{proof}

\begin{thebibliography}{99}

\bibitem[BBG83]{BBG83}
E.~Berger, R.~Bryant, and P.~Griffiths,
\emph{The Gauss equations and rigidity of isometric embeddings},
Duke Math. J. \textbf{50} (1983), 803--892,
\href{https://doi.org/10.1215/S0012-7094-83-05039-1}{doi:10.1215/S0012-7094-83-05039-1}.

\bibitem[CS24]{CS24}
Y.~Cid-Ruiz and I.~Smirnov,
\emph{Effective generic freeness and applications to local cohomology},
arXiv:2302.08196, 2024.

\bibitem[DJ20]{DJ20}
M.~Dajczer and M.~I. Jimenez,
\emph{Infinitesimal variations of submanifolds},
arXiv:1911.01863, 2020.

\bibitem[Gro85]{Gro85}
M.~Gromov,
\emph{Isometric immersions of Riemannian manifolds},
1985,
\url{https://www.numdam.org/article/AST_1985__S131__129_0.pdf}.

\end{thebibliography}

\end{document}

===== END main.tex =====


===== BEGIN REVISION_LOG.md (tail) =====
# REVISION_LOG — gromov_generic_local_rigidity

> Append-only. Every writer, reviser, and reference-auditor round records what
> changed and what remains open. Newest entries go on top.

No authoring rounds have been completed yet.

===== END REVISION_LOG.md (tail) =====


===== BEGIN TRIGGER =====
MODE: compile-fix

--- compile_log (the failing pdflatex output) ---
Tectonic compile failure:
main.tex:951: Double subscript at
  \mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}
The macro is defined at line 27 as
  \newcommand{\MMonge}{\mathcal{M}_{\mathrm{Monge}}}
and the same invalid pattern \MMonge_{n,r}^{...} also appears near lines 1130, 1280, 1525, 1529, 1767, and 1777. Fix this compile error consistently everywhere, without changing any mathematical content. The undefined citation/reference warnings arose because XeTeX aborted at the fatal double-subscript error; let the in-tool compile retry determine whether any remain after the fatal error is fixed.
===== END TRIGGER =====


## CODEX OUTPUT — stdout

%%%PATCH%%%
<<<<<<< FIND
\[
\mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}
\]
with the following property.
=======
\[
\mathcal A_{\mathrm{lin}}\subset{\MMonge}_{n,r}^{k_A}
\]
with the following property.
>>>>>>> REPLACE
<<<<<<< FIND
Pulling back the good locus defines
\[
\mathcal A_{\mathrm{lin}}
 \subset\MMonge_{n,r}^{q+2}.
\]
=======
Pulling back the good locus defines
\[
\mathcal A_{\mathrm{lin}}
 \subset{\MMonge}_{n,r}^{q+2}.
\]
>>>>>>> REPLACE
<<<<<<< FIND
\[
\mathcal A_{\mathrm{ss}}\subset\MMonge_{n,r}^{k_B}
\]
such that:
=======
\[
\mathcal A_{\mathrm{ss}}\subset{\MMonge}_{n,r}^{k_B}
\]
such that:
>>>>>>> REPLACE
<<<<<<< FIND
\item Let \(n\geq1\), \(r\geq0\), \(N=n+r\), and \(k\geq1\). Let
\[
\MMonge_{n,r}^k
\]
be the vector space of \(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying \(F(0)=dF(0)=0\). If
\[
\mathcal U\subset\MMonge_{n,r}^k
\]
=======
\item Let \(n\geq1\), \(r\geq0\), \(N=n+r\), and \(k\geq1\). Let
\[
{\MMonge}_{n,r}^k
\]
be the vector space of \(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying \(F(0)=dF(0)=0\). If
\[
\mathcal U\subset{\MMonge}_{n,r}^k
\]
>>>>>>> REPLACE
<<<<<<< FIND
\[
\mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}.
\]
Membership at every point forces the associated tensor of each infinitesimal bending to satisfy
=======
\[
\mathcal A_{\mathrm{lin}}\subset{\MMonge}_{n,r}^{k_A}.
\]
Membership at every point forces the associated tensor of each infinitesimal bending to satisfy
>>>>>>> REPLACE
<<<<<<< FIND
\[
\mathcal A_{\mathrm{ss}}\subset\MMonge_{n,r}^{k_B}.
\]
It has surjective second fundamental form and forces every same-span state to satisfy
=======
\[
\mathcal A_{\mathrm{ss}}\subset{\MMonge}_{n,r}^{k_B}.
\]
It has surjective second fundamental form and forces every same-span state to satisfy
>>>>>>> REPLACE
%%%REVISION_SUMMARY%%%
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


## CODEX OUTPUT — stderr

OpenAI Codex v0.163.0
--------
workdir: /tmp/danus-authoring-codex-mzlouyvv
model: gpt-5.6-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: xhigh
reasoning summaries: none
session id: 01a1b76c-064b-7c83-92eb-3340efd1831d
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
The generic condition is determined by a finite jet at the marked point and is open and dense in the compact-domain \(C^\infty\) topology. Its proof combines a transverse-history incidence argument with a finite-type elimination of same-span Gauss--Codazzi--Ricci variations, followed by an exact midpoint polarization and Cayley-transform argument. The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system.
\end{abstract}

\maketitle

\note{[author/blocker] no author supplied}

\section{Introduction}\label{sec:introduction}

The local rigidity problem asks when the metric induced by a Euclidean immersion determines that immersion, near a marked map and a marked source point, up to one ambient Euclidean motion. Gromov formulated a stronger global question concerning injectivity of the metric-inducing map on an open dense subset of the quotient immersion space \cite{Gro85}. Formal characteristic calculations for the Gauss equations and the tensorial description of infinitesimal bendings provide two distinct inputs to the local problem \cite{BBG83,DJ20}. The result below concerns pointed germs and a neighborhood in a smooth mapping space. It does not settle the global quotient-space question.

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
For every smooth \(n\)-manifold \(M\), there are an integer \(K\geq2\) and a subset
\[
\mathcal O_{n,N}(M)\subset J^K_{\mathrm{imm}}(M,\R^N)
\]
which are natural under source-coordinate changes and ambient Euclidean motions and have the following properties.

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

These conclusions concern pointed-germ and function-space local rigidity. They do not assert that the metric-inducing map modulo Euclidean motions is injective on one open dense subset of the entire quotient immersion space.
\end{thm}

For a fixed compact coordinate domain, Theorem~\ref{thm:main} gives a direct geometric consequence: an open dense collection of immersions, selected by the finite jet at one prescribed point, has a neighborhood on a smaller fixed domain in which the induced metric determines the immersion up to one Euclidean motion. The motion is constant over that domain, rather than chosen pointwise.

The proof has two finite-jet pivots. The first considers the complete projectivized history of a compatible linearized Gauss system. Its triangular affine fibers are too small to absorb the independent fresh prolonged second fundamental form in a direction transverse to the normal endomorphism orbit. The second studies the remaining same-span branch. A weighted finite-type symbol determines the highest state variables from the lower history, while the next differentiated Gauss equation contains an independent fresh coefficient. Stabilization of the finite-dimensional state then forces its base value to vanish. Sections~\ref{sec:infinitesimal}--\ref{sec:same-span} develop these mechanisms, Section~\ref{sec:exact} supplies the exact smooth bridge, and Section~\ref{sec:assembly} assembles the raw invariant locus.

\begin{rem}\label{rem:disclosure}
The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system. \note{[ack/blocker] No independent verification statement was supplied.} Because automated systems have limitations, it is possible that we have missed related references in the literature, and we welcome comments from experts.
\end{rem}

\subsection*{Acknowledgements}

The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system.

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
Call \(E\colon TV\times N_fV\to N_fV\) normal-skew if
\[
\langle E(X,\eta),\xi\rangle+\langle E(X,\xi),\eta\rangle=0.
\]
Every infinitesimal bending has an associated pair \((\beta,E)\) satisfying
\begin{align}
A_{\beta(Y,Z)}X+B_{h(Y,Z)}X
 &=
A_{\beta(X,Z)}Y+B_{h(X,Z)}Y,                                      \label{eq:dj-gauss}\\
(D_X\beta)(Y,Z)-(D_Y\beta)(X,Z)
 &=
E(Y,h(X,Z))-E(X,h(Y,Z)),                                          \label{eq:dj-codazzi}\\
(D_XE)(Y,\eta)-(D_YE)(X,\eta)
 &=
\beta(X,A_\eta Y)-\beta(A_\eta X,Y) \notag\\
&\quad
+h(X,B_\eta Y)-h(B_\eta X,Y).                                    \label{eq:dj-ricci}
\end{align}
Conversely, every nonzero symmetric \(\beta\) and normal-skew \(E\) satisfying
\eqref{eq:dj-gauss}--\eqref{eq:dj-ricci} is the associated pair of an infinitesimal bending. These equations do not themselves give an ambient-dimensional generic vanishing criterion.
\end{thm}

\begin{proof}
Equation~\eqref{eq:dj-gauss}, equation~\eqref{eq:dj-codazzi}, and equation~\eqref{eq:dj-ricci} are respectively equations (9), (10), and (11) of \cite[Proposition~2]{DJ20}; normal skewness is equation (5) there. The converse is \cite[Theorem~6]{DJ20}. The cited results impose no numerical relation between \(m\) and \(n\), so generic vanishing requires an additional argument.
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
and let \(b\in\Omega^1(M,\so(E))\) be a metric-connection variation. Put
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

\item Let \(f\colon(M,g)\to\R^N\) be an isometric immersion of a simply connected manifold. Assume that its second fundamental form is fiberwise surjective. Let \(v\) be an infinitesimal bending whose associated tensor satisfies
\[
\beta=a\circ h,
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

For the second assertion, suppose first that \(s=0\). Equation~\eqref{eq:ss-M} makes each \(c_X\) skew-adjoint. Equation~\eqref{eq:ss-C} and the first assertion, applied fiberwise, give \(c=0\). It follows that \(a^*=-a\) and
\[
b=-Da.
\]
The characterization of trivial bendings in \cite[Proposition~5]{DJ20} now applies: an infinitesimal bending is ambient-Killing precisely when its associated pair is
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

Let \(T\) be a complex vector space of dimension \(n\), let \(W\) have dimension \(r\), and let \(K(T)\) denote the space of algebraic curvature tensors on \(T\). For
\[
H\in W\otimes S^2T^*
\]
the prolonged polarized-Gauss construction has dual maps
\[
\Phi_H^{(q)}
 \colon
K(T)^*\otimes\Sym^qT
\longrightarrow
W^*\otimes\Sym^{q+2}T.
\]
A fixed nondegenerate symmetric form identifies \(W\) and \(W^*\) when convenient.

\begin{thm}[Generic BBG characteristic and Hilbert growth]\label{thm:bbg-growth}
Let \(f\colon(M,g)\to\R^{n+r}\) be a local isometric embedding, let \(x\in M\), and let
\[
H\colon S^2T_xM\to N_xM
\]
be its second fundamental form. Put
\[
t=\frac{(n-1)(n-2)}2,\qquad r\leq\frac{n(n-1)}2.
\]
After complexification, define
\[
\Xi_{H,\C}
 =
 \left\{
 [\xi]\in\PP(T_\C^*):
 H_\C|_{S^2(\ker\xi)}
 \text{ is not surjective}
 \right\}.
\]
There is a proper complex algebraic subset \(\Sigma_\C\) such that, outside it,
\[
\dim_\C\Xi_{H,\C}
 =
\max\{-1,r-1-t\},
\]
where dimension \(-1\) means that the variety is empty. Thus \(\Xi_{H,\C}\) is empty for \(r\leq t\), while for \(r=t+s\), \(1\leq s\leq n-1\), it has dimension \(s-1\). For the isometric-embedding exterior differential system, these statements give finite type when \(r\leq t\), and formal functional dimension at most \(s\) when \(r=t+s\). They are formal upper bounds and do not assert exact uniqueness of smooth germs.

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
for all \(H\in\mathcal U\) and \(q\geq0\), and
\[
\sum_{j=0}^{Q}\dim_\C\coker\Phi_H^{(j)}
 =
O((Q+1)^{d+1})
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
The characteristic identification, the exceptional subset, and the dimension formula are \cite[Theorem~A, Corollary~(3.13), and equation~(3.24)]{BBG83}. For fixed \([\xi]\), the rank-deficient locus for
\[
S^2(\ker\xi)\longrightarrow W_\C
\]
has codimension
\[
\frac{n(n-1)}2-r+1.
\]
Varying \([\xi]\) in \(\PP(T_\C^*)\), of dimension \(n-1\), gives expected fiber dimension
\[
(n-1)-\left(\frac{n(n-1)}2-r+1\right)
 =
r-1-\frac{(n-1)(n-2)}2.
\]
The formal consequences are precisely the finite-type and functional-dimension conclusions in \cite[Main Theorem~(i)--(ii)]{BBG83}. The argument there is symbolic and does not give exact congruence.

For the uniform Hilbert assertion, set
\[
S_0=W\otimes S^2T^*,\qquad A_0=\C[S_0],\qquad
R=A_0\otimes\Sym(T).
\]
The universal quadratic form defines a homogeneous \(R\)-linear map
\[
F\colon K(T)^*\otimes R\longrightarrow W^*\otimes R(2).
\]
Let \(Q=\coker F\). Generic freeness \cite[Generic Freeness Lemma]{CS24} supplies a nonzero localization of \(A_0\) over which \(Q\) is flat. Sheafifying on
\[
\PP(T^*)\times\Spec(A_0)
\]
and intersecting with the BBG-general locus gives a connected nonempty open set \(\mathcal U\) on which the coherent family is flat. Flatness over the projective parameter space makes the Hilbert polynomial locally constant, hence constant on \(\mathcal U\). Relative Serre vanishing and cohomology and base change give a uniform \(q_1\) after which the degree-\(q\) cokernel dimension equals this polynomial.

If its support has dimension \(d\), the Hilbert polynomial has degree \(d\). Enlarging its coefficient bound and then enlarging once more for the finitely many degrees below \(q_1\) gives
\[
\dim\coker\Phi_H^{(q)}\leq A(q+1)^d.
\]
Summation gives the cumulative estimate. Empty projective support gives the zero Hilbert polynomial, hence uniform high-degree vanishing. Substituting the BBG dimension
\[
\max\{-1,n-C-2\}
\]
gives the final claims.
\end{proof}

\begin{prop}[Triangular prolonged Gauss equations]\label{prop:triangular-gauss}
Let \(f\colon M^n\to\R^{n+r}\) be a smooth immersion and \(x\in M\). Put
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
with \(J_0=H\). For \(W\)-valued symmetric two-tensors \(P,Q\), set
\begin{align*}
\gamma(P,Q)(X,Y,Z,U)
=\frac12\big(&
\langle P(X,Z),Q(Y,U)\rangle
+\langle Q(X,Z),P(Y,U)\rangle\\
&-\langle P(X,U),Q(Y,Z)\rangle
-\langle Q(X,U),P(Y,Z)\rangle
\big).
\end{align*}
Let \(\gamma_H^{(j)}\) be the symmetrized order-\(j\) prolongation of \(\gamma(H,\cdot)\). For every \(j\geq1\), there is a universal natural polynomial \(\Psi_j\) such that
\[
K_j:=\Sym(\nabla^jR)_x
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
there are universal polynomials \(\Theta_j\) satisfying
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
Let \(A_j=(D,\nabla)^jh|_x\) before symmetrization. Adjacent transpositions of its derivative and tensor slots reduce to three operations. Symmetry exchanges the two \(h\)-slots. A differentiated Codazzi identity exchanges a derivative slot with an \(h\)-slot. Exchanging two derivative slots gives a curvature commutator. The Ricci commutation formula expresses each commutator through \(R^D\), \(R\), and a derivative of \(h\) of lower order.

Both curvatures are lower extrinsic data. The Gauss equation is
\[
R=\gamma(h,h),
\]
while the Ricci equation expresses \(R^D\) quadratically through the shape operators of \(h\). Their derivatives are universal contractions of lower derivatives of \(h\). Induction therefore gives
\[
A_j=J_j+\text{a universal polynomial in }H,J_1,\ldots,J_{j-1}
\]
after any permutation of the slots. No commutator term contains the fresh symmetric jet \(J_j\).

Differentiate \(R=\gamma(h,h)\) \(j\) times and symmetrize. The two Leibniz summands placing all derivatives on one factor agree and give
\[
2\gamma_H^{(j)}(J_j).
\]
Every split derivative and every commutator uses only lower jets. Their sum is \(\Psi_j\). At \(j=1\), Codazzi makes the first derivative fully symmetric and there is no split term, so \(\Psi_1=0\).

For \(f_t=f+tv\), the infinitesimal-bending equation gives \(\dot g=0\). The variation formula
\[
2g(\dot\nabla_XY,Z)
 =
(\nabla_X\dot g)(Y,Z)
+
(\nabla_Y\dot g)(X,Z)
-
(\nabla_Z\dot g)(X,Y)
\]
gives \(\dot\nabla=0\), and hence
\[
\dot R=0,\qquad
\frac{d}{dt}\bigg|_0\nabla^jR=0.
\]
Differentiating the triangular identity yields the displayed linearized equations. Their dependence on \(D_j\) is only through
\[
2\gamma_H^{(j)}(D_j),
\]
so each nonempty fiber is an affine translate of the kernel.

The construction of \(J_j(t)\) uses the normal connection before transport. Its variation and all projection terms are therefore included in \(D_j\). Replacing \(\iota_t\) by \(Q_t\iota_t\) gives
\[
D_j'=D_j+AJ_j
\]
by the product rule. Orthogonal equivariance preserves the equations.

For a Monge immersion, the tangent and normal spaces at the origin are the coordinate factors and
\[
h_0=D^2F(0).
\]
In the \(j\)-th covariant derivative of \(h\), the only term containing a derivative of \(F\) of order \(j+2\) is \(D^{j+2}F(0)\), with identity coefficient. Derivatives of projections and induced connections use derivatives through order \(j+1\). Symmetrization leaves the fresh derivative unchanged. This proves the triangular formula and its free-realization assertion.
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
\phi_B=A\phi_H,\qquad B=A^*H.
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
It remains to extend \(\theta\) across the rank-defect locus. Choose locally a finite locally free presentation
\[
\mathcal F_1\longrightarrow\mathcal F_0\longrightarrow\mathcal I\longrightarrow0.
\]
Dualizing identifies \(\mathcal I^\vee\) with the kernel of a morphism between locally free sheaves. Over a normal local ring, that kernel is torsion-free in depth one and has depth at least two at points of depth at least two, by the depth lemma. It is therefore reflexive.

Let
\[
U=X\setminus\supp(\mathcal E/\mathcal I).
\]
The complement has codimension at least two and
\[
\mathcal I|_U=\mathcal E|_U.
\]
Reflexive sheaves on a normal integral scheme are determined by their restriction away from codimension two: locally they are the intersection of their height-one localizations inside the generic fiber. Hence restriction gives
\[
\mathcal E^\vee\cong\mathcal I^\vee.
\]
Tensoring with the locally free sheaf \(\mathcal E\) gives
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

For the BBG specialization, use the fixed bilinear form to write
\[
\flat\colon W\longrightarrow W^*.
\]
If \(A\in\End(W^*)\), define
\[
A^*=\flat^{-1}A\flat.
\]
The component formula for the polarized Gauss map gives
\[
\phi_{A^*H}=A\phi_H.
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
The polarized curvature tensor satisfies
\[
\Gamma_h(b)(x,y,x,y)=h(x,x)\neq0.
\]
Applying this argument to every \(W\)-component gives injectivity. Hence
\[
\phi_B=A\phi_H=\phi_{A^*H}
\]
implies \(B=A^*H\).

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
B=A^*H.
\]
\end{enumerate}
Thus every direction transverse to the \(\End(W)\)-orbit of \(H\) is detected by failure of a single uniform one-sided kernel inclusion.
\end{thm}

\begin{proof}
With \(A_0\), \(R\), and the universal map \(F\) as in the proof of Theorem~\ref{thm:bbg-growth}, let
\[
P=\ker F,\qquad I=\im F,\qquad Q=\coker F.
\]
Generic freeness \cite{CS24} permits localization at one nonzero element so that \(I\) and \(Q\) are flat over the parameter ring. The exact sequences defining \(P,I,Q\) then remain exact after specialization. Thus the specialized module \(P\otimes k(H)\) is the full graded kernel of \(\Phi_H\).

Choose finitely many homogeneous generators of the localized module \(P\), and let \(q_0\) dominate their degrees. The degree-\(q_0\) part generates the associated kernel sheaf. On a standard affine open where a linear coordinate \(\ell\) is invertible, a generator \(p\) of degree \(d\leq q_0\) is represented after twisting by
\[
\ell^{q_0-d}p.
\]
Intersect the parameter open with the BBG-general locus and call the result \(\mathcal U\).

Fix \(H\in\mathcal U\). Suppose
\[
\ker\Phi_H^{(q_0)}
 \subseteq
\ker\Phi_B^{(q_0)}.
\]
Evaluation of the degree-\(q_0\) sections generates the sheaf \(\ker\phi_H\), so
\[
\ker\phi_H\subseteq\ker\phi_B.
\]
Theorem~\ref{thm:bbg-growth} gives codimension at least two for the support of \(\coker\phi_H\). Proposition~\ref{prop:hartogs} yields a unique constant \(A\) with
\[
\phi_B=A\phi_H,\qquad B=A^*H.
\]

Conversely, if \(B=A^*H\), equivariance gives
\[
\Phi_B^{(q)}=A\Phi_H^{(q)}
\]
for every \(q\). Hence the kernel inclusion holds in every degree, including \(q_0\).
\end{proof}

\section{The transverse-history incidence argument}\label{sec:transverse}

This section proves that every actual infinitesimal bending generically enters the same-span branch, retaining the full compatible history and the affine offset in each triangular Gauss-jet fiber.

\begin{prop}[Actual bendings and normal-gauge histories]\label{prop:normal-gauge}
Let \(f\colon M\to\R^m\) be a smooth isometric immersion, let \(v\) be an infinitesimal bending, and let \((\beta,E)\) be its associated pair. Locally there are smooth orthogonal bundle isomorphisms
\[
\iota_t\colon N_{f+tv}M\longrightarrow N_fM,\qquad \iota_0=\id,
\]
such that the transported second fundamental forms and normal connections satisfy
\[
\dot h=\beta,\qquad \dot D=E.
\]
For another orthogonal identification
\[
\widehat\iota_t=Q_t\iota_t,\qquad Q_0=\id,\qquad A=\dot Q_0\in\so(N_fM),
\]
the variations are
\[
\dot{\widehat h}=\beta+Ah,\qquad
\dot{\widehat D}=E-DA.
\]
In particular, the base BBG history satisfies
\[
D_0=\beta+Ah.
\]
Thus \(D_0\in\End(N_fM)\circ h\) if and only if
\(\beta\in\End(N_fM)\circ h\). If \(D_0=a\circ h\), then \(a+a^*\) is independent of the chosen orthogonal normal identification.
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
E(X,\eta)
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
Thus \(\dot D=E\).

Under \(\widehat\iota_t=Q_t\iota_t\),
\[
\widehat h_t=Q_th_t,\qquad
\widehat D_t=Q_tD_tQ_t^{-1}.
\]
The product rule gives
\[
\dot{\widehat h}=\beta+Ah,\qquad
\dot{\widehat D}=E-DA.
\]
Since \(A^*=-A\), adding \(A\) to the coefficient of \(h\) does not change its symmetric part.
\end{proof}

\begin{thm}[Generic transverse-history exclusion]\label{thm:transverse-history}
Let
\[
n\geq2,\qquad C\geq1,\qquad
r=\frac{n(n-1)}2-C\geq1.
\]
There are an integer \(q\geq0\), an order
\[
k_A=q+2,
\]
and a nonempty real Zariski-open subset
\[
\mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}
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

More precisely, \(q\) may be chosen so that, on one common generic locus, the vector space \(Z_{q-1}(H,J_1,\ldots,J_{q-1})\) of complete compatible histories
\[
(D_0,\ldots,D_{q-1})
\]
satisfies
\[
\binom{n+q-e-1}{n-1}
 >
\dim_\C Z_{q-1}(H,J_1,\ldots,J_{q-1})-1,
\]
where \(e\) is a uniform detecting degree. The bad set is the Zariski closure of the incidence of projective lower histories with
\[
D_0\notin\End(W)\circ H
\]
that extend through order \(q\). Thus \(\mathcal A_{\mathrm{lin}}\) has a finite polynomial nonvanishing certificate.
\end{thm}

\begin{proof}
All dimension estimates are first made over \(\C\).

\noindent\textbf{Step 1. Uniform transverse rank dominates the history dimension.}
Intersect the generic loci of Theorems~\ref{thm:bbg-growth} and \ref{thm:uniform-detection} with the surjective locus for
\[
H\colon S^2T\to W.
\]
Let \(e\) be the detecting degree in Theorem~\ref{thm:uniform-detection}. If
\[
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
Multiplication by \(\Sym^{q-e}T\) gives a subspace in the image of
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

Fix \(H,J_1,\ldots,J_{q-1}\). Let \(Z_j\) be the vector space of complete sequences
\[
(D_0,\ldots,D_j)
\]
satisfying all triangular linearized Gauss equations through order \(j\). Proposition~\ref{prop:triangular-gauss} gives affine fibers modeled on
\[
\ker\gamma_H^{(j)}.
\]
Therefore
\[
\dim Z_{q-1}
 \leq
\sum_{j=0}^{q-1}\dim\ker\gamma_H^{(j)}
 =
\sum_{j=0}^{q-1}\dim\coker\Phi_H^{(j)}.
\]
Theorem~\ref{thm:bbg-growth} bounds this sum by
\[
A(q+1)^{n-C-1}
\]
when \(1\leq C\leq n-2\), and by a constant when \(C\geq n-1\). Since \(c_q\) has degree \(n-1\), one can choose a single \(q\geq e\) such that
\[
c_q>\dim Z_{q-1}-1
\]
uniformly over the common generic locus.

\noindent\textbf{Step 2. The affine order-\(q\) offset imposes fresh conditions.}
Fix a complete lower history
\[
z=(D_0,\ldots,D_{q-1})\in Z_{q-1}.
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
Let
\[
\mathcal B
 =
\mathcal U\times
\prod_{j=1}^{q-1}
\left(W\otimes S^{j+2}T^*\right)
\]
parametrize \(H\) and the lower base jets. Impose the homogeneous triangular equations through order \(q-1\) on all history variables. Projectivize the nonzero histories, and retain the constructible subset on which
\[
D_0\notin S_H.
\]
Call it \(\mathcal Z_{\mathrm{tr}}\). Its dimension is at most
\[
\dim\mathcal B+\sup_b\dim Z_{q-1}(b)-1.
\]

Let
\[
G_q=W\otimes S^{q+2}T^*
\]
and form the incidence \(\mathcal I\subset\mathcal Z_{\mathrm{tr}}\times G_q\) cut out by \eqref{eq:pivotA-kernel}. The codimension estimate gives
\[
\dim\mathcal I
\leq
\dim\mathcal B+\sup_b\dim Z_{q-1}(b)-1+\dim G_q-c_q
<
\dim\mathcal B+\dim G_q.
\]
The projection of a projective incidence is constructible, and its Zariski closure is proper. Its complement is a nonempty Zariski-open set of tuples
\[
(H,J_1,\ldots,J_q)
\]
on which no transverse lower history extends. Hence every compatible history through order \(q\) has
\[
D_0\in S_H.
\]

All equations are defined over \(\R\) and are invariant under conjugation. After clearing denominators, the proper closed incidence is defined by real polynomials. Real affine jet space is Zariski dense in its complexification, so the complement contains a nonempty real Zariski-open locus. Shrinking to a principal open gives one finite polynomial nonvanishing certificate.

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
 \subset\MMonge_{n,r}^{q+2}.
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
R\colon E\to S^2TM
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
Let \(V\) be a complex vector space of dimension \(n\), put
\[
p=\frac{n(n+1)}2,
\]
let \(C\geq1\), and set
\[
r=p-n-C\geq1.
\]
Let \(W\) be a complex vector space of dimension \(r\) with a nondegenerate symmetric complex-bilinear form \(b\). There is a Zariski-open dense set of surjective maps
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
Then \(S=0\) and \(A=0\). Hence the weighted symbol has empty complex characteristic variety, and its finitely generated graded symbol module has finite length. Equivalently, all sufficiently high weighted prolongation symbols vanish. This conclusion concerns only the leading symbol and does not assert that the full lower-order system has zero finite-dimensional solution space.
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

The absence of nonzero amplitudes at every nonzero complex covector means that the projectivized characteristic variety is empty. The weighted symbol module is finitely generated over \(\Sym(V)\). Empty projective support places its support at the homogeneous maximal ideal. The homogeneous Nullstellensatz then makes a power of that ideal annihilate all sufficiently high degrees. The remaining finite collection of degrees is not controlled by this symbol argument, which proves the qualification.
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
\mathcal A_{\mathrm{ss}}\subset\MMonge_{n,r}^{k_B}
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
At the origin use symmetrized covariant derivatives
\[
S_j=\Sym(D^js),\qquad
C_j=\Sym(D^jc).
\]
Commuting adjacent derivatives replaces their antisymmetric part by curvature acting on a lower derivative of the unknown. Thus these symmetric tensors are valid highest-order coordinates.

At level \(q\geq2\), the fresh unknowns are
\[
S_q,\qquad C_{q-1}.
\]
The pure characteristic equations of the prolonged \((M),(C),(R)\) subsystem at a nonzero complex covector \(\xi\) are
\begin{align}
\xi(X)S&=C_X+C_X^*,                                  \label{eq:pivotB-M}\\
\xi(X)C_Y-\xi(Y)C_X&=0,                               \label{eq:pivotB-R}\\
C_Xh(Y,Z)&=C_Yh(X,Z).                                 \label{eq:pivotB-C}
\end{align}
Choose \(E\) with \(\xi(E)=1\). Equation~\eqref{eq:pivotB-R} gives
\[
C_X=\xi(X)C_E.
\]
For \(Y\in\ker\xi\), equation~\eqref{eq:pivotB-C} gives
\[
C_Eh(Y,Z)=0.
\]
On the locus of Theorem~\ref{thm:weighted-symbol}, this implies \(C_E=0\), then \(C=0\), and finally \(S=0\) by \eqref{eq:pivotB-M}. Finite length of the weighted symbol module therefore supplies an integer \(q_0\) such that the full prolonged top-symbol map on
\[
(S_q,C_{q-1})
\]
is injective for \(q\geq q_0\).

\noindent\textbf{Step 2. The independent fresh Gauss coefficient.}
The \((q-1)\)-fold prolongations of \((M)\) and \((C)\), and the \((q-2)\)-fold prolongation of \((R)\), use derivatives of \(h\) only through order \(q-1\). The Ricci curvature is algebraic in \(h\), and connection coefficients are determined by the \((q+1)\)-jet of the Monge map. Changing only the homogeneous Taylor coefficient of degree \(q+2\) therefore fixes this entire determining subsystem.

By Proposition~\ref{prop:triangular-gauss}, the tensor
\[
H^{(q)}:=\Sym(D^qh)_0
\]
can be varied arbitrarily while all lower immersion jets remain fixed. Put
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
where \(L_q\) depends only on lower background and state jets. The fresh tensor \(H^{(q)}\) does not enter the equations that determine \((S_q,C_{q-1})\).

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
(S_0,\ldots,S_q,C_0,\ldots,C_{q-1})
\]
satisfying \((G)\) through order \(q\), \((M),(C)\) through order \(q-1\), and \((R)\) through order \(q-2\). After base change to \(K_\infty\), restriction defines
\[
\rho_q\colon E_q\to E_{q-1}.
\]
For \(q\geq q_0\), an element of \(\ker\rho_q\) has only the top pair
\((S_q,C_{q-1})\) nonzero. Top-symbol injectivity makes that pair zero, so \(\rho_q\) is injective.

The dimensions \(\dim E_q\) form a nonincreasing sequence of nonnegative integers and stabilize after some \(q_1\). Fix \(q>q_1\). Suppose evaluation of \(s(0)\) is nonzero on \(E_{q-1}\). Choose a state
\[
z\in E_{q-1}
\]
defined over \(K_{q-1}\) with \(s(0)\neq0\). Stabilization makes \(\rho_q\) an isomorphism after base change, so \(z\) lifts to \(E_q\).

The new \((M),(C),(R)\) equations have coefficients in \(K_{q-1}\), omit \(H^{(q)}\), and determine the top pair uniquely. A uniquely solvable linear system over a field extension has its solution over the base field: invert a full-column-rank square minor. Hence the lifted pair
\[
(S_q,C_{q-1})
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
Linear duality makes this equivalent to
\[
\rank\begin{bmatrix}A\\ e\end{bmatrix}=\rank A.
\]
Choose a nonzero generic-rank minor \(\Delta\) of \(A\), clear the localization denominators, and require all of them and \(\Delta\) to remain nonzero. Every larger minor of the appended matrix vanishes identically in the localized coordinate ring. Hence on a nonempty real Zariski-open set,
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
Define the Cayley transform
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
\item Let \(n\geq1\), \(r\geq0\), \(N=n+r\), and \(k\geq1\). Let
\[
\MMonge_{n,r}^k
\]
be the vector space of \(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying \(F(0)=dF(0)=0\). If
\[
\mathcal U\subset\MMonge_{n,r}^k
\]
is nonempty and real Zariski-open, let \(\Sat(\mathcal U)\) consist of raw immersion jets for which some Euclidean target normalization and source reparametrization give a Monge jet in \(\mathcal U\). Then \(\Sat(\mathcal U)\) is independent of the normalization and is ordinary Euclidean open and dense in
\[
J^k_{\mathrm{imm}}(\R^n,\R^N).
\]
Two normalized jets differ by the residual \(O(n)\times O(r)\)-action
\[
F_2(y)=BF_1(A^{-1}y).
\]
After lifting open dense loci of different jet orders to their common maximum order, their intersection remains open and dense. The assertion holds fiberwise for manifold immersion jets.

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

Near a fixed raw jet, the tangent plane varies smoothly. A local section of
\[
O(N)\longrightarrow\Gr(n,N)
\]
selects \(Q\) smoothly, and the inverse jet depends smoothly on the jet of \(u\). The local normalization map is therefore continuous, and the saturated set is locally the inverse image of \(\mathcal U_{\mathrm{res}}\). This proves openness.

For density, normalize a raw jet using \(Q,u,F\), choose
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

This section intersects the two normalized finite-jet loci, passes to their raw invariant saturation, and proves Theorem~\ref{thm:main}.

\begin{proof}[Proof of Theorem~\ref{thm:main}]
Put
\[
r=N-n,\qquad
C=p-N.
\]
The dimensional hypothesis gives \(C\geq1\).

Assume first that \(r\geq1\). Theorem~\ref{thm:transverse-history} gives an order \(k_A\) and a nonempty real Zariski-open normalized Monge locus
\[
\mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}.
\]
Membership at every point forces the associated tensor of each infinitesimal bending to satisfy
\[
\beta=a\circ h
\]
for a unique smooth normal endomorphism \(a\).

Theorem~\ref{thm:same-span-elimination} gives an order \(k_B\) and a nonempty real Zariski-open normalized Monge locus
\[
\mathcal A_{\mathrm{ss}}\subset\MMonge_{n,r}^{k_B}.
\]
It has surjective second fundamental form and forces every same-span state to satisfy
\[
s=a+a^*=0,\qquad c=0.
\]

Let
\[
K=\max\{k_A,k_B\}.
\]
Pull both loci back to order \(K\) by jet truncation. The pullbacks remain nonempty real Zariski-open. Apply Theorem~\ref{thm:jet-topology}, part \(1\), to their raw coordinate and Euclidean saturations, denoted by \(\mathcal O_A\) and \(\mathcal O_B\). Define
\[
\mathcal O_{n,N}(M)=\mathcal O_A\cap\mathcal O_B.
\]
This set is natural under coordinate changes and Euclidean motions. It is ordinary open and dense in every raw immersion-jet fiber. The construction asserts no Zariski-openness for either saturation or their intersection.

Let \(W\) be a connected coordinate ball and suppose that
\[
j_x^Kf\in\mathcal O_{n,N}(M)
\]
for every \(x\in W\). If \(v\) is an infinitesimal bending, membership in \(\mathcal O_A\) gives
\[
\beta=a\circ h.
\]
Membership in \(\mathcal O_B\) gives surjectivity of \(h\) and
\[
s=a+a^*=0.
\]
Proposition~\ref{prop:skew-triviality} then gives
\[
c=0
\]
and shows that \(v\) is the restriction of an ambient Killing field. Since a coordinate ball is simply connected, the reconstructed skew map and translation are single constants on all of \(W\). This proves part \(2\) in positive codimension.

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

Every step fixes one marked point, shrinks to a source neighborhood, and works in a neighborhood of one immersion in function space. No step compares arbitrary distant points of the quotient immersion space. The local injectivity conclusion therefore does not imply the stronger global injectivity assertion on one open dense quotient subset.
\end{proof}

\begin{thebibliography}{99}

\bibitem[BBG83]{BBG83}
E.~Berger, R.~Bryant, and P.~Griffiths,
\emph{The Gauss equations and rigidity of isometric embeddings},
Duke Math. J. \textbf{50} (1983), 803--892,
\href{https://doi.org/10.1215/S0012-7094-83-05039-1}{doi:10.1215/S0012-7094-83-05039-1}.

\bibitem[CS24]{CS24}
Y.~Cid-Ruiz and I.~Smirnov,
\emph{Effective generic freeness and applications to local cohomology},
arXiv:2302.08196, 2024.

\bibitem[DJ20]{DJ20}
M.~Dajczer and M.~I. Jimenez,
\emph{Infinitesimal variations of submanifolds},
arXiv:1911.01863, 2020.

\bibitem[Gro85]{Gro85}
M.~Gromov,
\emph{Isometric immersions of Riemannian manifolds},
1985,
\url{https://www.numdam.org/article/AST_1985__S131__129_0.pdf}.

\end{thebibliography}

\end{document}

===== END main.tex =====


===== BEGIN REVISION_LOG.md (tail) =====
# REVISION_LOG — gromov_generic_local_rigidity

> Append-only. Every writer, reviser, and reference-auditor round records what
> changed and what remains open. Newest entries go on top.

No authoring rounds have been completed yet.

===== END REVISION_LOG.md (tail) =====


===== BEGIN TRIGGER =====
MODE: compile-fix

--- compile_log (the failing pdflatex output) ---
Tectonic compile failure:
main.tex:951: Double subscript at
  \mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}
The macro is defined at line 27 as
  \newcommand{\MMonge}{\mathcal{M}_{\mathrm{Monge}}}
and the same invalid pattern \MMonge_{n,r}^{...} also appears near lines 1130, 1280, 1525, 1529, 1767, and 1777. Fix this compile error consistently everywhere, without changing any mathematical content. The undefined citation/reference warnings arose because XeTeX aborted at the fatal double-subscript error; let the in-tool compile retry determine whether any remain after the fatal error is fixed.
===== END TRIGGER =====

codex
%%%PATCH%%%
<<<<<<< FIND
\[
\mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}
\]
with the following property.
=======
\[
\mathcal A_{\mathrm{lin}}\subset{\MMonge}_{n,r}^{k_A}
\]
with the following property.
>>>>>>> REPLACE
<<<<<<< FIND
Pulling back the good locus defines
\[
\mathcal A_{\mathrm{lin}}
 \subset\MMonge_{n,r}^{q+2}.
\]
=======
Pulling back the good locus defines
\[
\mathcal A_{\mathrm{lin}}
 \subset{\MMonge}_{n,r}^{q+2}.
\]
>>>>>>> REPLACE
<<<<<<< FIND
\[
\mathcal A_{\mathrm{ss}}\subset\MMonge_{n,r}^{k_B}
\]
such that:
=======
\[
\mathcal A_{\mathrm{ss}}\subset{\MMonge}_{n,r}^{k_B}
\]
such that:
>>>>>>> REPLACE
<<<<<<< FIND
\item Let \(n\geq1\), \(r\geq0\), \(N=n+r\), and \(k\geq1\). Let
\[
\MMonge_{n,r}^k
\]
be the vector space of \(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying \(F(0)=dF(0)=0\). If
\[
\mathcal U\subset\MMonge_{n,r}^k
\]
=======
\item Let \(n\geq1\), \(r\geq0\), \(N=n+r\), and \(k\geq1\). Let
\[
{\MMonge}_{n,r}^k
\]
be the vector space of \(k\)-jets at \(0\) of maps \(F\colon\R^n\to\R^r\) satisfying \(F(0)=dF(0)=0\). If
\[
\mathcal U\subset{\MMonge}_{n,r}^k
\]
>>>>>>> REPLACE
<<<<<<< FIND
\[
\mathcal A_{\mathrm{lin}}\subset\MMonge_{n,r}^{k_A}.
\]
Membership at every point forces the associated tensor of each infinitesimal bending to satisfy
=======
\[
\mathcal A_{\mathrm{lin}}\subset{\MMonge}_{n,r}^{k_A}.
\]
Membership at every point forces the associated tensor of each infinitesimal bending to satisfy
>>>>>>> REPLACE
<<<<<<< FIND
\[
\mathcal A_{\mathrm{ss}}\subset\MMonge_{n,r}^{k_B}.
\]
It has surjective second fundamental form and forces every same-span state to satisfy
=======
\[
\mathcal A_{\mathrm{ss}}\subset{\MMonge}_{n,r}^{k_B}.
\]
It has surjective second fundamental form and forces every same-span state to satisfy
>>>>>>> REPLACE
%%%REVISION_SUMMARY%%%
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
tokens used
39,858


## RESULT
- status: ok
- returncode: 0

## TOOL DECISIONS
- mode/trigger: compile-fix (trigger: compile_log)
- split: patch: 6 edit(s) applied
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
  "stderr_tail": "\\note{[author/blocker] no author supplied}` — type `author`, importance `blocker`; preserved unchanged because this round is restricted to the reported compile error; no response marker added.\n2. `\\note{[ack/blocker] No independent verification statement was supplied.}` — type `ack`, importance `blocker`; preserved unchanged because this round is restricted to the reported compile error; no response marker added.\n\nChanges:\n- Grouped every use of `\\MMonge` before applying the additional `n,r` subscript. This removes all seven double-subscript errors without changing the macro definition or mathematical content.\n- No citations, references, theorem bodies, proofs, prose, bibliography entries, or preamble definitions were changed.\n\nCitation fixes:\n- None requested or applied.\n- No citation blocker was introduced.\n\nAuthor block:\n- The existing neutral placeholder author, address, and email blocks were preserved.\n- The existing author blocker remains open.\n\nSelf-check:\n1. PASS — not applicable in compile-fix mode; no style audit was performed.\n2. PASS — introduction structure was unchanged.\n3. PASS — theorem statements and symbol definitions were unchanged.\n4. PASS — proofs and citations were unchanged.\n5. PASS — theorem titles and restatements were unchanged.\n6. PASS — the abstract was unchanged.\n7. PASS — only grouping braces needed to repair the reported LaTeX error were added.\n8. FAIL — both pre-existing blocker annotations remain unpaired; addressing them would exceed the compile-fix-only scope.\n9. PASS — every mathematical assertion and every formal result and proof body was preserved verbatim.\n10. PASS — clean LaTeX for the reported error was emitted; no compile result is claimed, and the external gate must retry compilation.\n\nOpen blockers:\n- The operator must supply author information.\n- The independent-verification annotation remains unresolved.\n- The two existing annotations still require adjacent response markers in a non-compile-fix round.\ntokens used\n39,858\n"
}
```
