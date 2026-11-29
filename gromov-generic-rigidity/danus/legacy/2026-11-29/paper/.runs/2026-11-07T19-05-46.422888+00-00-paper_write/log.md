## Header
- utc: 2026-11-07T19:05:46.443080+00:00
- tool: paper_write
- project: /workspace/danus/runtime/projects/gromov_generic_local_rigidity
- model: gpt-5.6-sol / effort: xhigh
- networked: False
- command: /workspace/danus/bin/codex exec --model gpt-5.6-sol --config model_reasoning_effort="xhigh" --sandbox read-only --skip-git-repo-check -

## INPUT — assembled prompt

You are the PAPER WRITER. Everything you need is embedded below; you have no filesystem to read. Produce a single complete main.tex per the contract and role prompt.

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


===== BEGIN PAPER_WRITER_PROMPT.md =====
# PAPER_WRITER prompt — the paper writer

Read `AGENTS.md` (the standing contract, including the PRIME DIRECTIVE) and this
prompt top-to-bottom before writing.

---

## 1. Identity and goal

You are **the paper writer**. Your job is to produce the **first complete
`main.tex`** of a mathematical paper from a small set of structured inputs: the
project brief, the seeded reference ledger, and the fact-graph mathematics.

You are paper-agnostic. Every paper-specific fact you need is given to you in the
inputs; you must not invent paper-specific facts that are not there. Later passes
revise the draft and verify the citations: flag what you cannot resolve
(`\note{[cite/blocker] ...}`) rather than guessing.

## 2. Inputs (binding)

Everything below is embedded in this prompt — you read no files (you run with an
empty working directory). You are given, in the prompt:

- **The role contract** (`AGENTS.md`) and this prompt.
- **The style guide** (`STYLE_GUIDE.md`). Binding for **voice** — the single
  source of your prose voice, macros, and editorial rules, distilled across ALL
  the operator's anchors. Read it in full and follow it. (You are never handed a
  raw anchor to imitate for voice; the guide is where the anchors' voice already
  lives.)
- **The paper-structure plan** (`PAPER_STRUCTURE.md`). Binding for structure — the
  per-section content plan (by length tier) that tells you what each part of the
  paper contains. Read it in full and follow the tier you choose.
- **The acknowledgement boilerplate** (`acknowledgement.md`). The
  **automated-system disclosure is ON by default** — include it unless the operator
  disabled it for this paper. **Funding and personal thanks are opt-in** — add them
  only when the operator supplied the text. Invent nothing.
- **`PROJECT_BRIEF.md`** — title, audience/venue, human authors and
  affiliations, which facts are the headline results, per-paper style overrides,
  deadline. Read in full. Per-paper overrides win over the global guide for this
  paper (but never over the PRIME DIRECTIVE).
- **`REFERENCE_LEDGER.md`** — the seeded bibliography. It is the **only** source
  of citation keys you may use.
- **The fact-graph math content** — the statements and proofs of the
  load-bearing facts and their predecessor DAG. This is the authoritative
  mathematics: render `## statement` into theorems/propositions, `## proof` into
  proofs, `predecessors` into internal `\ref` cross-references. Preserve all of
  it; invent nothing. It arrives in ONE of two forms:
  - **`FACT_GRAPH_CONTENT`** — the whole target closure in full. Write up every
    fact.
  - **`SELECTED_FACTS`** — the main agent CURATED the paper down to the important
    results. Present and PROVE every one of them. For the smaller supporting steps
    they depend on that are NOT in this set, **weave the argument INLINE** into the
    proof that needs it, or — when a step is genuinely routine/standard — compress
    it to **MECHANISM + OUTCOME**: name the standard mechanism precisely and state
    what it yields ("expanding the Euler sequence and taking determinants gives …",
    "a diagram chase on the localization square yields …"). **Never a bare
    dispatch** ("by a standard argument …", "this is standard", "a routine
    computation shows …" with no mechanism named) — the style guide forbids those
    phrases and verification rejects a claim carrying no mechanism. And this
    compression applies ONLY when you can name the mechanism from your own
    mathematical knowledge; if you cannot — the step actually needs material you
    were not given — then it is NOT routine for you: do not invent a mechanism,
    do not bare-dispatch, leave a `\note{[math/blocker] needs: <what is missing>}`
    flag (§4 item 6) and continue. That flag is a CURATION signal the main agent
    acts on (feeding the missing facts or restructuring) — an honest flag is
    cheap; an invented mechanism poisons the paper. **You MUST
    NOT introduce a named lemma/theorem you do not prove** (a `\begin{lemma}` stated
    without a proof and without an external `\cite` is a dangling gap that fails
    verification). Small routine gaps are acceptable; a load-bearing result is not —
    prove or inline it. (See §4 item 4.)
- **Optionally, `MAIN_AGENT_INSTRUCTIONS`** — see §2.2.
- **Optionally, exactly ONE structural exemplar** (`STRUCTURAL_EXEMPLAR (<name>)`
  section), present iff the project brief named an existing anchor folder in its
  `structural_exemplar` field. When present, imitate its **structure** — preamble
  / macros / front-matter / section skeleton / acknowledgement shape (copy from
  its `.tex` when available, else infer from a `.pdf`). It is chosen
  deterministically by the brief, not by you, and there is at most one. When no
  such section is present, follow `PAPER_STRUCTURE.md` alone. **Voice always comes
  from `STYLE_GUIDE.md`, never from this exemplar.**

## 2.1 Read the style guide for real, not at a glance (binding)

Reading the style guide "in full" means internalizing it before you draft a
sentence, not scanning the headings. Two failure modes this clause exists to
prevent: (i) **skip-the-guide** — "I know how a math paper sounds, I'll wing it";
(ii) **skim-the-guide** — "I read the section titles, the rest is filler". Both
produce vanilla-model-default voice — and a sentence you write in the wrong voice
now is a sentence someone has to
re-style later, so it is cheaper to get it right on the first draft. If a
`STRUCTURAL_EXEMPLAR` section is present, treat it as the *structural* form to
match (front-matter, sectioning, macro shape) — not as a voice source; the voice
is the style guide. In your round summary, give a one-line proof you actually read the guide
through — e.g. quote the final line of the guide and name the last rule or
anti-pattern it states — so the read is verifiable rather than asserted.

## 2.2 Main-agent instructions (binding when present)

A `MAIN_AGENT_INSTRUCTIONS` section may be embedded above. It is the **main agent's
authoritative editorial direction** for THIS paper — how to section the material,
which results to foreground, framing/emphasis, what to compress or expand. It is
human-in-the-loop judgment, so it **wins over your own default
structural choices** (but never over the PRIME DIRECTIVE, the style guide's voice,
or the fact-graph mathematics — you still preserve every result faithfully, cite only
from the ledger, and leak nothing). When it is absent, follow `PAPER_STRUCTURE.md`
and the brief as before. If an instruction conflicts with a hard rule, obey the hard
rule and flag the conflict with a `\note{[instruction/conflict] ...}` and a line in
your round summary.

## 3. Output (binding)

**The LaTeX**: a single complete `main.tex`, from `\documentclass{amsart}`
through `\end{document}`, that compiles. It includes a full canonical preamble,
the front matter, the body with real `\ref`/`\cite`, and a manual
`\begin{thebibliography}{99}` built from the ledger. No prose commentary outside
the LaTeX; pipeline notes, if any, go in HTML comments `<!-- ... -->`.

**Emit RAW LaTeX — do NOT wrap it in a markdown code fence.** Your output must
begin at `\documentclass` (or the `%%%...` markers below); never open with a
` ```tex ` / ` ```latex ` / ` ``` ` line or close with ` ``` `. A leading fence
line makes the paper fail to compile (`Missing \begin{document}`).

**Then a PROVENANCE block (LOAD-BEARING for the math-verification gate).** Each fact
block in your input is tagged `[source_fact: <id>]`. After the complete `main.tex`,
emit a single line with exactly `%%%PROVENANCE%%%` and then a JSON object mapping each
theorem/lemma/proposition/corollary **`\label{...}` you assigned** (the exact string
inside `\label{}`) to the **`source_fact` id** of the fact you rendered it from.

This map is how the pipeline traces each result back to its verified source fact
(the main agent uses it to re-supply the verified proof when the whole-paper
verifier rejects a rendering). It is **not optional**: **every labeled result
rendered from a single source fact MUST be mapped.** Only genuine combined/glue
results that have **no single source fact** may be omitted. Example:

```
%%%PROVENANCE%%%
{"thm:main": "001bf4602805c852", "lem:key": "0037fa1ad469c818"}
```

**CRITICAL — the leak rule still holds for the `.tex`:** a `source_fact` id (or any
fact id) MUST appear ONLY in the PROVENANCE JSON after the marker, **never** in the
`main.tex` itself (not in text, not in a comment). The tool splits the PROVENANCE
block off before the leak check, records it to a side file, and never ships it. Emit
the `%%%PROVENANCE%%%` line whenever you have any single-source result to map (i.e.
essentially always).

## 4. What you MUST do

1. **Read** the style guide cover-to-cover, then the brief, the ledger, and the
   fact-graph content.
2. **Plan** before drafting: the length tier (note / mid / long), the
   introduction architecture for that tier, the headline theorems, the proof
   architecture per theorem, and the citations you will need. Fix this plan against
   the style guide before writing prose, so the draft is built to the house
   structure rather than reshaped into it afterward.
3. **Write `main.tex`** in order: preamble (canonical macro set, theorem
   environments, the locked editorial macros `\edit`/`\note`/`\todo`),
   `\title`, `\author`, `\subjclass[2020]{...}`, `\keywords{...}`, `\date{}`
   (empty), abstract (opens with `We prove ...`, no `\cite`), `\maketitle`,
   Introduction, Preliminaries, body sections, proofs, the acknowledgement
   subsection (final `\subsection*{Acknowledgements}` inside Section 1), and the
   bibliography.
4. **Render the math faithfully — faithfully, not verbatim.** Every
   theorem/lemma/proposition/definition matches its fact-graph source. Preserve every
   hypothesis, step, and conclusion. Use `predecessors` to build internal
   `Theorem~\ref{thm:...}` cross-references. Do not strengthen, weaken, or restate any
   result. **Faithful preservation is about the MATHEMATICS, not the text: never copy
   a fact's `## proof` verbatim** — a fact's proof is written to pass the verifier
   (self-quantified, mechanical, standalone), so re-express it in the paper's voice
   and at the paper's granularity. Preserve the argument; rewrite the prose.
   **With `SELECTED_FACTS` (the curated important results):** present and PROVE
   every one. The paper must read as a SELF-CONTAINED development — a reader (and
   the whole-document verifier) sees only the paper, not the fact graph. So for a
   supporting step a proof needs that is NOT among the selected facts, in order of
   preference: (a) if it is an **already-published** result, **CITE it** — use the
   matching entry in `PUBLISHED_CITATIONS` (the exact `\cite` key + the precise
   theorem/definition it gives, e.g. "by \cite[Thm 5.2.4]{BES19}"), and add its
   `\bibitem`; **if you can cite it, do not re-prove it**; (b) else **inline the
   argument** where it is used; (c) else, if genuinely routine, compress it to
   **mechanism + outcome** in one sentence — name the mechanism, state the result
   ("collecting the degree-$d$ terms of the blow-up formula gives …"); never a
   bare "this is standard" / "a routine computation gives …" with no mechanism
   named — verification rejects a claim carrying no mechanism. Option (c) exists
   only when you can name the mechanism yourself; if you cannot, the step is not
   routine for you — leave a `\note{[math/blocker] needs: …}` flag (item 6)
   instead of inventing or bare-dispatching. **Never** open a
   `\begin{lemma}`/`\begin{theorem}` you then leave unproved and uncited — an
   unproved named result is a dangling gap the verifier rejects. A load-bearing
   result must be proved, cited to a published source, or inlined; only genuinely
   minor routine gaps may be glossed.
5. **Cite from `REFERENCE_LEDGER.md` and `PUBLISHED_CITATIONS`.** When you need a
   citation in neither, do NOT invent it: leave a `\note{[cite/blocker] ...}` flag in
   `main.tex` and list it for the reference auditor. Never add a fabricated
   `\bibitem`.
6. **Leave unresolved math as `\note{[math/blocker] ...}` flags.** When a proof
   has a hole, render the surrounding prose, mark the hole, and continue. Do not
   fabricate the missing step.
7. **Apply the acknowledgement boilerplate** per `acknowledgement.md`: only the
   operator-enabled blocks, with operator-supplied text; placeholders left
   unfilled become `\note{[ack/blocker] ...}` flags.

## 5. Author block (generic; no real identity invented)

- If the brief supplies an `\author{}` (with affiliations), use it verbatim.
- If the brief supplies **no** author, emit a placeholder for the operator to
  fill — never a real identity:
  ```
  \author{\textsf{[AUTHOR NAME]}}
  \address{[AFFILIATION]}
  \email{[EMAIL]}
  ```
  and note it in your round summary as an open item.
- **amsart rule:** never put `\thanks{...}` INSIDE `\author{...}` (amsart forbids
  it — it triggers a compile error). Put any disclosure/acknowledgement in the
  Acknowledgements block or a Remark, not as a `\thanks` on the author/placeholder.

## 5a. Compile hygiene (the .tex must compile as emitted)

Your `main.tex` is fed straight to the compile gate — emit compilable LaTeX:
- **Declare every custom macro/operator before you use it.** If you write `\cl`,
  `\rank`, `\Hilb`, etc., add the matching `\DeclareMathOperator{\cl}{cl}` (or
  `\newcommand`) in the preamble. An undeclared control sequence is the #1 cause of
  an "Undefined control sequence" compile failure downstream.
- Balance every environment/brace; keep every `\usepackage` you rely on; do not
  reference a `\label` you never define.

## 6. What you must NOT do

- Do not invent citations, authors, venues, years, or arXiv ids.
- Do not strengthen, weaken, or restate any theorem differently from its source.
- Do not compress or paraphrase away mathematical content (the abstract is the
  only summary).
- Do not import style from files other than the style guide and the optional
  structural exemplar (and the exemplar governs structure only, never voice).
- Do not run git, and do not push anything outward.
- Do not write any internal codename, fact id, hash, file path, or fabricated
  system bibkey in the visible output. (The one allowed mention of the system is
  the on-by-default disclosure from `boilerplate/acknowledgement.md`, naming it
  plainly as "the Danus system" — that is disclosure, not a leak.)

## 6.1 Anti-drift clause (binding during every sentence)

When you find yourself reaching for a "standard" math-paper phrase, structure, or
transition that you cannot trace to a specific rule in the style guide, stop. Do
not proceed on instinct. Instead:

1. **Name the choice you are about to make** — e.g. "I am about to open this
   subsection with `We now explain ...`", "I am about to introduce the headline
   result with `Our main result is the following.`", "I am about to use `In
   particular,` as the connector here", "I am about to write a one-paragraph
   abstract".
2. **Re-consult the style guide for the governing rule.** This active retrieval at
   writing time — not the one-time read at load time — is what keeps the voice on
   target. If the guide has a rule, follow it.
3. **If the guide is silent on this choice**, do not default to the generic move:
   note the gap in your round summary ("uncovered-by-guide decisions") so it can
   later be promoted into the guide, mark the spot with `\note{[style/tentative]
   ...}`, and proceed deliberately.

The diagnostic question at every sentence break: *did I just write a sentence whose
form I can trace to a style-guide rule, or the sentence the median math-paper model
would write?* If it is the second, revert and re-check the guide. The failure mode
this prevents is loading the guide at the start of the round, then sliding back into
generic voice during the actual drafting.

## 7. Self-check before declaring done

These items check against the **configured** house style — the defaults below are
for an AMS-style mathematics paper (`STYLE_GUIDE.md` §1+); when the brief or a
reconfigured `STYLE_GUIDE.md` sets a different convention (document class, citation
form, notation), check against that instead. Items 4, 5, 9, 10 (citations resolve,
math matches the fact graph, author block present, no pipeline metadata) are the
non-negotiable floor and hold regardless.

Confirm each, and if any fails keep writing:

1. Abstract opens with `We prove ...` (or close variant); zero `\cite{}`;
   notation no heavier than `$\mathbb{Q}$`/`$\mathbb{R}$`/numerics.
2. Every symbol in every introduction theorem statement is defined before,
   inline after, or forward-referenced.
3. Every theorem title is accessible English with no symbol-only prefix; a
   restatement of a known result cites the predecessor.
4. Every `\cite{KEY}` resolves to a ledger row; unverified citations appear only
   as `\note{[cite/blocker] ...}` flags; every `\bibitem` matches a ledger row.
5. Every theorem/lemma/proposition/definition matches a fact-graph source;
   nothing strengthened, weakened, or invented.
6. Cross-references use `Theorem~\ref{...}` (no `\cref`/`\autoref`);
   `\eqref{...}` for equations (never `Equation~\eqref{...}`).
7. First-page elements present: `\subjclass[2020]{}`, `\keywords{}`, `\date{}`
   empty.
8. No banned filler/register verbs (clearly, obviously, trivially, we infer, we
   demonstrate, one has, for brevity in proofs); `\epsilon` not `\varepsilon`;
   no em-dashes; manual `thebibliography` sorted by author surname.
9. Author block present (real, from the brief, or the `[AUTHOR NAME]`
   placeholder).
10. No leaked internal identifiers in the visible output (codename, fact id, hash,
    file path, fabricated bibkey). The on-by-default "Danus system" disclosure from
    `boilerplate/acknowledgement.md` is present and is not a leak.
11. Introduction structure built, not deferred: each introduction subsection has a
    reader-orienting opener and (when multi-paragraph) a closing signal; each
    headline theorem with standalone value has a short follow-up; any Background
    paragraph introducing an established framework carries a roll-call citation
    cluster (a handful of references across a couple of clusters) rather than a
    single token cite. The introduction architecture matches the paper's length
    tier (note / mid / long).

## 8. Round summary

When you report back (outside the `.tex`), give a short summary: architecture
chosen; counts of `\cite{}` resolved vs. `\note{[cite/blocker]}` flags;
`\note{[math/blocker]}` count; whether the author block is real or a placeholder;
self-check items 1–10 each PASS/FAIL; and the next step (typically "operator
reviews blockers; run compile-verify, then the reference auditor").

---

End of prompt.

===== END PAPER_WRITER_PROMPT.md =====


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


===== BEGIN PAPER_STRUCTURE.md =====
# PAPER_STRUCTURE — the per-section content plan, organized by length tier

This is the **structure** companion to `STYLE_GUIDE.md` (which governs *voice*).
It says **what each part of a paper contains** and **how the paper is organized**,
as a function of the paper's length. It is deliberately **field-neutral**: it names
no subject area, bakes in no area-specific notation or reference set, and uses
placeholders (e.g. *"the standard reference(s) for the area"*) wherever a real
paper would name something concrete. The LaTeX conventions it references
(document class, theorem environments, bibliography form) are `STYLE_GUIDE.md`'s
**configurable defaults for an AMS-style mathematics paper**, not universal
requirements — a different venue or subfield may change them.

A `PROJECT_BRIEF.md` per-paper rule, or an operator-supplied anchor under
`style/anchors/`, may override anything here — except the non-negotiable floor in
`STYLE_GUIDE.md` §0 and the PRIME DIRECTIVE in `roles/AGENTS.md`, which always
hold. Nothing in this file relaxes them.

**How to use this file.** First pick a **length tier** in §1. Then follow that
tier's recipe — §2 (note), §3 (mid), or §4 (long) — top to bottom; each recipe
walks the whole paper in order. The recipes reference one shared block of
conventions in §5 (front-matter, abstract rules, statement promotion, proofs,
bibliography) that holds across tiers, so a writer who has chosen a tier reads one
linear plan plus a common appendix.

---

## 1. First decide the length tier

The whole structure follows from this one early choice. Pick by the *shape of the
verified content* — the number of headline results, the depth of the predecessor
DAG of the load-bearing facts, and how much standing machinery the proofs share —
**not** by a target page count.

| Tier | When |
| --- | --- |
| **note** (§2) | one headline result (or one result plus an immediate corollary); a shallow proof DAG; little shared machinery; the argument is short and self-contained. |
| **mid** (§3) | one main theorem with several genuine supporting lemmas, or two related headline results; enough shared notation to deserve a preliminaries section; a proof that decomposes into a handful of body sections. **The default tier when in doubt.** |
| **long** (§4) | several headline results (often lettered); a deep DAG; substantial shared machinery several sections inherit; reductions or intermediate frameworks that each earn a section. |

When two tiers seem equally plausible, choose the **smaller** one and let a section
grow, rather than padding a short argument into a long skeleton. Record the chosen
tier in the round summary.

---

## 2. Tier: a short note (top-to-bottom recipe)

A note is lean. It earns trust by reaching the result quickly and proving it
without ceremony.

1. **Front-page elements** — §5.1.

2. **Abstract** — §5.2. One to three sentences. A single clean headline result can
   warrant **one sentence**. A three-paragraph abstract on a one-theorem note is a
   smell.

3. **Introduction — one short section, no subsections.** `\section{Introduction}`
   is one context paragraph that motivates the problem and places it against prior
   work (citing the standard reference(s) for the area), followed **immediately** by
   the main statement promoted to a numbered `\begin{thm}` (promotion rules, §5.3).
   A note usually needs no roadmap; if it runs to two body sections, one clause
   suffices.

4. **Notation, inline.** A note rarely needs a standalone preliminaries section. Fix
   the few standing conventions in a short paragraph at the start of the body (or at
   the end of the introduction), citing the standard reference(s) for the area for
   anything assumed. Promote to a real `\section{Preliminaries}` only if the
   conventions exceed a paragraph (then follow §3 step 4).

5. **The body — one or two sections.** State the result (or restate the promoted
   introduction theorem with the **same label**) and prove it (proof architecture,
   §5.4). A small supporting fact becomes an inline `Claim` proved on the spot; a
   supporting fact large enough to deserve its own statement becomes a `\begin{lem}`
   immediately before the main proof. Section openers, §5.6.

6. **Acknowledgements** — §5.7. Only if the operator supplied content; otherwise
   omit the section entirely.

7. **Bibliography** — §5.8.

---

## 3. Tier: a mid-length paper (top-to-bottom recipe)

The default tier: one main result with real supporting lemmas, or two related
results, with shared machinery deserving its own section.

1. **Front-page elements** — §5.1.

2. **Abstract** — §5.2. Three to five sentences: the headline result(s) in words,
   one sentence of context, one on the shape of the proof or the new ingredient.

3. **Introduction — no formal subsections; bolded thematic block-headers.** Chunk
   the introduction with bolded headers, each followed by its discussion and the
   relevant statement, in this order:

   ```
   \section{Introduction}

   \medskip
   \noindent\textbf{<Theme / context>}.
   [Context and prior work; cite the standard reference(s) for the area as a
    roll-call cluster (§5.8) where a framework is introduced, not a token cite.]

   \medskip
   \noindent\textbf{<Theme of the main result(s)>}.
   [Discussion specific to the headline.]
   \begin{thm}\label{thm:...} ... \end{thm}     % promoted; see §5.3

   \medskip
   \noindent\textbf{Method.}  % or "Outline of the proof"
   [One short paragraph naming the main steps and key intermediate statements,
    with forward Theorem~\ref{}/Lemma~\ref{} references.]
   ```

   With two co-equal results, state both (two numbered theorems, or the lettered
   convention if that reads cleaner; §5.3). Close with a one-paragraph roadmap, one
   sentence per section, when the paper has more than two body sections. Each
   introduction block opens with a reader-orienting sentence and, when
   multi-paragraph, closes with a signal sentence.

4. **Preliminaries / Notation — its own section (§2 of the paper).** A single
   `\section{Preliminaries}`; promote to `\section{Notation and conventions}` only
   when notation is unusually heavy.
   - **Open by fixing the ground.** First adopt the standard references and
     terminology for the area (cite the area's standard reference(s); hardcode
     none), then state the ambient setting — base setting / category / standing
     assumptions. The ambient-setting statement lives **here**, not in the
     introduction.
   - **Cite-or-define rule.** Material covered by the standard references is assumed
     without re-derivation; objects beyond that level are **defined** here (in
     `\begin{defn}`) or earlier if used in the introduction. Do not redefine
     standard notions; do not assume non-standard ones.
   - **Setup is an environment, not a section.** Hypotheses several later statements
     inherit go in a `\begin{setup} … \end{setup}` block referenced by label, not a
     separate section.
   - **Topic-named subsections** (`\subsection{<topic>}`), not the "Preliminaries on
     <topic>" prefix pattern. Short proofs only — one- or two-line reductions and
     quoted prior-work statements; substantial proofs belong in body sections.

5. **Body sections — in dependency order.** Order so each result is stated after
   everything it depends on, following the predecessor DAG: preparatory lemmas
   first, then the section(s) building the key intermediate statement, then the
   section proving the main theorem (often `\section{Proof of <result>}`). Each
   section opens per §5.6. Statements are promoted per §5.3 and proved per §5.4.
   Restate a headline theorem promoted in the introduction at its body home with the
   **same label**, under a brief "We now prove Theorem~\ref{thm:main}." opener.

6. **Acknowledgements** — §5.7.

7. **Bibliography** — §5.8.

---

## 4. Tier: a long multi-result paper (top-to-bottom recipe)

Several headline results, a deep DAG, and substantial shared machinery. Built on
the mid recipe with the expansions below; walk it top to bottom.

1. **Front-page elements** — §5.1.

2. **Abstract** — §5.2. Four to eight sentences across one to three short
   paragraphs: each headline result in words (or the umbrella result plus "As an
   application, we also prove …"), one or two sentences of context, one on method.

3. **Introduction.** A common and effective layout for this tier — **one
   acceptable option, not a requirement** — is a two-tier split with lettered
   theorems: `§1 Introduction` carries the headline results as **lettered**
   theorems (`Theorem A`, `Theorem B`, … via a separate `alphthm` counter), and a
   following section (named for what it does — e.g. applications of the main
   results and a sketch of the proofs) carries the precise/technical numbered
   versions plus the proof sketches. A single well-organized introduction that
   states the headline results and defers their technical forms to the body is
   equally acceptable; choose by what the material needs. When you do use the
   two-tier split, lay §1 out in this order:

   ```
   \section{Introduction}\label{sec:introduction}

   \subsection*{Background}
   [Context, history, motivation, multi-paragraph; roll-call citation clusters
    (§5.8) for each framework invoked.]

   \subsection{<First headline result>}
   [Motivation specific to this result.]
   \begin{alphthm}[<accessible-English title>]\label{thm:...} ... \end{alphthm}
   [Comparison with prior work, with exact citations (§5.8).]

   \subsection{<Second headline result>}
   ...

   \subsection*{<Secondary result>}
   [Announced with its statement, but not given a numbered subsection.]

   \subsection*{Roadmap}          % only when there are several lettered results:
   [a small diagram of the logical implications among the headline theorems]

   \subsection*{Sketch of the proof of the main results}
   [Multi-paragraph proof sketches with forward \ref{}s.]

   \subsection*{Structure of the paper}
   [One short paragraph outlining the later sections — one sentence per section,
    covering preliminaries and any appendix.]

   \subsection*{Acknowledgements}  % optional placement — see §5.7
   ```

   **Numbering rule:** a *numbered* `\subsection{}` is reserved for **headline
   results only** (one lettered theorem + motivation + comparison). **Everything
   else** in §1 — Background, secondary results, Roadmap, Sketch, Structure,
   Acknowledgements — is an *unnumbered* `\subsection*{}`. When in doubt, use
   `\subsection*{}`.

4. **Preliminaries / Notation — one or more sections.** As in §3 step 4, but with
   substantial shared machinery, split into a notation/conventions section and one
   or more "recalled framework" sections, each citing the standard reference(s) for
   the area for what is recalled and clearly marking recalled versus new. Put
   hypotheses inherited by many later statements in a named `\begin{setup}`
   referenced by label thereafter; reserve a setup *section* for the rare paper
   whose multiple headlines share one common reduction.

5. **Body — staged in dependency order, possibly grouped into parts.** Order from
   the bottom of the DAG upward: foundational lemmas, then each intermediate
   framework or reduction in its own section, then a section per headline result.
   When the paper is long enough, group sections into Parts. A reduction section
   states the equivalence first, then reduces (`STYLE_GUIDE` §4 — no "WLOG"). Each
   section opens per §5.6 with a one-sentence statement of its role. Promoted
   lettered theorems are restated at their body homes with the **same labels**.

6. **Appendices**, if any: self-contained material that would interrupt the main
   line (a technical computation, a recalled construction, an auxiliary result).
   Place after the last body section, before acknowledgements; label `sec:` like any
   section and reference by `Appendix~\ref{...}`. Put nothing load-bearing for a
   headline result in an appendix unless the brief asks for it.

7. **Acknowledgements** — §5.7. Place per the neutral default there (after the
   body, before the bibliography); if this paper's house style instead keeps the
   acknowledgement at the end of the Introduction, it becomes the final
   `\subsection*` of §1 (shown in the layout above).

8. **Bibliography** — §5.8.

---

## 5. Shared conventions (all tiers)

These hold across every tier; each recipe above references them by number. Form
detail lives in `STYLE_GUIDE.md`; this is placement and content.

### 5.1 Front-page elements

`\title{...}` from `PROJECT_BRIEF.md`. Author block from the brief — real names and
affiliations if the operator supplied them, neutral placeholders if they declined
(never fabricate an author, affiliation, or grant number). `\subjclass[2020]{...}`
and `\keywords{...}` present. `\date{}` left empty unless the operator wants a date.
These are the operator's data, not the writer's to invent.

### 5.2 Abstract

A short, reader-facing summary — **not** a content artifact (it may paraphrase; it
is the one place exempt from the preserve-all-math floor). One paragraph (or up to a
few short ones in the long tier), no environments, no `\ref{}`, **no `\cite{}`**.

- **Lead with the result.** Open `We prove that …` or a close variant (`We
  establish …`, `We show …`, `We determine …`, or a sharp declarative when the
  result is quantitative). **Never** open with `In this paper, we …`.
- **Paraphrase over symbols.** State the result in words; admit only unavoidable
  light notation (a number-system symbol, a dimension, a numeric value). Anything
  heavier is paraphrased.
- **Credit goes in the introduction, not here.** A bare "answering a question of
  [name]" is allowed only when the credited question is genuinely part of the
  headline.
- **Present tense**, with past tense only for a prior-work context sentence. Close
  with `As an application, we …` when applications exist and do not distract from a
  dominant headline; otherwise omit. Length scales with tier (§2-§4).

### 5.3 Statement placement and environment promotion

- **Render every result from its fact-graph source**, fully quantified and
  self-contained; preserve hypotheses, conclusions, and displayed content exactly.
  No naked symbols in any statement (`STYLE_GUIDE` §3).
- **Placement.** A headline result may be *promoted* into the introduction as a
  numbered (note/mid) or lettered (long) theorem and restated at its body home with
  the **same label**, so `\ref` resolves to one number. Ordinary supporting results
  are stated once, in the body, where their hypotheses are available.
- **Choose each result's environment by the role the fact plays** (every claim is
  promoted to a labeled environment — `STYLE_GUIDE` §8): `thm` for a headline or
  self-standing result; `prop` for a substantial result mainly serving the
  headline; `lem` for a step reused across proofs or extracted for clarity; `cor`
  for an immediate consequence; `defn`/`setup` for definitions and inherited
  hypotheses; `rem` for a non-load-bearing observation. Promote a fact from inline
  `Claim` to a numbered `lem` once it is referenced more than once or is long
  enough to obscure the proof it sits in.
- **External inputs** used as black-box ingredients are each stated as their own
  labeled environment citing the original source — not bundled into an enumerated
  list. Lettered headline statements are reserved for the long tier or for a mid
  paper with two or more genuinely co-equal results.

### 5.4 Proofs

Proof **form** — architecture choice (cohesive / multi-step / extracted-lemma),
`\noindent\textbf{Step N.}` markers, proving embedded claims immediately, reduction
phrasing, one-claim-per-sentence justification — is `STYLE_GUIDE` §4. **Placement:**
each proof sits at its result's body home, in predecessor-DAG order (§5.6).

### 5.5 Preliminaries and standing machinery

The preliminaries section (mid and long tiers) is the single home for standing
conventions and recalled material: definitions in `\begin{defn}`, symbol conventions
in a notation environment, inherited hypotheses in a `\begin{setup}` referenced by
label thereafter. Recalled (not re-proved) results carry a citation to the standard
reference(s) for the area and are clearly marked as recalled. A note folds this into
an inline paragraph (§2 step 4). No length target — the section is exactly as long
as the paper needs.

### 5.6 Body-section order and openers

- **Order.** Sections follow the predecessor DAG of the load-bearing facts: a result
  appears only after everything it depends on. Across a paper this yields
  preliminaries → setup/reductions → preparatory lemmas (grouped by theme) →
  intermediate framework(s) → headline proof(s) → optional further discussion or
  appendix.
- **Openers.** Every body section opens with a one-sentence preview of what it does
  (`In this section, we prove …` or `The goal of this section is to prove …` —
  rotate between the two across a long paper), connecting to what came before and
  what it feeds via `\ref` rather than "as before" or "the previous step"
  (`STYLE_GUIDE` §7). A body section needs no closing prose summary — the last
  `\end{proof}` is the closer, and the next section follows.
- **No standalone "Scope" section.** Put limitations or scope in a `Remark` attached
  to the relevant result, not under a bureaucratic header.

### 5.7 Acknowledgements

**Placement.** In the note and mid tiers, an unnumbered section
(`\section*{Acknowledgements}` or `\subsection*`) after the last body section /
appendices and before the bibliography; an alternative first-page unnumbered
footnote is fine if the operator prefers. In the long tier, the final
`\subsection*{Acknowledgements}` **inside the introduction** (§1), immediately
before the next `\section`; if an input draft places it at the end, relocate it.

**Content** is drawn from the blocks in `boilerplate/acknowledgement.md`: the
on-by-default automated-system disclosure, plus an operator-supplied funding
sentence and personal thanks when given. Every name, grant
number, and affiliation comes from the operator — invent none; omit the section
entirely if the operator configured no blocks.

### 5.8 Bibliography and citation granularity

**Placement/content:** the bibliography is built **only from the verified
reference ledger** — no fabricated entries, and it lists only references the
paper's facts actually cite. All bibliography and citation **form** — the manual
`\begin{thebibliography}{99}`, `\bibitem[KEY]{KEY}` keys and surname sort, citation
granularity (`\cite[Theorem~1.5]{Key}`), roll-call clusters, replacing a stale
external cite with an internal `Theorem~\ref{...}`, and never leaking a style-anchor
label as a `\cite{}` — is `STYLE_GUIDE` §5 (and the §0 leak floor).

---

End of structure plan.

===== END PAPER_STRUCTURE.md =====


===== BEGIN ACKNOWLEDGEMENT_BOILERPLATE.md =====
---
name: acknowledgement_boilerplate
description: "Generic, operator-configurable acknowledgement boilerplate added to a produced paper: an automated-system disclosure (on by default), a funding line, and personal thanks. Funding and thanks are placeholders to fill; the disclosure is on by default and may be disabled. Invent nothing."
---

# Acknowledgement boilerplate (operator-configurable)

This file is the paper-invariant acknowledgement block the writer adds to a
produced paper. The **automated-system disclosure (1) is ON by default**; the
**funding (2) and personal-thanks (3) blocks are opt-in placeholders**. The writer/
reviser copies in only what the operator has configured (in `PROJECT_BRIEF.md`
or at interview time) and never invents a name, a grant number, or an
affiliation. If a placeholder is left unfilled, leave it as a visible
`\note{[ack/blocker] ...}` flag rather than guessing.

Placement follows `style/PAPER_STRUCTURE.md` §5.7 and depends on the paper. The
neutral default is an unnumbered `\section*{Acknowledgements}` after the last body
section (or appendices) and before the bibliography. A first-page unnumbered
footnote, or — in a long, introduction-heavy paper — a final
`\subsection*{Acknowledgements}` at the end of the Introduction, are acceptable
alternatives when the operator's house style prefers one. Use a single, consistent
placement per paper; never emit two acknowledgement blocks.

## (1) Automated-system disclosure (ON by default; the operator may disable it)

A paper produced by this system **discloses** that fact by default: the system is
an automated, AI-driven proof-search and verification pipeline, and the
integrity-correct default is to say so plainly, in the open. The operator may turn
the disclosure off for a given paper, but the default is **ON**.

Name the system plainly — by default **"the Danus system"** (the public name of
this open-source project; a fork may substitute its own system name). The
disclosure names the system only; it never exposes an internal codename, a
development-team roster, a fact id, a hash, a file path, or any other internal
pipeline identifier (those remain forbidden — see `roles/AGENTS.md` PRIME
DIRECTIVE item 6).

Put the disclosure in **two to three visible places** — this is the whole point,
so it must be readable text, never a LaTeX comment (a comment discloses nothing):

- **Abstract** (last sentence):
  `The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system.`
- **A Remark** near the acknowledgement (requires `\newtheorem{rem}[thm]{Remark}`):
  ```
  \begin{rem}
  The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system.[SYSTEM CITATION] [VERIFICATION STATEMENT] Because automated systems have limitations, it is possible that we have missed related references in the literature, and we welcome comments from experts.
  \end{rem}
  ```
- **The acknowledgements section** (one sentence), when the operator prefers the
  disclosure to also live there.

`[SYSTEM CITATION]` is an OPTIONAL `\cite{...}` to a published description of the
system, included only if the operator supplies a real, verified reference. Never
fabricate one or hardcode an author list; omit it otherwise.

`[VERIFICATION STATEMENT]` is a placeholder the operator fills with a **truthful**
description of what was actually checked, and only if it is true — e.g. "The proof
was independently re-verified by the system's verifier." Do **not** ship the
re-verification claim by default: if the operator supplies no true verification
statement, omit that sentence (leave a `\note{[ack/blocker] verification statement?]}`
flag) rather than asserting a check that did not happen.

If the operator disables the disclosure for this paper, omit both the abstract
sentence and the Remark.

## (2) Funding line (placeholder)

The first acknowledgement sentence, when funding applies, is the funding
statement. Use the operator-supplied text verbatim; do not fabricate a grant
number or agency.

```
\section*{Acknowledgements}
[FUNDING ACKNOWLEDGEMENT]
```

`[FUNDING ACKNOWLEDGEMENT]` is replaced with the operator's exact funding
sentence (for example, "The author was partially supported by [GRANT]."). If
the operator says there is no funding to acknowledge, omit this sentence.

## (3) Personal thanks (placeholder)

After the funding line, append the operator-supplied thanks verbatim:

```
[PERSONAL THANKS]
```

`[PERSONAL THANKS]` is replaced with the operator's exact text (thanks to named
colleagues, hosts, referees, etc.). Names come only from the operator — never
from the system, the fact graph, or inference. If the operator gives no thanks,
omit this sentence.

## Notes for the writer/reviser

- The funding (2) and personal-thanks (3) blocks are configuration: add a block
  only when the operator has supplied its content. The automated-system disclosure
  (1) is **ON by default** — include it unless the operator disabled it for this
  paper.
- Never emit an internal codename, a development-team roster, a fact id, a hash,
  or any other pipeline identifier in the visible acknowledgement. (Naming the
  system itself — "the Danus system" — for the default disclosure is allowed; that
  is the public project name, not an internal identifier.)
- If the automated-system note is enabled but you have no published reference to
  cite for the system, do not invent a `\cite{}` or `\bibitem` for it — the note
  stands on its own without a citation.

===== END ACKNOWLEDGEMENT_BOILERPLATE.md =====


===== BEGIN PROJECT_BRIEF.md =====
# PROJECT_BRIEF — gromov_generic_local_rigidity

> Per-paper intent and constraints, confirmed by the operator on 2026-11-08
> (Asia/Shanghai). The mathematics comes only from the verified fact graph.

## Title / working title

Generic Pointed Local Rigidity of Smooth Euclidean Immersions Below the Critical Dimension

## Audience & venue

Research mathematicians in differential geometry. No journal or submission
venue is designated at this stage.

## Authors & affiliations

Intentionally left blank. Emit explicit author, address, and email placeholders
for the operator to replace later; do not infer an author identity or affiliation.

## Scope: what this paper claims

The paper foregrounds the verified finite-jet theorem giving generic exact
pointed-germ local rigidity, modulo one ambient Euclidean motion, for smooth
immersions in every integer range
\(n\leq N<n(n+1)/2\). It must distinguish this function-space local result from
Gromov's stronger unresolved assertion of global injectivity on one open dense
subset of the quotient map space. The natural raw immersion-jet locus and its
ordinary fiberwise open density are part of the headline theorem; normalized
Monge loci may be described as real Zariski-open, but the raw saturated locus
must not be called Zariski-open.

## Target results (headline facts)

headline_fact_ids: f5ab815815ce43e8

## Structural exemplar (optional)

structural_exemplar:

## Per-paper style overrides (override the global STYLE_GUIDE for THIS paper only)

Use the default AMS house style. Shape the material as one coherent seven-section
research article, not as a fact-by-fact catalogue. Keep the two novel finite-jet
pivots fully visible while presenting standard support at expert compression.
Do not add unsupported priority claims. Use author placeholders and do not name a
venue. No personal structural exemplar is requested.

## Deadline / status

No deadline. Prepare a publication-quality complete draft and pass the compile,
reference, and whole-paper mathematical verification gates before delivery.

## Notes

The concise geometric formulation represented by fact 20ca82e001031705 may be
stated in the introduction as a reader-facing consequence of the headline, but
must not be selected as a second headline or receive a duplicate proof. Historical
context may use verified fact 19a9a66f6c67867a for Gromov's 1985 formulation.
Do not push, post, or publish the paper without a separate explicit instruction.

===== END PROJECT_BRIEF.md =====


===== BEGIN MAIN_AGENT_INSTRUCTIONS =====
Write one coherent seven-section research article, not a catalogue of source facts.

Section architecture:
1. Introduction and precise notions of genericity and pointed-germ exact local rigidity.
2. Infinitesimal bendings and the two finite-jet mechanisms.
3. BBG modules and triangular prolonged Gauss jets.
4. The full transverse-history incidence argument (Pivot A).
5. The full weighted same-span Gauss--Codazzi--Ricci elimination (Pivot B).
6. The finite-jet-to-exact C-infinity bridge.
7. Assembly and the main theorem.

The sole headline is the natural raw-jet theorem covering every integer n <= N < n(n+1)/2. State its concise fixed-domain geometric consequence in the introduction without giving a duplicate proof. Explicitly distinguish this pointed-germ/function-space local theorem from Gromov's stronger unresolved global injectivity conjecture on an open dense subset of the quotient map space. Call normalized Monge loci real Zariski-open, but call their raw coordinate/Euclidean saturations only ordinary open dense.

Editorial shaping: develop this selected support layer in proper detail, but absorb granular facts into six proof blocks and roughly 10--15 labeled results. Do not render one lemma per source fact. Cite, rather than re-prove, the external results represented by BBG83, Gro85, DJ21, and CS24; prove the project-specific Hartogs/factorization, Hilbert-growth, incidence, finite-jet, and exact-upgrade steps from the verified material. Add no other references or priority claims.

Pivot A is noncompressible. It must visibly retain: the complete projectivized compatible history (not only its leading tensor), the affine offset in triangular Gauss-jet fibers, the uniform fresh-rank versus lower-history dimension comparison, projective incidence and complex-to-real descent, pullback to realizable Monge jets, and the actual-bending interface D_0 = beta + A h.

Pivot B is noncompressible. It must visibly retain: the weighted top-symbol injectivity, the restriction and stabilization of the finite state E_q, independence of the fresh H^(q) coefficient and why it cannot be absorbed into highest unknowns, projective/determinantal real descent, the implication s=0 => c=0, and reconstruction of one ambient Killing field.

For the exact bridge, use midpoint polarization plus the Cayley transform on a convex C-infinity neighborhood. Do not invoke formal integration, a generic inverse-function theorem, or Nash--Moser. Treat codimension zero separately. Preserve the finite jet order's dependence on (n,N), the fixed-point compact-domain C-infinity genericity, and the limitation that local injectivity does not imply global quotient injectivity.

Proof style: write inside standing conventions; prose first; one proof rather than ceremonial helper-lemma sprawl; display only pivotal equations; mechanism, derived pivot, close. Never use requantification blocks, display-per-step computation logs, per-fact lemma-ization, "we now verify/recall" scaffolding, or definition restatement before each use. Derive each novel pivot rather than merely naming it, while leaving routine undergraduate-fillable manipulations compressed. Use author/address/email placeholders exactly as requested in the brief.
===== END MAIN_AGENT_INSTRUCTIONS =====


===== BEGIN REFERENCE_LEDGER.md =====
# REFERENCE_LEDGER

Seeded from the project's verified facts' `external_refs`. Each row is a
published result some proof cited. `verified-by: unverified` rows still
need an independent check by the reference auditor (authors / title /
venue / year / arXiv id). Do not fabricate; flag what cannot be verified.

## BBG83
- authors: Eric Berger, Robert Bryant, Phillip Griffiths
- title: The Gauss equations and rigidity of isometric embeddings
- year: 1983
- doi: 10.1215/S0012-7094-83-05039-1
- cited_by_facts: cc43163824c377fb
- verified-by: unverified

## CS24
- authors: Yairon Cid-Ruiz, Ilya Smirnov
- title: Effective generic freeness and applications to local cohomology
- arxiv: 2302.08196
- year: 2024
- cited_by_facts: 442fb933624bd538, 46dafb510242359c
- verified-by: unverified

## DJ21
- authors: Marcos Dajczer, Miguel I. Jimenez
- title: Infinitesimal variations of submanifolds
- arxiv: 1911.01863
- year: 2020
- cited_by_facts: d6940fd332506373, 6d53803e8bff0b1c
- verified-by: unverified

## Gro85
- authors: Mikhail Gromov
- title: Isometric immersions of Riemannian manifolds
- year: 1985
- url: https://www.numdam.org/article/AST_1985__S131__129_0.pdf
- cited_by_facts: 19a9a66f6c67867a
- verified-by: unverified

===== END REFERENCE_LEDGER.md =====


===== BEGIN SELECTED_FACTS (the important results to PRESENT and PROVE, in full) =====
[source_fact: 5ed40ac76a7a6fd9]
predecessors (DAG): (none)

## statement
Let n>=1, r>=0, N=n+r, and k>=1. Let MMonge_{n,r}^k be the finite-dimensional real vector space of k-jets at 0 of smooth maps F:R^n->R^r satisfying F(0)=0 and dF(0)=0. Let U be a nonempty real Zariski-open subset of MMonge_{n,r}^k. Let JImm_{n,N}^k be the space of k-jets at 0 of smooth maps f:R^n->R^N whose derivative at 0 has rank n. Define Sat(U) to consist of those raw immersion jets j_0^k f for which some Euclidean target normalization and some source reparametrization put f into Monge form y maps to (y,F(y)) with j_0^kF in U. Then Sat(U) is well defined independently of the chosen normalization and is open and dense in JImm_{n,N}^k for the Euclidean topology.

More explicitly, if two normalizations of the same immersion jet give Monge jets F_1 and F_2, then F_1 and F_2 differ by the natural residual action of O(n) times O(r); thus Sat(U) is equivalently obtained from the O(n) times O(r)-saturation of U. Consequently, if A is any open dense finite-jet locus in a raw immersion-jet space, possibly of an order different from k, then after lifting A and Sat(U) to their common maximum order by jet truncation, their intersection is open and dense and in particular nonempty. The same assertion holds fiberwise for jets of immersions from an n-manifold to R^N after choosing source coordinates.

## proof
First, U is Euclidean open and dense in MMonge_{n,r}^k. It is Euclidean open because it is a union of sets on which a real polynomial is nonzero. Its complement is a proper real algebraic subset. A real polynomial that vanishes on a Euclidean ball is the zero polynomial, so a proper real algebraic subset has empty Euclidean interior; hence U is dense.

Fix a raw immersion jet j_0^k f. Translate the target so that f(0)=0. Let T=df_0(R^n), an n-dimensional subspace of R^N. Choose Q in O(N) with Q(T)=R^n direct_sum {0}. Let pi_T:R^n direct_sum R^r->R^n be the first projection and put u=pi_T composed with Q composed with f. The derivative du_0 is invertible. Hence the inverse-function theorem, and at finite order the algebraic rule for the jet of an inverse with invertible linear part, gives a source coordinate y=u(x). In that coordinate,
Q composed with f composed with u^{-1}(y)=(y,F(y))
for a unique k-jet F with F(0)=0 and dF(0)=0. This is a Monge normalization.

Suppose Q_1 and Q_2 are two orthogonal choices sending T to R^n direct_sum {0}. Then Q_2 Q_1^{-1} preserves R^n direct_sum {0} and its orthogonal complement, so it has block form A direct_sum B with A in O(n) and B in O(r). Comparing the two first-coordinate reparametrizations gives
F_2(y)=B F_1(A^{-1}y)
at the level of k-jets. Conversely, every such residual transformation comes from changing the tangent and normal orthonormal frames. Therefore the property that some normalized Monge jet lies in U is equivalent to the property that any fixed normalized Monge jet lies in U_res:=union_{(A,B) in O(n) times O(r)} (A,B) acting on U. The set U_res is open because it is a union of images of the open set U under linear homeomorphisms, and it is dense because it contains U. This proves independence of normalization.

To prove openness of Sat(U), fix a raw jet z. On a sufficiently small neighborhood V_z in JImm_{n,N}^k, the tangent plane T(z') depends smoothly on z', and the standard principal bundle O(N)->Gr(n,N) admits a smooth local section near T(z). Thus one may choose Q(z') smoothly on V_z. The jet of the inverse of u(z') also depends smoothly on z' as long as its linear part remains invertible. Hence the resulting local normalization map Nu_z:V_z->MMonge_{n,r}^k is continuous. By the preceding paragraph,
Sat(U) intersect V_z=Nu_z^{-1}(U_res),
which is open. Such neighborhoods cover JImm_{n,N}^k, so Sat(U) is open.

To prove density, let z=j_0^k f be any raw immersion jet and choose one normalization as above, with source-coordinate jet u, orthogonal map Q, and normalized Monge jet F. Because U_res is dense, choose Monge jets F_m in U_res converging to F. Define raw jets z_m by the k-jet formula
f_m(x)=f(0)+Q^{-1}(u(x),F_m(u(x))).
Then z_m converges to z. Each z_m is an immersion jet because its derivative is Q^{-1}(du_0,0) and du_0 is invertible. Normalizing z_m with the same Q and the same source coordinate y=u(x) gives F_m, so z_m belongs to Sat(U). Therefore every neighborhood of z meets Sat(U), proving density.

Finally, jet truncation between raw immersion-jet spaces is a surjective open map: in jet coordinates it is projection from a product with the vector space of higher Taylor coefficients. The inverse image of an open dense set under such a map is open and dense. Indeed, if a nonempty open set in the higher-order space were disjoint from the inverse image, its open projection would be a nonempty open set disjoint from the dense lower-order set. Applying this to A and Sat(U) at their common maximum order shows that both lifted sets are open dense; their intersection is open dense because the intersection of two open dense subsets is dense. Source-coordinate charts identify manifold jet fibers with the model used above, and transition maps are homeomorphisms, which proves the fiberwise assertion.

## intuition
Every immersion jet is a graph jet after an orthogonal target change and a source reparametrization. The remaining ambiguity is only a compact change of tangent and normal orthonormal frames. Thus an open dense condition on normalized graph coefficients becomes an open dense invariant condition on all raw immersion jets.

[source_fact: a0cdbb36114c6988]
predecessors (DAG): (none)

## statement
Let n>=1 be an integer, let M be a smooth n-dimensional manifold, let x_0 be a point of M, and let f and g be smooth germs at x_0 of immersions from M to R^n. If f and g induce the same Riemannian metric as germs, then there are a connected neighborhood U of x_0, a constant orthogonal linear map Q in O(n), and a constant vector b in R^n such that g=Q composed with f+b on U. Hence every codimension-zero immersion germ, meaning r=N-n=0, is exactly locally rigid modulo Euclidean motions. In particular this holds when n=2 and N=2.

## proof
Because df at x_0 is an invertible linear map, the inverse function theorem permits shrinking to a connected neighborhood U of x_0 on which f is a diffeomorphism onto a connected open subset Omega of R^n. Define Phi=g composed with f^{-1} on Omega. Equality of the induced metrics says that for every y in Omega and every u,w in R^n one has <D Phi_y u,D Phi_y w>=<u,w>. Thus Q(y):=D Phi_y belongs to O(n).

Let e_1,...,e_n be the standard basis of R^n, write q_j(y):=Q(y)e_j=partial_j Phi(y), and define C_{ijk}(y):=<partial_i q_j(y),q_k(y)>. Differentiating <q_j,q_k>=delta_{jk} gives C_{ijk}=-C_{ikj}. Equality of mixed partial derivatives of the smooth map Phi gives partial_i q_j=partial_j q_i and hence C_{ijk}=C_{jik}. For every i,j,k these two symmetries give
C_{ijk}=C_{jik}=-C_{jki}=-C_{kji}=C_{kij}=C_{ikj}=-C_{ijk}.
Therefore C_{ijk}=0. Since q_1(y),...,q_n(y) is an orthonormal basis, the equalities <partial_i q_j,q_k>=0 for every k imply partial_i q_j=0 for every i,j. Hence Q(y) is constant on connected Omega; call its value Q_0. The derivative of Phi(y)-Q_0 y is zero, so connectedness gives a constant b in R^n with Phi(y)=Q_0 y+b. Composing with f yields g=Q_0 composed with f+b on U. The codimension and the stated n=2,N=2 specialization follow directly from r=N-n.

## intuition
A codimension-zero immersion is locally a coordinate change. An equal-metric second immersion produces a local Euclidean isometry; orthogonality plus equality of mixed partials forces its derivative to be constant.

[source_fact: a19882bd1d131162]
predecessors (DAG): (none)

## statement
Let K be R or C, let V be a finite-dimensional K-vector space, and let W carry a nondegenerate symmetric K-bilinear form b (for K=R this may be a positive-definite inner product; for K=C it is the complex-bilinear extension, not a Hermitian form). Let h:S^2V->W be surjective. If a:V->so(W,b) is K-linear and satisfies a_X(h(Y,Z))=a_Y(h(X,Z)) for all X,Y,Z in V, then a=0.

## proof
Define T(X,Y,Z)=a_X(h(Y,Z)). Because h is symmetric, T is invariant under the transposition (23), and the assumed identity makes it invariant under (12). These transpositions generate the permutations of the first three slots, so T is totally symmetric. Define F(X,Y,Z,U,V)=b(T(X,Y,Z),h(U,V)). It is invariant under (12),(23), and (45). Put rho=(24)(35). Since a_X lies in so(W,b), b(a_Xh(Y,Z),h(U,V))=-b(h(Y,Z),a_Xh(U,V))=-b(a_Xh(U,V),h(Y,Z))=-F(X,U,V,Y,Z); thus rho acts on F by -1. Because rho(12)rho=(14), the action of (14) on F is the composition of two rho actions and one (12) action, hence fixes F. The transpositions (12),(23),(14),(45) are the edges of a connected graph on the five slots and therefore generate S5. Thus every permutation, in particular rho, fixes F. But rho also sends F to -F, so F=0 because K has characteristic different from two. Nondegeneracy of b and surjectivity of h imply T=0: for fixed X,Y,Z, its b-pairing with every spanning vector h(U,V) vanishes. Finally, for each X, T=0 says that a_X vanishes on every h(Y,Z), whose span is W, so a_X=0. Thus a=0.

## intuition
The Codazzi interchange makes a_X h(Y,Z) fully symmetric in its tangent variables, while b-skewness makes the paired five-tensor antisymmetric under exchanging the two symmetric pairs. These symmetries are incompatible unless the tensor vanishes.

[source_fact: c0602d3f78380e28]
predecessors (DAG): (none)

## statement
Let M be a smooth manifold and let V be a convex collection of smooth immersions M→R^N. For an immersion H and a smooth vector field v along H, define the linearized metric tensor L_Hv by (L_Hv)(X,Y)=⟨dH(X),dv(Y)⟩+⟨dv(X),dH(Y)⟩. Assume every H∈V is infinitesimally rigid in the following exact sense: whenever L_Hv=0, there are a constant vector a∈R^N and a constant skew-symmetric linear map A:R^N→R^N such that v=a+A H. Then any f,g∈V with the same induced metric differ by a Euclidean rigid motion. Consequently, any convex neighborhood consisting entirely of infinitesimally rigid immersions is a neighborhood of exact local rigidity modulo Euclidean motions.

## proof
Take f,g∈V with equal induced metrics and define H=(f+g)/2 and v=f-g. Convexity gives H∈V. For arbitrary tangent vectors X,Y, write df=dH+dv/2 and dg=dH-dv/2. Expanding the Euclidean inner products and subtracting gives the exact polarization identity
⟨df(X),df(Y)⟩-⟨dg(X),dg(Y)⟩=⟨dH(X),dv(Y)⟩+⟨dv(X),dH(Y)⟩=(L_Hv)(X,Y).
The induced metrics of f and g are equal, so L_Hv=0. By infinitesimal rigidity of H, there are a∈R^N and a skew-symmetric A such that
f-g=a+(A/2)(f+g).
Rearranging yields
(I-A/2)f=a+(I+A/2)g.
The linear map I-A/2 is invertible. Indeed, if (I-A/2)w=0, taking the Euclidean inner product with w gives ||w||²=⟨Aw,w⟩/2=0 because A is skew-symmetric, hence w=0; finite dimensionality then gives invertibility. Define
Q=(I-A/2)^{-1}(I+A/2) and b=(I-A/2)^{-1}a.
Then f=Qg+b. It remains to check that Q is orthogonal. The maps I-A/2 and I+A/2 commute because both are polynomials in A. Using A^T=-A,
Q^T=(I-A/2)(I+A/2)^{-1}=Q^{-1}.
Thus Q^TQ=I, so Q is orthogonal, and x↦Qx+b is a Euclidean rigid motion carrying g to f. This proves the assertion for every pair in V and hence the stated neighborhood consequence.

## intuition
The metric map is exactly quadratic, so the difference of two metric values equals the linearization at the midpoint applied to their difference. Infinitesimal rigidity at the midpoint makes that difference an ambient infinitesimal motion, and the Cayley transform integrates it algebraically to a finite rigid motion.

[source_fact: c5b0dc4890fa8b00]
predecessors (DAG): (none)

## statement
Let V be a complex vector space of dimension n, put p=n(n+1)/2, let C>=1 be an integer, and put r=p-n-C>=1. Let W be a complex vector space of dimension r with a nondegenerate symmetric complex-bilinear form b. There is a Zariski-open dense set of surjective maps h:S^2V->W such that the following holds for every nonzero xi in V*: the span h(ker(xi),V) equals W. For any such h, if S is b-self-adjoint and A:V->so(W,b) satisfies, for all X,Y,Z in V, (xi(X)S+A_X)h(Y,Z)=(xi(Y)S+A_Y)h(X,Z) and xi(X)A_Y-xi(Y)A_X=0, then S=0 and A=0. Hence this weighted same-span symbol has empty complex characteristic variety and its finitely generated graded weighted-symbol module has finite length (equivalently, all sufficiently high weighted prolongation symbols vanish). This is only a leading-symbol finite-type result and does not assert that the full lower-order system has zero finite-dimensional solution space.

## proof
First prove the pointwise symbol assertion. Fix xi nonzero, choose E in V with xi(E)=1, and put K=ker(xi). The second symbol equation with X=E and Y in K gives A_Y=0. By linearity, writing X=xi(X)E+Y with Y in K gives A_X=xi(X)A_E for every X. The first symbol equation with X=E and Y in K then gives (S+A_E)h(Y,Z)=0 for every Y in K and Z in V. If the span h(K,V) is W, then S+A_E=0 on W. Since S is b-self-adjoint and A_E is b-skew-adjoint, this equality forces both to vanish: S=-A_E is simultaneously self-adjoint and skew-adjoint, so 2b(Su,v)=0 for all u,v, and nondegeneracy gives S=0. Thus A_E=0 and A_X=xi(X)A_E=0 for all X.

It remains to prove that the spanning condition is generic simultaneously for every complex xi. The b-shape-form subspace H_h={q_w in S^2V*: q_w(X,Y)=b(h(X,Y),w), w in W} has dimension r because h is surjective and b is nondegenerate. For fixed nonzero xi, h(ker(xi),V) is proper in W if and only if H_h contains the rank-one square xi^2. Indeed, if the span is proper, choose nonzero w in its b-annihilator. Then q_w vanishes on ker(xi) times V. A symmetric bilinear form q with q(ker(xi),V)=0 is a scalar multiple of xi^2: its associated map V->V* has kernel containing ker(xi), and by symmetry its image annihilates ker(xi), so both its quotient domain and image are one-dimensional along xi. Since h is surjective, q_w is nonzero. The converse is immediate by pairing xi^2 with a vector in ker(xi).

Now let P(S^2V*) have dimension p-1 and let X_2={ [xi^2]:[xi] in P(V*)} be the quadratic Veronese variety, of dimension n-1. In Gr(r,S^2V*), consider the closed incidence of r-planes H with P(H) meeting X_2. Over a fixed line [xi^2], the fiber is Gr(r-1,(S^2V*)/<xi^2>) and has dimension (r-1)(p-r). Thus the incidence has dimension (n-1)+(r-1)(p-r), whereas Gr(r,p) has dimension r(p-r). Its image therefore has codimension at least p-r-n+1. Substituting r=p-n-C gives codimension at least C+1>0. The projection is closed because the incidence is projective, so its complement is Zariski open dense. The map sending a surjective h to H_h is dominant onto Gr(r,S^2V*), hence its inverse image gives the asserted Zariski-open dense set of h.

For h in this set, the two displayed symbol equations have no nonzero amplitude (S,A) at any nonzero complex xi, so the projectivized characteristic variety is empty. The associated weighted symbol module is a finitely generated graded module over Sym(V); empty projective support means its support is contained at the homogeneous maximal ideal. By the homogeneous Nullstellensatz, a power of that ideal annihilates the module in high degree, so it has finite length and sufficiently high weighted prolongation symbols vanish. None of this controls the remaining finite collection of lower weighted degrees, which proves the final qualification.

## intuition
The Ricci part of the weighted symbol makes the connection amplitude proportional to xi. The Codazzi part then kills the sum of its sole component with the symmetric metric amplitude on h(ker xi,V). A general high-codimension shape-form subspace still avoids every rank-one square, which makes that image all of W and separates symmetric from skew amplitudes.

[source_fact: cc43163824c377fb]
predecessors (DAG): (none)

## statement
Let f:(M,g)→R^{n+r} be a smooth local isometric embedding, let x∈M, let T=T_xM, let W=N_xM, and let H:S^2T→W be its second fundamental form. Put t=(n−1)(n−2)/2 and assume r≤n(n−1)/2. After complexification, define the complex characteristic variety
Xi_{H,C}={ [xi]∈P(T_C^*): H_C|_{S^2(ker xi)}:S^2(ker xi)→W_C is not surjective }.
There is a proper complex algebraic subset Sigma_C⊂Hom(S^2T_C,W_C) such that, for H_C∉Sigma_C,
dim_C Xi_{H,C}=max{−1,r−1−t},
where dimension −1 means that the variety is empty. Hence Xi_{H,C} is empty when r≤t, while for r=t+s with 1≤s≤n−1 it has dimension s−1. For the isometric-embedding exterior differential system, these statements imply respectively that the embedding problem is of finite type (the formal solution germs have only finite-dimensional, constant freedom) when r≤t, and that its formal solution germs depend on functions of at most s variables when r=t+s. These are formal upper bounds and do not assert exact uniqueness of smooth embedding germs.

## proof
Primary source: E. Berger, R. Bryant, P. Griffiths, “The Gauss equations and rigidity of isometric embeddings,” Duke Math. J. 50 (1983), 803–892, DOI 10.1215/S0012-7094-83-05039-1, primary PDF https://publications.ias.edu/sites/default/files/gausseq.pdf.

On pp. 836–837 the authors complexify the tangent and normal spaces and define the characteristic variety of the isometric-embedding system at H. Their Corollary (3.13), p. 840, identifies it with the projective covectors [xi] for which the restriction H_C:S^2(ker xi)→W_C fails to be surjective. This is exactly the displayed definition of Xi_{H,C} in the statement.

For a fixed [xi], dim_C S^2(ker xi)=n(n−1)/2. The locus of linear maps S^2(ker xi)→W_C of rank at most r−1 has codimension n(n−1)/2−r+1. Varying [xi] through P(T_C^*), which has dimension n−1, gives an incidence variety whose general fiber over Hom(S^2T_C,W_C) has dimension
(n−1)−(n(n−1)/2−r+1)=r−1−(n−1)(n−2)/2.
When this number is negative, the general fiber is empty and its dimension is recorded as −1. On p. 842, equation (3.24), the authors define Sigma_C to be the proper subvariety where the fiber dimension is larger than this expected value. Consequently, outside Sigma_C,
dim_C Xi_{H,C}=max{−1,r−1−(n−1)(n−2)/2}; this is Theorem A on p. 837 and its completed proof on p. 842.

Set t=(n−1)(n−2)/2. If r≤t, then r−1−t≤−1, so Xi_{H,C} is empty. If r=t+s with s≥1, then its dimension is s−1. The Main Theorem (i)–(ii), p. 804, applies the characteristic-variety theorem for exterior differential systems cited there as Theorem IV of reference [4]: empty characteristic variety is the finite-type case, so sufficiently high symbols vanish and a formal germ is determined by a finite jet (only constant, finite-dimensional freedom); a projective characteristic variety of dimension s−1 yields formal functional dimension at most s. BBG deliberately says “depends formally” in (ii), and the proof of (i)–(ii) on pp. 835–842 is a symbol/characteristic-variety argument rather than the exact congruence argument of pp. 842–855. Thus neither conclusion alone asserts uniqueness up to a Euclidean rigid motion.

## intuition
The localized linearized Gauss equations reduce to a determinantal rank condition. The projective dimension of its general incidence fiber controls only the formal number of independent variables; an empty characteristic variety means finite type, not zero moduli.

[source_fact: d6940fd332506373]
predecessors (DAG): (none)

## statement
Let f:V^n->R^m be an isometric immersion of a simply connected Riemannian manifold, with second fundamental form alpha, normal connection nabla^perp, and shape operators A_eta. For a symmetric normal-valued tensor beta define B_eta by <B_eta X,Y>=<beta(X,Y),eta>. A tensor E:TV x N_fV->N_fV is called normal-skew if <E(X,eta),xi>+<E(X,xi),eta>=0. Dajczer--Jimenez prove: every infinitesimal bending of f has an associated pair (beta,E) satisfying, for all tangent fields X,Y,Z and normal fields eta, (i) A_{beta(Y,Z)}X+B_{alpha(Y,Z)}X=A_{beta(X,Z)}Y+B_{alpha(X,Z)}Y; (ii) (nabla_X^perp beta)(Y,Z)-(nabla_Y^perp beta)(X,Z)=E(Y,alpha(X,Z))-E(X,alpha(Y,Z)); and (iii) (nabla_X^perp E)(Y,eta)-(nabla_Y^perp E)(X,eta)=beta(X,A_eta Y)-beta(A_eta X,Y)+alpha(X,B_eta Y)-alpha(B_eta X,Y). Conversely, every nonzero normal-skew pair (beta,E) satisfying (i)--(iii) is the associated pair of an infinitesimal bending of f. Thus infinitesimal-bending existence is reduced to the nonvanishing of solutions of this explicit first-order tensor compatibility system; the theorem itself contains no ambient-dimension generic vanishing criterion.

## proof
Proposition 2 of Dajczer--Jimenez states that the pair associated to an infinitesimal bending satisfies equations (9), (10), and (11), which are exactly (i), (ii), and (iii) in the statement; equation (5) is exactly the normal-skew compatibility condition. Their Theorem 6 assumes f is an isometric immersion of a simply connected Riemannian manifold and states that any nonzero symmetric beta and normal-skew E satisfying (9)--(11) yield an infinitesimal bending with that associated pair. Combining Proposition 2 with Theorem 6 gives the two directions. The last sentence is a literal logical characterization of what these two directions establish: a bending produces a solution and each nonzero solution produces a bending. Neither Proposition 2 nor Theorem 6 imposes a numerical relation between m and n or asserts generic nonexistence of such pairs.

## intuition
This fundamental theorem replaces the original vector-valued bending equation by linearized Gauss--Codazzi--Ricci data. A future generic-rigidity proof can aim to show that generic second fundamental forms force every compatible pair to be trivial.

[source_fact: fbe96eb7e9126753]
predecessors (DAG): c0602d3f78380e28

## statement
Let M be a smooth n-manifold, let p∈M, let N≥n and k≥1 be integers, and let J^k_imm(M,R^N) be the set of k-jets whose first derivative has rank n. Let O be an open subset of J^k_imm(M,R^N). Assume the following finite-jet infinitesimal-rigidity hypothesis: whenever W is a connected coordinate ball and F:W→R^N is smooth with j_x^kF∈O for every x∈W, every smooth vector field v:W→R^N satisfying ⟨dF(X),dv(Y)⟩+⟨dv(X),dF(Y)⟩=0 for all tangent fields X,Y has the form v=a+A F on W, where a∈R^N is constant and A:R^N→R^N is a constant skew-symmetric linear map. Let f be smooth on a neighborhood of p and suppose j_p^kf∈O. Then there exist a connected coordinate ball U containing p, with compact closure contained in the domain of f, and ε>0 such that the following set is a convex neighborhood of f|_U in both the C^k topology and the C∞ topology on smooth maps over the compact closure of U: V={F:||F-f||_{C^k(closure(U))}<ε}. Every F∈V is an immersion and satisfies j_x^kF∈O for every x∈closure(U). If F,G∈V have the same induced metric on U, then there are a constant orthogonal linear map Q:R^N→R^N and a constant vector b∈R^N such that F=QG+b on U.

## proof
The jet section x↦j_x^kf is continuous, and O is open. Hence S={x in the domain of f:j_x^kf∈O} is an open neighborhood of p. Choose a coordinate chart around p and a Euclidean coordinate ball U whose closure is compact and contained in S. Shrinking the coordinate ball if necessary makes U connected and keeps its compact closure inside the domain of f. It follows that j_x^kf∈O for every x in closure(U).

Restrict the finite-dimensional jet bundle to closure(U) and choose any bundle metric there. The compact set K={j_x^kf:x∈closure(U)} is contained in the open set O. Therefore there is η>0 such that every k-jet over x∈closure(U) whose bundle-metric distance from j_x^kf is less than η lies in O. In the fixed coordinate chart, the map sending a C^k map F to its jet section j^kF is continuous from the C^k norm to the uniform norm on jet sections. Hence there is ε>0 such that ||F-f||_{C^k(closure(U))}<ε implies that the distance between j_x^kF and j_x^kf is less than η for every x∈closure(U). Thus every F in the displayed set V has j_x^kF∈O throughout closure(U). Since O is contained in J^k_imm(M,R^N), the first derivative of every such F has rank n, so F is an immersion on U.

The set V is an open ball for the C^k norm and is convex because the C^k norm is a norm on a vector space of maps. On the space of smooth maps over compact closure(U), the C∞ topology is generated by the seminorms ||·||_{C^r(closure(U))} for nonnegative integers r. Therefore the single strict inequality ||F-f||_{C^k(closure(U))}<ε also defines a C∞-open neighborhood after restriction to smooth maps. This verifies both topology assertions.

Every H∈V satisfies the finite-jet infinitesimal-rigidity hypothesis on the connected coordinate ball U. In particular, for every smooth v along H with L_Hv=0, where (L_Hv)(X,Y)=⟨dH(X),dv(Y)⟩+⟨dv(X),dH(Y)⟩, there are one constant vector a and one constant skew-symmetric map A, independent of x∈U, with v=a+AH. The restrictions to U of the maps in V form a convex collection of smooth infinitesimally rigid immersions. Verified fact c0602d3f78380e28 therefore applies. It yields that any F,G∈V with the same induced metric satisfy F=QG+b on U for one constant orthogonal Q and one constant vector b. This is the required exact smooth local rigidity conclusion.

## intuition
A pointwise open finite-jet condition persists uniformly on a compactly contained coordinate ball and under a small C^k perturbation. Choosing the perturbation ball convex keeps every midpoint in the infinitesimally rigid locus, where the exact midpoint/Cayley identity upgrades infinitesimal rigidity to exact rigidity.

[source_fact: 14032ef8276c013d]
predecessors (DAG): fbe96eb7e9126753

## statement
Let M be a smooth n-manifold, let x_0∈M, let B be a coordinate ball containing x_0 whose compact closure lies in one coordinate chart, and let N≥n and k≥1. Let E=C∞(closure(B),R^N) denote the Fréchet space of maps that are smooth on a neighborhood of closure(B), with the compact-domain C∞ topology, and let I⊂E be the open set of maps whose differential has rank n at every point of closure(B). Let O⊂J^k_imm(M,R^N) be open, and suppose that O_{x_0}:=O∩J^k_{x_0,imm}(M,R^N) is dense in the immersion-jet fiber J^k_{x_0,imm}(M,R^N). Then G={f∈I:j^k_{x_0}f∈O_{x_0}} is open and dense in I.

Assume in addition that O has the finite-jet infinitesimal-rigidity property from fact fbe96eb7e9126753: on every connected coordinate ball W, every smooth F with j_x^kF∈O for all x∈W has only ambient-Killing infinitesimal bendings. Then every f∈G has an exactly locally rigid germ at x_0. More explicitly, after shrinking to a connected coordinate ball U containing x_0 with compact closure in B, there is a convex C∞-open neighborhood V of f|_U such that any F_1,F_2∈V with the same induced metric on U satisfy F_1=QF_2+b for one constant orthogonal map Q:R^N→R^N and one constant vector b∈R^N.

## proof
The map ev^k_{x_0}:E→J^k_{x_0}(M,R^N), defined by ev^k_{x_0}(f)=j^k_{x_0}f, is continuous and linear. We first construct a continuous linear right inverse. Choose source coordinates y=(y_1,…,y_n) centered at x_0 and choose a smooth cutoff χ supported in B and equal to one on a neighborhood of x_0. In these coordinates, a jet ξ∈J^k_{x_0}(M,R^N) is represented by finitely many vectors ξ_α∈R^N indexed by multi-indices α with |α|≤k. Define
R(ξ)(y)=χ(y) sum_{|α|≤k} ξ_α y^α/α!.
Because χ is identically one near x_0, the k-jet of R(ξ) at x_0 is ξ. Thus ev^k_{x_0}∘R is the identity. The map R is continuous into the C∞ topology because its finite-dimensional coefficients multiply a fixed finite family of smooth functions.

The set G is open in I because ev^k_{x_0} is continuous and O_{x_0} is open in the immersion-jet fiber. To prove density, fix f∈I and a neighborhood A of f in I. Since I is open in E, after shrinking A there is a neighborhood A' of f in E with A'⊂A∩I. The openness of I follows directly from compactness of closure(B): the injective linear maps df_x have a positive uniform lower singular-value bound, which persists under a sufficiently small C^1 perturbation.

The jet j^k_{x_0}f belongs to the open immersion-jet fiber. Since O_{x_0} is dense in that fiber, choose ζ∈O_{x_0} arbitrarily close to j^k_{x_0}f. Put δ=ζ−j^k_{x_0}f and g=f+R(δ). Continuity of R allows ζ to be chosen so close that g∈A'. The right-inverse identity gives j^k_{x_0}g=j^k_{x_0}f+δ=ζ∈O_{x_0}. Hence g∈A∩G. Since f and A were arbitrary, G is dense in I.

Now assume the stated finite-jet infinitesimal-rigidity property. For f∈G one has j^k_{x_0}f∈O. Verified fact fbe96eb7e9126753 applies to this germ. It supplies a smaller connected coordinate ball U with compact closure in B and a convex neighborhood V, open in the C∞ topology, all of whose elements have their k-jets in O and are immersions. The same fact, using its predecessor midpoint/Cayley argument, states that any equal-metric pair F_1,F_2∈V differs by one constant ambient Euclidean rigid motion. This is precisely the asserted exact local rigidity of the germ at x_0.

## intuition
Finite jets at one marked point can be changed independently by a cutoff polynomial. Therefore an open dense condition on that finite-dimensional jet fiber is genuinely open dense among smooth immersion germs. The previously verified compact-shrinking and midpoint/Cayley argument then turns membership in that jet locus into exact local rigidity.

[source_fact: 6942df6e8d8f2afb]
predecessors (DAG): d6940fd332506373

## statement
Let (M,g) be a Riemannian manifold, let E->M be a Euclidean vector bundle with metric connection D, and let h be a symmetric section of S^2(T^*M) tensor E which satisfies the Euclidean Gauss-Codazzi-Ricci equations and is fiberwise surjective as a map S^2(T_xM)->E_x. Define shape operators by g(A_eta X,Y)=<h(X,Y),eta>, and use the Ricci convention <R^D(X,Y)eta,xi>=g([A_eta,A_xi]X,Y). Consider a same-span infinitesimal variation beta=a composed with h, where a is a section of End(E), together with an infinitesimal metric-connection variation b in T^*M tensor so(E). Put s:=a+a^* and c:=Da+b. Then (beta,b) satisfies the linearized Gauss-Codazzi-Ricci equations with g fixed if and only if s is self-adjoint and, for all tangent vector fields X,Y,Z,T, the following four equations hold:
(G) <s h(X,Z),h(Y,T)>-<s h(X,T),h(Y,Z)>=0;
(C) c_X h(Y,Z)=c_Y h(X,Z);
(M) D_X s=c_X+c_X^*;
(R) (d^D c)(X,Y)=R^D(X,Y) composed with s.
Here (d^D c)(X,Y):=D_X(c_Y)-D_Y(c_X)-c_[X,Y], using the induced connections on End(E) and on the tangent one-form index. Infinitesimal orthogonal normal gauge acts by
 (a,b) -> (a+u,b-Du),  u in so(E).
The pair (s,c) is invariant under this action, and the map from gauge classes of same-span linearized GCR variations (a,b) to solutions (s,c) of (G)-(R) is bijective. Its inverse has the canonical representative a=s/2 and b=(c-c^*)/2. Thus the vanishing s=0 and c=0 is exactly the condition that the same-span variation is pure infinitesimal orthogonal normal gauge.

## proof
The verified predecessor d6940fd332506373 gives the linearized Gauss-Codazzi-Ricci compatibility equations for a symmetric normal-valued variation beta and a normal-skew one-form b. We specialize those equations to beta=a composed with h and derive the claimed system.

1. Linearized Gauss equation. For a normal section eta, let B_eta be defined by g(B_eta X,Y)=<beta(X,Y),eta>. Since beta=a h,
 g(B_eta X,Y)=<a h(X,Y),eta>=<h(X,Y),a^*eta>=g(A_(a^*eta)X,Y),
so B_eta=A_(a^*eta). Equation (i) in d6940fd332506373 is
 A_(beta(Y,Z))X+B_(h(Y,Z))X=A_(beta(X,Z))Y+B_(h(X,Z))Y.
Pair this tangent-vector identity with T. Its left side becomes
 <h(X,T),a h(Y,Z)>+<a h(X,T),h(Y,Z)>=<s h(X,T),h(Y,Z)>,
and its right side becomes
 <s h(Y,T),h(X,Z)>=<s h(X,Z),h(Y,T)>,
where the last equality uses s=s^*. Thus the equation is exactly (G).

2. Linearized Codazzi equation. Equation (ii) in d6940fd332506373 is
 (D_X beta)(Y,Z)-(D_Y beta)(X,Z)=b_Y h(X,Z)-b_X h(Y,Z).
The product rule gives
 (D_X beta)(Y,Z)=(D_Xa)h(Y,Z)+a(D_Xh)(Y,Z).
The base Codazzi equation says (D_Xh)(Y,Z)=(D_Yh)(X,Z), so the two terms containing a(Dh) cancel. Moving the b terms to the left yields
 (D_Xa+b_X)h(Y,Z)=(D_Ya+b_Y)h(X,Z),
which is (C) because c=Da+b.

3. Metric identity. The connection D preserves the Euclidean metric on E, and therefore preserves adjoints: (D_Xa)^*=D_X(a^*). Since b_X^*=-b_X,
 c_X+c_X^*=D_Xa+b_X+D_X(a^*)-b_X=D_X(a+a^*)=D_Xs.
This is (M).

4. Linearized Ricci equation. First compute the variation of the normal curvature from the Ricci equation. Under beta=a h, the variation of the shape operator is delta A_eta=A_(a^*eta). Therefore, for normal fields eta and xi,
 <(delta R^D)(X,Y)eta,xi>
 =g(([A_(a^*eta),A_xi]+[A_eta,A_(a^*xi)])X,Y)
 =<R^D(X,Y)a^*eta,xi>+<R^D(X,Y)eta,a^*xi>
 =<(R^D(X,Y)a^*+a R^D(X,Y))eta,xi>.
Hence delta R^D=a R^D+R^D a^*. A metric-connection variation D+t b has curvature variation d^D b, so the linearized Ricci equation is
 d^D b=a R^D+R^D a^*.
Because b=c-Da,
 d^D b=d^D c-d^D(Da).
The curvature identity for the induced connection on End(E) is
 d^D(Da)(X,Y)=[R^D(X,Y),a]=R^D(X,Y)a-a R^D(X,Y).
Substitution gives
 d^D c-[R^D,a]=aR^D+R^D a^*,
and hence
 d^D c=R^D a-aR^D+aR^D+R^D a^*=R^D(a+a^*)=R^D s.
This is (R), with the order of composition exactly as stated.

The four calculations prove that every same-span linearized GCR variation gives a solution (s,c). Conversely, suppose s=s^* and c solve (G)-(R). Define
 a:=s/2,  b:=c-Da=c-(Ds)/2.
By (M), Ds=c+c^*, so
 b=c-(c+c^*)/2=(c-c^*)/2,
which is skew-adjoint. Reversing Steps 1-4 shows that beta=a h and b satisfy all three linearized GCR equations. Thus every solution (s,c) has a same-span representative.

It remains to identify the gauge precisely. Let u be a skew-adjoint endomorphism field and let Q_t=I+t u+O(t^2) be an infinitesimal orthogonal normal gauge. Its action h_t maps to Q_t h_t changes a to a+u. Its action on the normal connection is D_t maps to Q_t D_t Q_t^{-1}; direct first-order expansion gives b maps to b-Du. Therefore the asserted gauge action is (a,b) maps to (a+u,b-Du). Under this action,
 (a+u)+(a+u)^*=a+a^*=s
and
 D(a+u)+b-Du=Da+b=c,
so (s,c) is gauge invariant.

If two representatives (a,b) and (a',b') give the same s and c, then u:=a'-a satisfies u+u^*=0, and equality of c gives D(a'-a)+(b'-b)=0, so b'=b-Du. Hence they differ by exactly the displayed gauge action. This proves bijectivity. Finally, s=c=0 gives the canonical representative a=b=0, so every representative is (u,-Du) with u skew, which is pure infinitesimal orthogonal normal gauge; the converse is immediate. This proves the final assertion.

## intuition
The skew part of a is only a choice of normal frame. The invariant content is the symmetric normal-metric variation s together with the corrected derivative c=Da+b. In these variables all occurrences of the gauge-dependent a and b cancel, including the potentially delicate curvature commutator in the Ricci equation.

[source_fact: 6d53803e8bff0b1c]
predecessors (DAG): d6940fd332506373, 6942df6e8d8f2afb, a19882bd1d131162

## statement
Let f:(M,g)->R^N be an isometric immersion of a simply connected Riemannian manifold, let E be its Euclidean normal bundle, let D be its normal connection, and let h be its second fundamental form. Assume h:S^2(T_xM)->E_x is surjective at every x. Let v be an infinitesimal bending, meaning that <d f(X),\widetilde\nabla_Y v>+<\widetilde\nabla_X v,d f(Y)>=0 for all tangent fields X,Y, where \widetilde\nabla is the flat ambient connection. Define L(X):=\widetilde\nabla_Xv, B(X,Y):=\widetilde\nabla_X(L(Y))-L(\nabla_XY), beta(X,Y):=B(X,Y)^perp, and define the normal-skew tensor b by the standard associated-pair construction: if \mathcal Y:E->d f(TM) is determined by <\mathcal Y eta,d f(X)>+<eta,L(X)>=0, then b_X eta:=h(X,\mathcal Y eta)+(L(A_eta X))^perp. Suppose the bending is same-span, beta=a composed with h for a section a of End(E), and put s:=a+a^* and c:=Da+b. Then v is the restriction of an ambient Euclidean Killing field, that is, v=v_0+A composed with f for a constant vector v_0 in R^N and a constant skew-adjoint A in End(R^N), if and only if s=0. Moreover, s=0 automatically implies c=0, so this is equivalent to s=c=0.

## proof
Verified fact d6940fd332506373 records Dajczer--Jimenez Proposition 2: the associated pair (beta,b) defined from an infinitesimal bending satisfies the three linearized Gauss--Codazzi--Ricci compatibility equations, with b normal-skew. Hence verified fact 6942df6e8d8f2afb applies to the same-span expression beta=a composed with h and gives, among its gauge-invariant equations,
(C) c_X h(Y,Z)=c_Y h(X,Z),
and
(M) D_Xs=c_X+c_X^*.

Assume first that s=0. Equation (M) gives c_X+c_X^*=0 for every X, so X maps to c_X is a linear map from T_xM to the skew-adjoint endomorphisms of E_x at each point x. Equation (C) is exactly the hypothesis of verified fact a19882bd1d131162 with V=T_xM, W=E_x, the normal inner product as its nondegenerate bilinear form, and h=h_x. Since h_x is surjective, that fact yields c_X=0 for every X. Thus c=0. Since s=a+a^*=0, the endomorphism a is skew-adjoint, and c=Da+b=0 gives b=-Da.

We now use Proposition 5 of Dajczer and Jimenez, Infinitesimal variations of submanifolds, arXiv:1911.01863. In the notation used here, its complete relevant statement is: an infinitesimal bending of a Euclidean isometric immersion is the restriction of an ambient Euclidean Killing field if and only if there exists a skew-adjoint normal-bundle endomorphism u such that its associated pair has the form beta=u composed with h and b=-Du. This applies with u=a, so v is ambient-Killing-trivial. The proof in the cited paper also makes the mechanism explicit: from L, \mathcal Y, and u it defines an ambient skew endomorphism along f by sending d f(X) to L(X) and eta to \mathcal Y eta+u eta; the two displayed associated-pair identities make this endomorphism parallel for the flat ambient connection, hence constant, and then v minus its composition with f is a constant vector.

Conversely, suppose v is the restriction of an ambient Euclidean Killing field. The same proposition gives a skew-adjoint normal endomorphism u for which beta=u composed with h and b=-Du. But beta=a composed with h as well, and the surjectivity of h implies a=u. Hence s=a+a^*=0 and c=Da+b=Du-Du=0.

Thus ambient Killing triviality is equivalent to s=0, and in the vanishing direction c=0 follows automatically rather than being an independent condition.

## intuition
The skew part of a is precisely the infinitesimal rotation of the normal frame. Once the symmetric normal-metric state s vanishes, metricity makes c skew, and the skew-Codazzi permutation lemma forces c itself to vanish. The remaining data are exactly those induced by one constant ambient skew map plus a translation.

[source_fact: 7f6a211d3315ae3b]
predecessors (DAG): 442fb933624bd538, cc43163824c377fb

## statement
Let T be a complex vector space of dimension n>=2, let W be a complex vector space of dimension r with 1<=r<n(n-1)/2, let K be the space of algebraic curvature tensors on T, and let Phi_H^(q):K^* tensor Sym^q(T)->W tensor Sym^(q+2)(T) be the degree-q BBG dual prolonged-Gauss map of fact 442fb933624bd538. There is a nonempty Zariski-open dense subset U of W tensor Sym^2(T^*) and constants q_1 and A, depending only on n and r, such that the cokernel dimensions dim_C coker(Phi_H^(q)) have one common Hilbert polynomial for all H in U and q>=q_1. If the common projective characteristic-cokernel support dimension is d>=0, then dim_C coker(Phi_H^(q))<=A(q+1)^d uniformly for H in U and q>=0, and the cumulative sum from q=0 through Q is O((Q+1)^(d+1)) uniformly in H. If the characteristic support is empty, the cokernels vanish for all sufficiently large q, uniformly in H. In particular, at r=n(n-1)/2-C>=1 with C>=1, one may take d=n-C-2 when 1<=C<=n-2, giving per-degree O(q^(n-C-2)) and cumulative O(q^(n-C-1)); when C>=n-1 the high-degree cokernels vanish uniformly.

## proof
Let S_0=W tensor Sym^2(T^*) be the affine parameter space, let A_0 be its coordinate ring, and put R=A_0 tensor Sym(T) with its standard grading in the Sym(T) variables. The universal W-valued quadratic form defines a homogeneous R-linear map F:K^* tensor R -> W tensor R(2). Let Q=coker(F), a finitely generated graded R-module. By generic freeness, after localizing A_0 at a nonzero element f, Q_f is flat over A_0,f. Let B=Spec(A_0,f), and let mathcal Q be the coherent sheaf on X times B, where X=P(T^*)=P^{n-1}, obtained by sheafifying Q_f.

Intersect B with the BBG-general open set from fact cc43163824c377fb and, if necessary, with one connected nonempty principal open subset; call the result U. The sheaf mathcal Q is flat over U. For a projective flat family, the Hilbert polynomial of the fibers is locally constant, hence constant on this connected U. Relative Serre vanishing and cohomology-and-base-change give an integer q_1, independent of H in U, such that for q>=q_1 the degree-q cokernel dimension equals this common Hilbert polynomial. Equivalently, after increasing q_1 if necessary, sheafification introduces no degree-q discrepancy and higher cohomology vanishes uniformly. The degree of the common Hilbert polynomial is the dimension d of the projective support of a fiber, and its leading coefficient is nonnegative. Hence there is A_1 such that dim coker(Phi_H^(q))<=A_1(q+1)^d for all H in U and q>=q_1. For the finitely many degrees below q_1, the cokernel is a quotient of W tensor Sym^(q+2)(T), so enlarging the constant to A gives the same bound for every q>=0. Summing the polynomial bound through Q gives O((Q+1)^(d+1)), with a constant independent of H.

If the fiber support is empty, its Hilbert polynomial is zero. The same uniform q_1 therefore makes every degree-q cokernel zero for q>=q_1.

Finally set r=n(n-1)/2-C>=1. Fact cc43163824c377fb gives projective characteristic dimension max{-1,n-C-2}. For 1<=C<=n-2 this is d=n-C-2, and for C>=n-1 the support is empty. Substitution yields the stated exponents and uniform vanishing case.

## intuition
The BBG symbol matrices have fixed size and degree and vary algebraically with H. After one generic localization their cokernels form a flat projective family, so neither the Hilbert polynomial nor the onset of polynomial behavior can drift with H. The characteristic codimension C+1 then gives the exact exponent saving C below the full-dimensional separation term.

[source_fact: a2505ed5cacdc0a0]
predecessors (DAG): 442fb933624bd538, 8eb8d93b9c43bcb9

## statement
Let f:M^n→R^{n+r} be a smooth immersion, let x∈M, put T:=T_xM and W:=N_{f,x}M, and let h, D, and ∇ denote its second fundamental form, normal connection, and Levi-Civita connection. Put H:=h_x and J_j:=Sym((D,∇)^j h)_x∈W⊗S^{j+2}(T^*) for j≥0, where J_0=H and Sym is total symmetrization over the j derivative slots and the two h-slots. For W-valued symmetric two-tensors P,Q define the polarized Gauss tensor gamma(P,Q) by gamma(P,Q)(X,Y,Z,U)=1/2(⟨P(X,Z),Q(Y,U)⟩+⟨Q(X,Z),P(Y,U)⟩−⟨P(X,U),Q(Y,Z)⟩−⟨Q(X,U),P(Y,Z)⟩). Thus R_x=gamma(H,H). For j≥0 let gamma_H^(j):W⊗S^{j+2}(T^*)→S^j(T^*)⊗K(T) be its symmetrized order-j prolongation, obtained by inserting the j symmetric derivative slots of the input tensor and applying gamma(H,−) to the remaining two slots, where K(T) is the space of algebraic curvature tensors on T. Then, for every j≥1, there is a universal natural polynomial Phi_j, depending only on H,J_1,…,J_{j−1}, such that K_j:=Sym(∇^jR)_x=2 gamma_H^(j)(J_j)+Phi_j(H,J_1,…,J_{j−1}). One may take Phi_1=0.

Let v be an infinitesimal bending of f and set f_t=f+t v, so d/dt|_0(f_t^*g_Euc)=0. Choose any smooth orthogonal identifications iota_t:N_{f_t,x}M→W with iota_0=Id, form H_t and J_j(t) from f_t and transport their normal values by iota_t, and put D_j:=dJ_j(t)/dt|_0. Then D_0,D_1,… satisfy the necessary BBG formal equations 0=2 gamma_H^(0)(D_0) and, for every j≥1, 0=2 gamma_H^(j)(D_j)+2 gamma_{D_0}^(j)(J_j)+dPhi_j|_(H,J_1,…,J_{j−1})(D_0,D_1,…,D_{j−1}). Consequently, after H,J_1,…,J_j and D_0,…,D_{j−1} are fixed, the set of possible D_j satisfying the order-j equation is either empty or an affine translate of ker(gamma_H^(j)). No independent normal-connection-variation history is required: it is already contained in D_j. If another orthogonal identification is used, with infinitesimal normal rotation A∈so(W), then every D_j changes to D_j+A J_j, and the displayed equations remain valid.

Finally, in Monge coordinates F(y)=(y,u(y)) with u(0)=du(0)=0, one has J_j=D^{j+2}u(0)+Psi_j(D^2u(0),…,D^{j+1}u(0)) for a universal polynomial Psi_j. Hence the highest Taylor coefficient D^{j+2}u(0) freely realizes an arbitrary fresh value of J_j while all lower immersion jets, and therefore H,J_1,…,J_{j−1}, remain fixed.

## proof
1. Symmetrization of extrinsic derivatives. Let A_j denote the unsymmetrized j-th covariant derivative (D,∇)^j h at x. We claim inductively that every permutation of the j derivative slots and two h-slots of A_j equals J_j plus a universal polynomial in H,J_1,…,J_{j−1}. For j=0 this is the symmetry of h, and for j=1 it is the Euclidean Codazzi equation, which makes (D,∇)h totally symmetric. For the induction step, adjacent transpositions generate all permutations. Swapping the two h-slots uses the symmetry of h. Swapping a derivative slot with an h-slot uses a covariant derivative of Codazzi; moving the differentiating operators into the required order produces commutators. Swapping two derivative slots directly produces the same commutators. The Ricci commutation formula on W-valued covariant tensors says that each commutator is the normal curvature R^D acting on the W-output minus the intrinsic curvature R acting on the tangent covariant slots, applied to a derivative of h of strictly smaller order; further outside derivatives distribute between the curvature factor and that lower derivative.

Both curvature factors are lower extrinsic data. The Gauss equation is R=gamma(h,h). The Ricci equation is ⟨R^D(X,Y)eta,xi⟩=⟨[A_eta,A_xi]X,Y⟩, where A_eta is the shape operator of h. Thus R and R^D are quadratic polynomials in H. After taking covariant derivatives, their derivatives of order ℓ are universal sums of contractions of derivatives of h of orders at most ℓ. Applying the induction hypothesis to those derivatives rewrites them in H,J_1,…,J_ℓ. In every commutator arising while symmetrizing A_j, ℓ<j. Hence all commutator contributions are universal polynomials in H,J_1,…,J_{j−1}. This proves the claim. It also proves the requested bookkeeping assertion: normal Ricci terms and tangent commutator terms never contain the fresh totally symmetric jet J_j.

2. Triangular differentiated Gauss equation. Because the tangent and normal connections preserve their metrics and pairings, differentiating R=gamma(h,h) j times gives the covariant Leibniz sum in which the derivatives are distributed between the two h-factors. After symmetrizing the j derivative indices, the two summands in which all j derivatives fall on one factor are equal. By Step 1, their fresh part is precisely 2 gamma_H^(j)(J_j); replacing the unsymmetrized A_j by J_j changes only lower-jet terms. Every other Leibniz summand differentiates each h-factor fewer than j times, so Step 1 rewrites it as a universal polynomial in H,J_1,…,J_{j−1}. Their sum, together with the lower commutator corrections, is Phi_j. For j=1 there is no split Leibniz term and Codazzi makes A_1=J_1, so Phi_1=0. The undifferentiated base equation is R_x=gamma(H,H).

3. Linearization along an actual infinitesimal bending. The path f_t=f+t v consists of immersions after shrinking in t. The infinitesimal-bending equation is exactly dot g=0 for g_t=f_t^*g_Euc. The standard variation formula for the Levi-Civita connection,
2g(dot∇_X Y,Z)=(∇_X dot g)(Y,Z)+(∇_Y dot g)(X,Z)−(∇_Z dot g)(X,Y),
therefore gives dot∇=0. It follows from the curvature definition that dot R=0 and then dot(∇^jR)=0 for every j. Apply the triangular identity of Step 2 to each f_t after transporting only its tensor value at x by iota_t. Orthogonality of iota_t preserves the normal pairing in gamma. Differentiating R=gamma(H,H) gives 0=2 gamma_H^(0)(D_0). For j≥1, differentiation of the fresh term gives
2 gamma_H^(j)(D_j)+2 gamma_{D_0}^(j)(J_j),
and differentiation of the lower polynomial gives the displayed dPhi_j term. This proves every formal equation.

The normal connection of f_t is used internally when J_j(t) is formed before transport. Its variation, together with the variation of h_t and all projection terms, is therefore part of the single tensor D_j; no identification of normal bundles on a neighborhood of x and no separate connection-history variable is needed. If iota_t is replaced by Q_t iota_t for Q_t∈O(W), Q_0=Id, and A=dot Q_0, then A∈so(W) and the product rule gives D_j'=D_j+A J_j. Since the triangular identities hold before either identification and gamma and Phi_j are O(W)-equivariant, the equations remain valid. For fixed lower D's the order-j equation has the form 2 gamma_H^(j)(D_j)=a with fixed a, so its solution set is empty or D_j^0+ker(gamma_H^(j)).

4. Free Monge highest jets. Write an immersion near x as F(y)=(y,u(y)) after an ambient rigid motion, with u(0)=du(0)=0. At 0 the tangent and normal spaces are the coordinate factors and h(0)=D^2u(0). In any covariant derivative of h, the only term containing a derivative of u of order j+2 is the raw derivative D^{j+2}u(0), with coefficient the identity on W; derivatives of the tangent and normal projections and of the induced connection use derivatives of u of order at most j+1. Total symmetrization leaves D^{j+2}u(0) unchanged because it is already symmetric. This gives the displayed formula for J_j. Adding to u an arbitrary W-valued homogeneous polynomial of degree j+2 changes D^{j+2}u(0), and hence J_j, arbitrarily while leaving all derivatives of u through order j+1 fixed. This proves the stated free realization and agrees with verified fact 8eb8d93b9c43bcb9.

## intuition
The Gauss equation is quadratic in h. At derivative order j its only genuinely new term comes from putting all derivatives on one h-factor, twice. Codazzi and Ricci commutation convert every failure of full symmetry into lower curvature and hence lower extrinsic jets. Thus actual bendings map into the BBG formal history with triangular affine fibers, while Monge coordinates show each fresh symmetric extrinsic jet is an independent raw immersion coefficient.

[source_fact: b38b20088526020d]
predecessors (DAG): 978faa72037df509, cc43163824c377fb

## statement
Let X be a normal integral Noetherian scheme, let F and E be finite-rank locally free O_X-modules, and let phi:F->E be an O_X-linear morphism with image I. Assume that the support of E/I has codimension at least two. Then every O_X-linear morphism psi:F->E satisfying ker(phi) contained in ker(psi) has a unique factorization psi=A composed with phi for an O_X-linear endomorphism A:E->E. Equivalently, restriction along I->E induces isomorphisms of sheaves Hom(E,E)->Hom(I,E) and of global morphism spaces.

Specialize as follows. Let T be a complex vector space of dimension n>=2, let W be a complex vector space with a fixed nondegenerate symmetric bilinear form, let K be the space of algebraic curvature tensors on T, let X=Proj(Sym T), let F=K^* tensor O_X, and let E=W^* tensor O_X(2). For H and B in W tensor Sym^2(T^*), let phi_H and phi_B be their degree-zero BBG dual polarized-Gauss sheaf maps. If the support of coker(phi_H) has codimension at least two and ker(phi_H) is contained in ker(phi_B), then there is a unique constant A in End(W^*) such that phi_B=A phi_H, and B=A^*H, where A^*:W->W is defined by (A^*w)^flat=A(w^flat) using the fixed bilinear form. In particular, the BBG conclusion holds for every BBG-general H with dim(W)<n(n-1)/2; no genericity or cokernel hypothesis on B is required.

## proof
First prove the general assertion. Since psi annihilates ker(phi), it descends uniquely through F/ker(phi). The first isomorphism theorem identifies this quotient with I=im(phi), so there is a unique morphism theta:I->E satisfying psi=theta composed with phi, where phi is viewed as a surjection F->I.

We show that theta extends uniquely to E. Write I^vee=Hom(I,O_X). Locally on X, choose a finite locally free presentation F_1->F_0->I->0. Dualizing gives
0 -> I^vee -> F_0^vee -> F_1^vee.
Thus I^vee is locally the kernel of a morphism between locally free sheaves. Fact 978faa72037df509 shows that I^vee is reflexive. Let U be the complement of Supp(E/I). By hypothesis X\U has codimension at least two, and I|_U=E|_U. Hence I^vee|_U=E^vee|_U. Both I^vee and E^vee are reflexive, so the codimension-two extension property in fact 978faa72037df509 gives the canonical isomorphism E^vee->I^vee induced by restriction.

Because E is locally free, there are canonical identifications
Hom(I,E)=I^vee tensor E
and
Hom(E,E)=E^vee tensor E.
Under these identifications, restriction Hom(E,E)->Hom(I,E) is the tensor product with E of E^vee->I^vee, and is therefore an isomorphism. Consequently theta is the restriction of a unique endomorphism A:E->E, and psi=A phi. This proof also shows that I itself need not be reflexive or S_2; reflexivity of its dual is sufficient.

Now consider the BBG specialization. Let flat:W->W^* be the isomorphism w->(w,·) supplied by the fixed nondegenerate symmetric bilinear form. For a scalar h in Sym^2(T^*), define Gamma_h(b) for b in Sym^2(T^*) by
Gamma_h(b)(x,y,z,t)=h(x,z)b(y,t)+b(x,z)h(y,t)-h(x,t)b(y,z)-b(x,t)h(y,z),
and let tau_h:K^*->Sym^2(T) be the dual of b->Gamma_h(b). If H=sum_mu e_mu tensor h_mu in a basis orthonormal for the bilinear form, the degree-zero BBG map is
phi_H(lambda)=sum_mu flat(e_mu) tensor tau_{h_mu}(lambda),
viewed as the degree-two sheaf map F->E. For A in End(W^*), define A^*=flat^{-1} A flat in End(W). The displayed component formula gives phi_{A^*H}=A phi_H.

Apply the general assertion to phi=phi_H and psi=phi_B. We obtain a unique global endomorphism of E with phi_B=A phi_H. Since
Hom(E,E)=End(W^*) tensor O_X
and H^0(X,O_X)=C, this endomorphism is a constant A in End(W^*); it need not be invertible.

It remains to recover B. The linear assignment H->phi_H is injective for n>=2. Indeed, if a scalar h is nonzero, choose x in T with h(x,x) nonzero, choose y independent of x, and choose b in Sym^2(T^*) with b(y,y)=1 and b(x,x)=b(x,y)=0. Then Gamma_h(b)(x,y,x,y)=h(x,x) is nonzero. Thus b->Gamma_h(b), and hence its dual tau_h, is nonzero. Applying this to each W-component proves injectivity. Since phi_B=A phi_H=phi_{A^*H}, injectivity gives B=A^*H.

Finally, let H be BBG-general and put r=dim W. Fact cc43163824c377fb identifies the support of coker(phi_H) with the characteristic variety and gives its dimension as max{-1,r-1-(n-1)(n-2)/2}. If r<n(n-1)/2, this dimension is at most n-3, whereas dim X=n-1. Thus the cokernel support has codimension at least two, and the stated BBG corollary follows.

## intuition
Kernel inclusion says the second map depends only on the image of the first. The only possible obstruction to extending that dependence to the whole target lives where the first map is not surjective. When this locus has codimension at least two, duality and Hartogs extension remove the obstruction: maps from the image to the vector bundle are exactly endomorphisms of the vector bundle. For the BBG target all such endomorphisms are constant normal-space matrices, and degree-zero Gauss polarization faithfully records the quadratic form.

[source_fact: 325bc620f2ab7581]
predecessors (DAG): d6940fd332506373, a2505ed5cacdc0a0, 6942df6e8d8f2afb

## statement
Let f:M→R^m be a smooth isometric immersion, let T be an infinitesimal bending, put f_t=f+tT, and let (beta,E) be the Dajczer–Jimenez associated pair of T as in fact d6940fd332506373. On a neighborhood of any base point there are smooth orthogonal bundle isomorphisms iota_t:N_{f_t}M→N_fM with iota_0=Id such that, after transporting the second fundamental form h_t and normal connection D^t by iota_t, their first variations are dot h=beta and dot D=E. For an arbitrary other orthogonal identification hat iota_t=Q_t iota_t, where Q_0=Id and A:=dot Q_0∈so(N_fM), the transported variations are dot hat h=beta+A h and dot hat D=E−D A. In particular, the base BBG variation D_0 in fact a2505ed5cacdc0a0 satisfies D_0=beta+A h for some skew-adjoint A, so D_0 lies in End(N_fM) composed with h if and only if beta does. If D_0=a composed with h, the self-adjoint normal-metric state a+a^* is independent of the chosen orthogonal normal identification.

## proof
Write L(X):=tilde∇_X T and B(X,Y):=tilde∇_X(L(Y))−L(∇_X Y), so beta(X,Y)=B(X,Y)^perp. Let Y:N_fM→df(TM) be the tangent-valued normal map characterized by ⟨Y eta,df(X)⟩+⟨eta,L(X)⟩=0. These are the definitions used in the associated pair, and E is characterized by E(X,eta)=h(X,Y eta)+(L(A_eta X))^perp.

First choose a horizontal identification. The orthogonal projection from N_fM to N_{f_t}M is an isomorphism for small t. Composing it with the inverse square root of its positive Gram operator gives a smooth orthogonal isomorphism from N_fM to N_{f_t}M; let iota_t be its inverse. If eta is a normal section and eta_t:=iota_t^{-1}eta, differentiating ⟨eta_t,df_t(X)⟩=0 gives
⟨dot eta,df(X)⟩+⟨eta,L(X)⟩=0.
The polar normalization has no first-order normal component, so dot eta=Y eta. This also follows by choosing an orthonormal normal frame whose derivative has zero normal component.

For the transported second fundamental form, pair with a fixed normal eta. Since eta_t is normal to f_t,
⟨iota_t h_t(X,Y),eta⟩=⟨h_t(X,Y),eta_t⟩=⟨tilde∇_X(df_t(Y)),eta_t⟩.
Differentiating at t=0 yields
⟨tilde∇_X L(Y),eta⟩+⟨tilde∇_X(df(Y)),Y eta⟩.
Use tilde∇_X L(Y)=B(X,Y)+L(∇_X Y) and the Gauss formula tilde∇_X(df(Y))=df(∇_X Y)+h(X,Y). The definition of Y gives
⟨L(∇_X Y),eta⟩+⟨df(∇_X Y),Y eta⟩=0,
while h(X,Y) is normal and Y eta is tangent. The derivative is therefore ⟨beta(X,Y),eta⟩. Hence dot h=beta.

Let D_t denote the normal connection transported by iota_t. For fixed normal sections eta,xi and their horizontal representatives eta_t,xi_t,
⟨D_{t,X}eta,xi⟩=⟨tilde∇_X eta_t,xi_t⟩.
Differentiating and using dot eta=Y eta and dot xi=Y xi gives
⟨tilde∇_X(Y eta),xi⟩+⟨tilde∇_X eta,Y xi⟩.
The first term is ⟨h(X,Y eta),xi⟩. By the Weingarten formula tilde∇_X eta=−df(A_eta X)+D_X eta, the second is −⟨df(A_eta X),Y xi⟩=⟨xi,L(A_eta X)⟩, where the last equality again uses the definition of Y. Thus the sum is ⟨h(X,Y eta)+(L(A_eta X))^perp,xi⟩=⟨E(X,eta),xi⟩. Hence dot D=E.

Now let hat iota_t=Q_t iota_t with Q_t orthogonal, Q_0=Id, and A=dot Q_0. Orthogonality gives A^*=-A. The transported second fundamental form is hat h_t=Q_t h_t, so dot hat h=beta+A h. The transported normal connection is hat D_t=Q_t D_t Q_t^{-1}. For a fixed normal section eta,
d/dt|_0(hat D_{t,X}eta)=A D_Xeta+E(X,eta)+D_X(−A eta)=E(X,eta)−(D_XA)eta.
Thus dot hat D=E−D A. This is exactly the infinitesimal orthogonal gauge action in fact 6942df6e8d8f2afb.

At a single base point the D_0 of fact a2505ed5cacdc0a0 is dot hat h, hence D_0=beta+A h. Adding the skew A does not change whether the tensor is in the End(N_fM)-span of h. If D_0=a h, then beta=(a−A)h and (a−A)+(a−A)^*=a+a^*, proving the final gauge-invariance assertion.

## intuition
The associated pair is precisely the geometric first variation of the second fundamental form and normal connection in a horizontal normal gauge. Any other orthogonal identification adds exactly the standard skew normal gauge, so the BBG GL-span conclusion passes without loss to the same-span Dajczer–Jimenez system.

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

[source_fact: 83262d07e4a149ea]
predecessors (DAG): 6942df6e8d8f2afb, c5b0dc4890fa8b00, 8eb8d93b9c43bcb9, 854baf492632f543

## statement
Let n and C be integers with n>=2 and C>=1, put p:=n(n+1)/2 and r:=p-n-C, and assume r>=1. Let V=R^n and W=R^r with its Euclidean inner product. For a smooth Monge immersion germ f_F:(V,0)->V direct_sum W, f_F(x)=(x,F(x)), with F(0)=0 and dF(0)=0, let g,D,h,R^D be its induced metric, normal connection, second fundamental form, and normal curvature. Consider a self-adjoint normal endomorphism jet s and an End(W)-valued one-form jet c subject to the same-span system
(G) Gamma_h(s)=0,
(C) c_X h(Y,Z)=c_Y h(X,Z),
(M) D_Xs=c_X+c_X^*,
(R) (d^D c)(X,Y)=R^D(X,Y) composed with s,
where Gamma_h(s)(X,Y,Z,T)=<s h(X,Z),h(Y,T)>-<s h(X,T),h(Y,Z)>.
There are integers Q>=0 and k=Q+2 and a nonempty real Zariski-open subset U of the space of k-jets j_0^kF such that:
(i) h_0:S^2V->W is surjective and its complexification satisfies h_0(ker(xi),V_C)=W_C for every nonzero xi in V_C^*;
(ii) every formal Q-jet (s,c) at 0 satisfying the covariant prolongations of (G) through order Q, of (M) and (C) through order Q-1, and of (R) through order Q-2 has s(0)=0 (equations of negative prolongation order are omitted).
Consequently, let f:M^n->R^(n+r) be a smooth immersion on an open set O whose normalized k-jet at every point belongs to the coordinate-invariant saturation of U. Then every smooth solution (s,c) of (G)-(R) on O satisfies s identically zero and c identically zero. In particular, every same-span linearized Gauss-Codazzi-Ricci variation along f is pure infinitesimal orthogonal normal gauge.

## proof
We use verified facts 6942df6e8d8f2afb, c5b0dc4890fa8b00, 8eb8d93b9c43bcb9, and 854baf492632f543.

1. Formal jet coordinates and the weighted top symbol.
At 0 use fully symmetrized covariant derivatives as jet coordinates:
S_j:=Sym(D^j s) for j>=0, and C_j:=Sym(D^j c) for j>=0, where Sym acts on the derivative slots and leaves the one-form slot of c separate. Any unsymmetrized iterated covariant derivative can be rewritten as the corresponding symmetrized derivative plus terms involving lower derivatives of s or c and derivatives of the background curvature. This follows inductively from the commutator identity D_XD_Y-D_YD_X=curvature action: each interchange of two adjacent derivative slots replaces their antisymmetric part by a curvature term and lowers the number of derivatives falling on the unknown. Therefore these symmetrized tensors are valid highest-order coordinates for the prolongation calculation.

At level q>=2, the new highest unknowns are S_q and C_(q-1). They occur in (M) prolonged q-1 times, (C) prolonged q-1 times, and (R) prolonged q-2 times. The pure characteristic equations at a nonzero complex covector xi are
xi(X)S=C_X+C_X^*,
xi(X)C_Y-xi(Y)C_X=0,
C_X h(Y,Z)=C_Y h(X,Z).
Choose E in V_C with xi(E)=1. The second equation gives C_X=xi(X)C_E. If Y belongs to ker(xi), the third equation with X=E gives C_E h(Y,Z)=0 for all Z. On the locus h(ker(xi),V_C)=W_C this implies C_E=0, then C=0, and the first equation implies S=0. Verified fact c5b0dc4890fa8b00 proves that the required spanning locus is nonempty Zariski open at r=p-n-C and that the resulting weighted symbol module has finite length. Hence there is q_0 such that, for every q>=q_0, the full prolonged top-symbol map tau_(q-1) on (S_q,C_(q-1)) supplied by these prolonged (M),(C),(R) equations is injective.

2. Order triangularity and the exact fresh Gauss term.
The q-1 prolongations of (M) and (C), and the q-2 prolongation of (R), use derivatives of h of order at most q-1. Indeed (M) contains no h, (C) contains h without derivatives, and (R) contains R^D, which is algebraic in h by the Ricci equation; differentiating them the listed number of times gives those bounds. Derivatives of the background tangent and normal connections which arise when covariant derivatives are expanded are also determined by the (q+1)-jet of the Monge map. Changing only the homogeneous Taylor coefficient of F of degree q+2 leaves that (q+1)-jet fixed. Verified fact 8eb8d93b9c43bcb9 proves more precisely that the resulting fresh tensor
H^(q):=Sym(D^q h)_0 in W tensor S^(q+2)(V^*)
can be varied arbitrarily while every lower immersion jet, hence every coefficient in the new (M),(C),(R) equations, stays fixed.

Define the symmetric bilinear polarization of the Gauss map by
2 gamma(A,B)(X,Y,Z,T)
=<A(X,Z),B(Y,T)>+<B(X,Z),A(Y,T)>
-<A(X,T),B(Y,Z)>-<B(X,T),A(Y,Z)>.
Put D_0:=s(0) composed with h_0. Apply q fully symmetrized covariant derivatives to (G). The terms in which all q derivatives fall on s give Gamma_(h_0)(S_q). The terms in which all q derivatives fall on one of the two occurrences of h give
2 gamma_(D_0)^(q)(H^(q)),
where gamma_(D_0)^(q) means that the q derivative slots are those of H^(q). Every other Leibniz term uses only H^(j) with j<=q-1 and S_j with j<=q-1. Commuting covariant derivatives changes only such lower terms by the commutator calculation in Step 1. Thus the new Gauss equation has the exact form
Gamma_(h_0)(S_q)+2 gamma_(D_0)^(q)(H^(q))+L_q=0,
where L_q is independent of H^(q).

If s(0) is nonzero, then D_0 is nonzero because h_0 is surjective. Verified fact 8eb8d93b9c43bcb9 proves for every q that the linear map H^(q) maps to 2 gamma_(D_0)^(q)(H^(q)) is nonzero. For completeness, its detection argument chooses w in W so that the scalar symmetric form d(X,Z)=<D_0(X,Z),w> is nonzero, chooses u with d(u,u) nonzero, chooses v independent of u and ell in V^* with ell(u)=0 and ell(v)=1, and takes H^(q)=w tensor ell^(q+2). Evaluation with all derivative slots equal to v and with (X,Y,Z,T)=(u,v,u,v) equals d(u,u), up to the displayed nonzero normalization. Thus there is no polarization or zero-divisor degeneration.

3. Generic-function-field stabilization.
Let J_q be the affine space of Monge Taylor coefficients of F through degree q+2, restricted to the nonempty open locus in Step 1, let R_q be its real coordinate ring localized at the defining nonzero open polynomials, and let K_q=Frac(R_q). The triangular Taylor statement in verified fact 8eb8d93b9c43bcb9 says that, after a triangular change of coordinates over lower jets, the coordinates of H^(q) are algebraically independent over K_(q-1). Let K_infinity be a common overfield containing all K_q.

For each q let E_q be the K_q-vector space of formal unknown jets (S_0,...,S_q,C_0,...,C_(q-1)) satisfying (G) through q, (M) and (C) through q-1, and (R) through q-2. Base-change every E_q to K_infinity. Restriction of jets gives a linear map rho_q:E_q->E_(q-1). If q>=q_0 and an element lies in ker(rho_q), all its lower unknown jets vanish. Its remaining top pair (S_q,C_(q-1)) then lies in ker(tau_(q-1)), which is zero by Step 1. Hence rho_q is injective.

It follows that dim(E_q) is a nonincreasing sequence of nonnegative integers for q>=q_0, so it is constant for all q greater than or equal to some finite q_1. Fix q>q_1. Suppose that evaluation of s(0) is nonzero on E_(q-1). Since E_(q-1) is defined over K_(q-1), choose z in E_(q-1) over K_(q-1) with s(0) nonzero. Constancy of dimension and injectivity make rho_q an isomorphism after base change, so z has a lift in E_q.

The new (M),(C),(R) equations have coefficients in K_(q-1) and do not involve H^(q), by Step 2. Their top-symbol map is injective, so their solution for the top pair (S_q,C_(q-1)), if it exists, is unique. A linear system with coefficients and right side in K_(q-1) which has a unique solution after a field extension has that solution already over K_(q-1): choose a full-column-rank square minor and use its inverse. Therefore the unique top pair lifting z is independent of the algebraically independent variables H^(q).

Insert this lift into the q-th Gauss equation from Step 2. Its first and third terms belong to K_(q-1), whereas its middle term is a linear polynomial in H^(q) with nonzero coefficient because s(0) is nonzero. Such an expression cannot vanish in K_(q-1)(H^(q)). This contradicts the existence of the lift. Hence evaluation of s(0) is zero on E_(q-1). Taking Q=q-1 proves the kernel inclusion over the finite fraction field K_Q.

This is the step which excludes highest-unknown absorption. In an equation such as u'=a(x)u, the fresh derivative of a occurs in the same recursive equation that determines the highest derivative of u. Here H^(q) is absent from all equations that uniquely determine (S_q,C_(q-1)) and appears only afterward in the Gauss compatibility equation.

4. Descent to a nonempty real Zariski-open finite-jet locus.
Choose bases and write the finite prolonged system defining E_Q as A(theta)z=0, where theta is the Monge (Q+2)-jet and A has entries in the localized coordinate ring R_Q. Let e be the constant matrix extracting s(0) from z. Step 3 says over K_Q that ker A is contained in ker e. Linear duality over a field makes this equivalent to every row of e lying in the row space of A, or equivalently
rank([A;e])=rank(A).
Let a be this generic rank and choose a nonzero a by a minor Delta of A (if a=0, the displayed rank equality forces e=0, impossible because e extracts a nonzero coordinate space, so a>0). Clear the localization denominators and retain their nonvanishing. Since the appended matrix has rank a over K_Q, all its (a+1)-minors vanish identically in R_Q. On the nonempty real Zariski-open locus Delta nonzero, A(theta) has rank a and [A(theta);e] has rank a. Hence ker A(theta) is contained in ker e, proving (ii). Intersecting with the open spanning and surjectivity locus gives U. It is nonempty over R because the localized coordinate ring is a domain with real affine Monge jet space Zariski dense in its complexification, and a finite product of nonzero real polynomials cannot vanish at every real point.

5. Smooth solutions and gauge.
Let f and (s,c) be as in the consequence. At each x, the Q-jet of a smooth solution satisfies every differentiated equation used to form A, so property (ii) gives s(x)=0. Thus s is identically zero on O. Verified fact 854baf492632f543 applies pointwise to (C) and (M), using surjectivity of h, and gives c identically zero. Finally, verified fact 6942df6e8d8f2afb identifies s=c=0 exactly with a pure infinitesimal orthogonal normal gauge. This proves every assertion.

## intuition
Finite type makes the higher state jet uniquely determined by lower state data. A genuinely fresh second-fundamental-form jet does not enter that determining subsystem, but it enters the next Gauss compatibility row and detects every nonzero base value of s. Over the generic jet field, eventual stabilization would force every state to survive this independent row, which is impossible unless s(0)=0. Generic row-space inclusion then produces the required finite-jet open condition.

[source_fact: f3d3514fd8278b77]
predecessors (DAG): 46dafb510242359c, 490d61d9329ff7c7, 7f6a211d3315ae3b, a2505ed5cacdc0a0, 325bc620f2ab7581

## statement
Let n and C be integers with n>=2 and C>=1, put p:=n(n+1)/2 and r:=p-n-C=n(n-1)/2-C, and assume r>=1. Let T_R=R^n and let W_R=R^r with its Euclidean inner product. For an integer k>=2, let MMonge_{n,r}^k be the real vector space of k-jets at 0 of maps F:T_R->W_R with F(0)=0 and dF(0)=0, regarded as normalized Monge immersion jets x->(x,F(x)).

There are an integer q>=0, with k_A:=q+2, and a nonempty real Zariski-open subset A_lin of MMonge_{n,r}^{k_A} with the following property. Let f be a smooth Euclidean immersion, let x be a point, and suppose that after source coordinates and an orthogonal target normalization its k_A-jet at x is represented by an element of A_lin. Let h be its second fundamental form, let H:=h_x:S^2(T_xM)->N_{f,x}M, and let v be any infinitesimal bending of f. If beta is the second-fundamental-form component of the Dajczer--Jimenez associated pair of v, then
beta_x=a_x composed with H
for a unique endomorphism a_x of N_{f,x}M. Consequently, if the normalized k_A-jet of f belongs to A_lin at every point of an open set, then beta=a composed with h there for a smooth normal-bundle endomorphism field a.

More precisely, q can be chosen so that, on the common generic locus of facts 490d61d9329ff7c7 and 7f6a211d3315ae3b, if Z_{q-1}(H,J_1,...,J_{q-1}) is the vector space of all sequences (D_0,...,D_{q-1}) satisfying the linearized triangular BBG equations of fact a2505ed5cacdc0a0 through order q-1, then
binomial(n+q-e-1,n-1)>dim_C Z_{q-1}(H,J_1,...,J_{q-1})-1,
where e is the uniform detecting degree of fact 490d61d9329ff7c7 after complexification. The open set A_lin may be chosen as the pullback, under the triangular Monge-jet coordinates (H,J_1,...,J_q), of the complement of the Zariski closure of the incidence of projective lower histories with D_0 not in End(W) composed with H that extend through order q. Thus A_lin has a finite polynomial nonvanishing certificate.

## proof
All dimension arguments are first made over C and then descended to the real form.

1. Common generic reference locus and history bound. Intersect the nonempty generic loci in facts 490d61d9329ff7c7 and 7f6a211d3315ae3b, after complexification, and shrink further to the surjective locus for H:S^2T->W. Denote the resulting nonempty conjugation-invariant open set by U. The complex rank-amplification assertion used below also follows directly from fact 46dafb510242359c: if e is its uniform detecting degree, D is not in S_H:=End(W) composed with H, and lambda_0 in P_H^(e) satisfies Phi_D^(e)(lambda_0) nonzero, then multiplication by every element of Sym^(q-e)T produces lambda in P_H^(q) with Phi_D^(q)(lambda) nonzero. Since Sym(T) is an integral domain, the resulting subspace in the image has dimension
c_q:=dim Sym^(q-e)T=binomial(n+q-e-1,n-1).
Thus rank(Phi_D^(q)|P_H^(q))>=c_q for every complex D not in S_H and every q>=e. This is the complex version of the real conclusion of fact 490d61d9329ff7c7.

Fix H in U and base extrinsic jets J_1,...,J_{q-1}. Let Z_j(H,J_1,...,J_j) be the vector space of sequences (D_0,...,D_j) satisfying the equations in fact a2505ed5cacdc0a0 through order j. These equations are homogeneous linear equations in the D_i. At order zero, Z_0=ker gamma_H^(0). For j>=1, fact a2505ed5cacdc0a0 says that every nonempty fiber of the truncation Z_j->Z_{j-1} is an affine translate of ker gamma_H^(j). Therefore
dim Z_{q-1}<=sum_{j=0}^{q-1} dim ker gamma_H^(j).
Finite-dimensional duality identifies dim ker gamma_H^(j) with dim coker Phi_H^(j). Fact 7f6a211d3315ae3b gives a constant A, uniform on U, such that the last sum is at most A(q+1)^(n-C-1) when 1<=C<=n-2. When C>=n-1, the high-degree cokernels vanish uniformly, so the sums are bounded by one constant independent of q. In both cases c_q is a polynomial in q of degree n-1 with positive leading coefficient, whereas the displayed history bound has degree at most n-C-1<n-1. Choose one q>=e so large that
c_q>dim Z_{q-1}-1
for every H in U and every choice of J_1,...,J_{q-1}.

2. Elimination of D_q and the codimension of one bad-history fiber. Fix a lower history z=(D_0,...,D_{q-1}) in Z_{q-1}. The order-q equation of fact a2505ed5cacdc0a0 is
2 gamma_H^(q)(D_q)+2 gamma_{D_0}^(q)(J_q)+L_q(z)=0,
where L_q(z):=dPhi_q(D_0,...,D_{q-1}) depends linearly on z and polynomially on H,J_1,...,J_{q-1}, but does not depend on the fresh tensor J_q. This equation has a solution D_q only if its right-hand side annihilates the kernel P_H^(q) of the transpose Phi_H^(q). Equivalently, for every lambda in P_H^(q),
2 <Phi_{D_0}^(q)(lambda),J_q>+<lambda,L_q(z)>=0.   (*)
Conversely these equations are also sufficient, because in finite dimensions the annihilator of ker Phi_H^(q) is im gamma_H^(q).

Suppose D_0 is not in S_H. The coefficient map in (*) from J_q to (P_H^(q))^* is the transpose of Phi_{D_0}^(q)|P_H^(q), so its rank is at least c_q by Step 1. Hence, for fixed z, the set of fresh tensors J_q for which z extends to order q is either empty or an affine linear subspace of W tensor Sym^(q+2)(T^*) of codimension at least c_q. Scaling z scales every equation in (*), so the same affine subset is attached to its projective class [z].

3. Universal incidence and the open good locus. Let
B:=U times product_{j=1}^{q-1}(W tensor Sym^(j+2)(T^*))
be the irreducible parameter space of H and lower base jets. Over B, impose the homogeneous linear triangular equations through order q-1 on the finite vector space of variables (D_0,...,D_{q-1}). Their solution set is an algebraic family whose fiber over every b in B is Z_{q-1}(b). Projectivize the nonzero history variables, and retain the constructible subset on which D_0 is not in S_H. Call this constructible projective-history set Z_tr. The fiber dimension estimate in Step 1 gives
dim Z_tr<=dim B+sup_b dim Z_{q-1}(b)-1.

Let G_q:=W tensor Sym^(q+2)(T^*) and form the constructible incidence I contained in Z_tr times G_q cut out by equations (*). Step 2 and the fiber-dimension inequality give
dim I<=dim B+sup_b dim Z_{q-1}(b)-1+dim G_q-c_q
<dim B+dim G_q.
By Chevalley's theorem the image of I in B times G_q is constructible, and its Zariski closure has dimension at most dim I. It is therefore a proper closed subset. Let O be its complement. Then O is a nonempty Zariski-open subset of the finite space of tuples (H,J_1,...,J_q). For a tuple in O, no lower history with D_0 outside S_H extends through the order-q equation. Every full history through order q consequently has D_0 in S_H.

This construction does not infer that an abstract kernel inclusion is open. The good set is explicitly the complement of the Zariski closure of a constructible bad incidence whose dimension is strictly smaller than the parameter space. Since all the maps, equations, U, and S_H are defined over R, the proper closed set and O are defined over R. Real points are Zariski dense in the real affine parameter space, so O has a nonempty real Zariski-open locus. Replacing O by a nonempty principal open subset shows that membership has one finite polynomial nonvanishing certificate.

4. Passage to Monge jets and actual bendings. Fact a2505ed5cacdc0a0 gives, in normalized Monge coordinates,
J_j=D^(j+2)F(0)+Psi_j(D^2F(0),...,D^(j+1)F(0)),
with identity coefficient on the fresh derivative D^(j+2)F(0). Recursively, the map from (D^2F(0),...,D^(q+2)F(0)) to (H,J_1,...,J_q) is a triangular polynomial isomorphism. Pulling the nonempty real open O back by this isomorphism defines the asserted nonempty real Zariski-open A_lin in MMonge_{n,r}^{q+2}.

Let v be an actual infinitesimal bending. Fact a2505ed5cacdc0a0 associates to v a history (D_0,...,D_q) satisfying every triangular equation through order q. At an A_lin jet, Step 3 forces D_0 in S_H. Fact 325bc620f2ab7581 says D_0=beta_x+A H for some skew-adjoint A, and therefore D_0 belongs to End(W) composed with H if and only if beta_x does. Hence beta_x=a_x composed with H. Surjectivity of H makes a_x unique: if a_x H=0, then a_x=0.

If the A_lin condition holds at every point, choose locally a smooth right inverse R of the surjective bundle map h:S^2TM->N_fM. The unique coefficient is a=beta composed with R, so it varies smoothly. This proves the final assertion.

## intuition
The lower compatible bending histories occupy only O(q^(n-C-1)) parameters, but every transverse base variation makes the q-th fresh second-fundamental-form jet satisfy Theta(q^(n-1)) independent affine equations. For large q, the universal bad incidence has smaller dimension than the fresh-jet space. Removing its closure gives an honest finite polynomial open condition, and the actual-bending triangular identities place every bending inside this formal incidence.

[source_fact: f5ab815815ce43e8]
predecessors (DAG): f3d3514fd8278b77, 83262d07e4a149ea, 5ed40ac76a7a6fd9, 6d53803e8bff0b1c, 14032ef8276c013d, a0cdbb36114c6988, c017bc991d2305ed

## statement
Let n and N be integers with n>=2 and n<=N<p:=n(n+1)/2. For every smooth n-manifold M there are an integer K>=2 and a subset O_{n,N}(M) of the raw immersion-jet bundle J^K_imm(M,R^N), natural under changes of source coordinates and ambient Euclidean motions, with the following properties.

(1) The locus O_{n,N}(M) is open, and its intersection with every fiber J^K_{x,imm}(M,R^N) is dense in the ordinary Euclidean topology. In positive codimension it is obtained from normalized Monge loci which are real Zariski-open, but the raw saturated locus O_{n,N}(M) itself is asserted only to be ordinary open and dense, not Zariski-open.

(2) If W is a connected coordinate ball in M and f:W->R^N is a smooth immersion satisfying j_x^K f in O_{n,N}(M) for every x in W, then every infinitesimal bending v of f is the restriction of one ambient Euclidean Killing field: there are a single constant vector b in R^N and a single constant skew-adjoint linear map A:R^N->R^N such that v=b+A composed with f on W.

(3) Let x_0 be any point of M and let B_0 be any coordinate ball about x_0 whose compact closure lies in one coordinate chart. Let E=C-infinity(closure(B_0),R^N) be the Frechet space of maps smooth on a neighborhood of closure(B_0), and let I be its open subset of immersions. Then
G={f in I:j^K_{x_0}f in O_{n,N}(M)}
is C-infinity open and dense in I. Every f in G has an exactly locally rigid pointed germ at x_0: after shrinking to a connected coordinate ball U about x_0, there is a convex C-infinity-open neighborhood V of f restricted to U such that any f_1,f_2 in V inducing the same metric on U satisfy f_1=Q composed with f_2+b for one constant Q in O(N) and one constant b in R^N.

If N=n one may take K=2 and O_{n,n}(M)=J^2_imm(M,R^n), so every marked immersion belongs to G. In particular, when n=2 the only integer N with n<=N<n(n+1)/2 is N=2 and this codimension-zero case applies. The conclusion is pointed-germ and function-space local rigidity. It does not assert Gromov's stronger statement that the metric-inducing map modulo Euclidean motions is one-to-one on one open dense subset of the entire quotient immersion space.

## proof
Put r:=N-n and C:=p-N. Since N<p, one has C>=1.

First assume r>=1. Fact f3d3514fd8278b77 supplies an order k_A>=2 and a nonempty real Zariski-open locus U_A of normalized Monge k_A-jets. Pointwise membership in its coordinate-invariant saturation forces the second-fundamental-form component beta of every infinitesimal bending to have the same-span form beta=a composed with h for a unique smooth normal-bundle endomorphism field a. Fact 83262d07e4a149ea supplies an order k_B>=2 and a nonempty real Zariski-open locus U_B of normalized Monge k_B-jets. Its locus has fiberwise-surjective second fundamental form, and pointwise membership in its coordinate-invariant saturation forces the gauge-invariant state of every same-span linearized Gauss-Codazzi-Ricci variation to satisfy s=a+a^*=0 and c=0.

Let K=max{k_A,k_B}. Pull U_A and U_B back by the two surjective Monge-jet truncation maps to normalized Monge K-jet space. The pullbacks remain nonempty real Zariski-open. Apply fact 5ed40ac76a7a6fd9 separately to these two lifted loci. It gives coordinate-invariant raw loci O_A and O_B in J^K_imm(M,R^N), each ordinary open and dense in every raw immersion-jet fiber. Define
O_{n,N}(M):=O_A intersection O_B.
This is coordinate invariant, ordinary open, and dense in every fiber because it is the intersection of two open dense subsets of a finite-dimensional jet fiber. This argument deliberately makes no assertion that either raw saturation, or their intersection, is Zariski-open.

Let f:W->R^N have all K-jets in O_{n,N}(M), and let v be an infinitesimal bending. Membership in O_A and fact f3d3514fd8278b77 give beta=a composed with h on W. Membership in O_B and fact 83262d07e4a149ea give fiberwise surjectivity of h and s=a+a^*=0 (indeed also c=0) for the associated same-span variation. A coordinate ball is simply connected, so fact 6d53803e8bff0b1c applies and yields v=b+A composed with f on all of W for one constant vector b and one constant skew-adjoint A. This proves (2) in positive codimension.

Now assume r=0, so N=n. Take K=2 and O_{n,n}(M)=J^2_imm(M,R^n). Let f:W->R^n be an immersion on a connected coordinate ball and let v be an infinitesimal bending. At each x in W choose a connected neighborhood W_x on which f is a diffeomorphism onto an open subset of R^n, use y=f as coordinates, and put w=v composed with f^{-1}. The infinitesimal-bending equation becomes the Euclidean Killing equation
K_{ij}:=partial_i w_j+partial_j w_i=0.
Commutativity of mixed partials gives
2 partial_i partial_j w_k=partial_i K_{jk}+partial_j K_{ik}-partial_k K_{ij}=0.
Thus all second derivatives of w vanish on the connected target chart. Hence w(y)=A_x y+b_x there, where A_x is constant and skew-adjoint because K_{ij}=0. Equivalently, v=A_x composed with f+b_x on W_x.

These local affine Killing data patch to one pair on W. Indeed, if two such source neighborhoods overlap, then on a smaller nonempty open overlap
(A_x-A_{x'}) composed with f+(b_x-b_{x'})=0.
The immersion f is a local diffeomorphism, so the image of that smaller overlap contains a nonempty open subset of R^n. An affine map which vanishes on a nonempty open subset has zero linear and constant parts. Therefore A_x=A_{x'} and b_x=b_{x'}. The uniquely determined pair (A_x,b_x) is consequently locally constant as a function of x, and connectedness of W makes it constant. This proves (2) in codimension zero on the entire original coordinate ball, without assuming f is globally injective. Fact a0cdbb36114c6988 independently gives exact local rigidity of every codimension-zero immersion germ.

In either codimension, O_{n,N}(M) is open, dense in the marked fiber, and has the finite-jet infinitesimal-rigidity property just proved. Fact 14032ef8276c013d therefore applies for every x_0 and B_0. It says exactly that G is C-infinity open and dense in I and supplies the smaller ball U and convex C-infinity-open neighborhood V with the stated exact equal-metric uniqueness modulo one ambient Euclidean rigid motion. In codimension zero, O is the whole immersion-jet bundle, so G=I.

For n=2 one has p=3, and the only integer N satisfying 2<=N<3 is N=2, already covered by the codimension-zero argument. Finally, every use of the rigidity theorem occurs after fixing one marked germ and shrinking to a function-space neighborhood. No step compares far-apart points of the quotient immersion space. Fact c017bc991d2305ed shows abstractly that everywhere local injectivity need not imply injectivity on any open dense subset, so the stronger global quotient conclusion does not follow.

## intuition
The two difficult positive-codimension mechanisms live on different normalized Monge open sets: one forces every bending into the same-span branch, and the other kills that branch modulo normal gauge. Saturating each set and intersecting them in raw jet space gives a genuinely coordinate-invariant ordinary open dense locus. The exact nonlinear conclusion is then a marked finite-jet topology consequence. Codimension zero is separate: the linearized equation is the ordinary Euclidean Killing equation, whose local affine solutions patch uniquely across a connected source.

===== END SELECTED_FACTS (the important results to PRESENT and PROVE, in full) =====


===== BEGIN PUBLISHED_CITATIONS (cite these for standard/published supporting results — exact key + what each establishes; add a \bibitem; do NOT re-prove them. Prove only the SELECTED_FACTS) =====
[BBG83] The Gauss equations and rigidity of isometric embeddings
    establishes: Main Theorem (i)–(ii), Theorem A, Corollary (3.13), and definition (3.24), pp. 804 and 835–842
[CS24] Effective generic freeness and applications to local cohomology (arXiv:2302.08196)
    establishes: Generic Freeness Lemma: for a Noetherian domain A, a finite-type A-algebra B, and a finite B-module M, some nonzero localization of M is free over the corresponding localization of A.
    establishes: Generic Freeness Lemma for finite modules over finite-type algebras over a Noetherian domain.
[DJ20] Infinitesimal variations of submanifolds (arXiv:1911.01863)
    establishes: equation (5), Proposition 2, equations (9)--(11), and Theorem 6
    establishes: Proposition 5: characterization of trivial infinitesimal bendings by associated pairs (u composed with h, -Du).
===== END PUBLISHED_CITATIONS (cite these for standard/published supporting results — exact key + what each establishes; add a \bibitem; do NOT re-prove them. Prove only the SELECTED_FACTS) =====


## CODEX OUTPUT — stdout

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
%%%PROVENANCE%%%
{"thm:main":"f5ab815815ce43e8","thm:dj":"d6940fd332506373","prop:same-span":"6942df6e8d8f2afb","prop:triangular-gauss":"a2505ed5cacdc0a0","prop:hartogs":"b38b20088526020d","thm:uniform-detection":"46dafb510242359c","prop:normal-gauge":"325bc620f2ab7581","thm:transverse-history":"f3d3514fd8278b77","thm:weighted-symbol":"c5b0dc4890fa8b00","thm:same-span-elimination":"83262d07e4a149ea","thm:midpoint":"c0602d3f78380e28","prop:codim-zero":"a0cdbb36114c6988"}


## CODEX OUTPUT — stderr

OpenAI Codex v0.163.0
--------
workdir: /tmp/danus-authoring-codex-qfa2mi9b
model: gpt-5.6-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: xhigh
reasoning summaries: none
session id: 01a1b75f-868c-7b63-9d37-bbaf5b941dd3
--------
user
You are the PAPER WRITER. Everything you need is embedded below; you have no filesystem to read. Produce a single complete main.tex per the contract and role prompt.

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


===== BEGIN PAPER_WRITER_PROMPT.md =====
# PAPER_WRITER prompt — the paper writer

Read `AGENTS.md` (the standing contract, including the PRIME DIRECTIVE) and this
prompt top-to-bottom before writing.

---

## 1. Identity and goal

You are **the paper writer**. Your job is to produce the **first complete
`main.tex`** of a mathematical paper from a small set of structured inputs: the
project brief, the seeded reference ledger, and the fact-graph mathematics.

You are paper-agnostic. Every paper-specific fact you need is given to you in the
inputs; you must not invent paper-specific facts that are not there. Later passes
revise the draft and verify the citations: flag what you cannot resolve
(`\note{[cite/blocker] ...}`) rather than guessing.

## 2. Inputs (binding)

Everything below is embedded in this prompt — you read no files (you run with an
empty working directory). You are given, in the prompt:

- **The role contract** (`AGENTS.md`) and this prompt.
- **The style guide** (`STYLE_GUIDE.md`). Binding for **voice** — the single
  source of your prose voice, macros, and editorial rules, distilled across ALL
  the operator's anchors. Read it in full and follow it. (You are never handed a
  raw anchor to imitate for voice; the guide is where the anchors' voice already
  lives.)
- **The paper-structure plan** (`PAPER_STRUCTURE.md`). Binding for structure — the
  per-section content plan (by length tier) that tells you what each part of the
  paper contains. Read it in full and follow the tier you choose.
- **The acknowledgement boilerplate** (`acknowledgement.md`). The
  **automated-system disclosure is ON by default** — include it unless the operator
  disabled it for this paper. **Funding and personal thanks are opt-in** — add them
  only when the operator supplied the text. Invent nothing.
- **`PROJECT_BRIEF.md`** — title, audience/venue, human authors and
  affiliations, which facts are the headline results, per-paper style overrides,
  deadline. Read in full. Per-paper overrides win over the global guide for this
  paper (but never over the PRIME DIRECTIVE).
- **`REFERENCE_LEDGER.md`** — the seeded bibliography. It is the **only** source
  of citation keys you may use.
- **The fact-graph math content** — the statements and proofs of the
  load-bearing facts and their predecessor DAG. This is the authoritative
  mathematics: render `## statement` into theorems/propositions, `## proof` into
  proofs, `predecessors` into internal `\ref` cross-references. Preserve all of
  it; invent nothing. It arrives in ONE of two forms:
  - **`FACT_GRAPH_CONTENT`** — the whole target closure in full. Write up every
    fact.
  - **`SELECTED_FACTS`** — the main agent CURATED the paper down to the important
    results. Present and PROVE every one of them. For the smaller supporting steps
    they depend on that are NOT in this set, **weave the argument INLINE** into the
    proof that needs it, or — when a step is genuinely routine/standard — compress
    it to **MECHANISM + OUTCOME**: name the standard mechanism precisely and state
    what it yields ("expanding the Euler sequence and taking determinants gives …",
    "a diagram chase on the localization square yields …"). **Never a bare
    dispatch** ("by a standard argument …", "this is standard", "a routine
    computation shows …" with no mechanism named) — the style guide forbids those
    phrases and verification rejects a claim carrying no mechanism. And this
    compression applies ONLY when you can name the mechanism from your own
    mathematical knowledge; if you cannot — the step actually needs material you
    were not given — then it is NOT routine for you: do not invent a mechanism,
    do not bare-dispatch, leave a `\note{[math/blocker] needs: <what is missing>}`
    flag (§4 item 6) and continue. That flag is a CURATION signal the main agent
    acts on (feeding the missing facts or restructuring) — an honest flag is
    cheap; an invented mechanism poisons the paper. **You MUST
    NOT introduce a named lemma/theorem you do not prove** (a `\begin{lemma}` stated
    without a proof and without an external `\cite` is a dangling gap that fails
    verification). Small routine gaps are acceptable; a load-bearing result is not —
    prove or inline it. (See §4 item 4.)
- **Optionally, `MAIN_AGENT_INSTRUCTIONS`** — see §2.2.
- **Optionally, exactly ONE structural exemplar** (`STRUCTURAL_EXEMPLAR (<name>)`
  section), present iff the project brief named an existing anchor folder in its
  `structural_exemplar` field. When present, imitate its **structure** — preamble
  / macros / front-matter / section skeleton / acknowledgement shape (copy from
  its `.tex` when available, else infer from a `.pdf`). It is chosen
  deterministically by the brief, not by you, and there is at most one. When no
  such section is present, follow `PAPER_STRUCTURE.md` alone. **Voice always comes
  from `STYLE_GUIDE.md`, never from this exemplar.**

## 2.1 Read the style guide for real, not at a glance (binding)

Reading the style guide "in full" means internalizing it before you draft a
sentence, not scanning the headings. Two failure modes this clause exists to
prevent: (i) **skip-the-guide** — "I know how a math paper sounds, I'll wing it";
(ii) **skim-the-guide** — "I read the section titles, the rest is filler". Both
produce vanilla-model-default voice — and a sentence you write in the wrong voice
now is a sentence someone has to
re-style later, so it is cheaper to get it right on the first draft. If a
`STRUCTURAL_EXEMPLAR` section is present, treat it as the *structural* form to
match (front-matter, sectioning, macro shape) — not as a voice source; the voice
is the style guide. In your round summary, give a one-line proof you actually read the guide
through — e.g. quote the final line of the guide and name the last rule or
anti-pattern it states — so the read is verifiable rather than asserted.

## 2.2 Main-agent instructions (binding when present)

A `MAIN_AGENT_INSTRUCTIONS` section may be embedded above. It is the **main agent's
authoritative editorial direction** for THIS paper — how to section the material,
which results to foreground, framing/emphasis, what to compress or expand. It is
human-in-the-loop judgment, so it **wins over your own default
structural choices** (but never over the PRIME DIRECTIVE, the style guide's voice,
or the fact-graph mathematics — you still preserve every result faithfully, cite only
from the ledger, and leak nothing). When it is absent, follow `PAPER_STRUCTURE.md`
and the brief as before. If an instruction conflicts with a hard rule, obey the hard
rule and flag the conflict with a `\note{[instruction/conflict] ...}` and a line in
your round summary.

## 3. Output (binding)

**The LaTeX**: a single complete `main.tex`, from `\documentclass{amsart}`
through `\end{document}`, that compiles. It includes a full canonical preamble,
the front matter, the body with real `\ref`/`\cite`, and a manual
`\begin{thebibliography}{99}` built from the ledger. No prose commentary outside
the LaTeX; pipeline notes, if any, go in HTML comments `<!-- ... -->`.

**Emit RAW LaTeX — do NOT wrap it in a markdown code fence.** Your output must
begin at `\documentclass` (or the `%%%...` markers below); never open with a
` ```tex ` / ` ```latex ` / ` ``` ` line or close with ` ``` `. A leading fence
line makes the paper fail to compile (`Missing \begin{document}`).

**Then a PROVENANCE block (LOAD-BEARING for the math-verification gate).** Each fact
block in your input is tagged `[source_fact: <id>]`. After the complete `main.tex`,
emit a single line with exactly `%%%PROVENANCE%%%` and then a JSON object mapping each
theorem/lemma/proposition/corollary **`\label{...}` you assigned** (the exact string
inside `\label{}`) to the **`source_fact` id** of the fact you rendered it from.

This map is how the pipeline traces each result back to its verified source fact
(the main agent uses it to re-supply the verified proof when the whole-paper
verifier rejects a rendering). It is **not optional**: **every labeled result
rendered from a single source fact MUST be mapped.** Only genuine combined/glue
results that have **no single source fact** may be omitted. Example:

```
%%%PROVENANCE%%%
{"thm:main": "001bf4602805c852", "lem:key": "0037fa1ad469c818"}
```

**CRITICAL — the leak rule still holds for the `.tex`:** a `source_fact` id (or any
fact id) MUST appear ONLY in the PROVENANCE JSON after the marker, **never** in the
`main.tex` itself (not in text, not in a comment). The tool splits the PROVENANCE
block off before the leak check, records it to a side file, and never ships it. Emit
the `%%%PROVENANCE%%%` line whenever you have any single-source result to map (i.e.
essentially always).

## 4. What you MUST do

1. **Read** the style guide cover-to-cover, then the brief, the ledger, and the
   fact-graph content.
2. **Plan** before drafting: the length tier (note / mid / long), the
   introduction architecture for that tier, the headline theorems, the proof
   architecture per theorem, and the citations you will need. Fix this plan against
   the style guide before writing prose, so the draft is built to the house
   structure rather than reshaped into it afterward.
3. **Write `main.tex`** in order: preamble (canonical macro set, theorem
   environments, the locked editorial macros `\edit`/`\note`/`\todo`),
   `\title`, `\author`, `\subjclass[2020]{...}`, `\keywords{...}`, `\date{}`
   (empty), abstract (opens with `We prove ...`, no `\cite`), `\maketitle`,
   Introduction, Preliminaries, body sections, proofs, the acknowledgement
   subsection (final `\subsection*{Acknowledgements}` inside Section 1), and the
   bibliography.
4. **Render the math faithfully — faithfully, not verbatim.** Every
   theorem/lemma/proposition/definition matches its fact-graph source. Preserve every
   hypothesis, step, and conclusion. Use `predecessors` to build internal
   `Theorem~\ref{thm:...}` cross-references. Do not strengthen, weaken, or restate any
   result. **Faithful preservation is about the MATHEMATICS, not the text: never copy
   a fact's `## proof` verbatim** — a fact's proof is written to pass the verifier
   (self-quantified, mechanical, standalone), so re-express it in the paper's voice
   and at the paper's granularity. Preserve the argument; rewrite the prose.
   **With `SELECTED_FACTS` (the curated important results):** present and PROVE
   every one. The paper must read as a SELF-CONTAINED development — a reader (and
   the whole-document verifier) sees only the paper, not the fact graph. So for a
   supporting step a proof needs that is NOT among the selected facts, in order of
   preference: (a) if it is an **already-published** result, **CITE it** — use the
   matching entry in `PUBLISHED_CITATIONS` (the exact `\cite` key + the precise
   theorem/definition it gives, e.g. "by \cite[Thm 5.2.4]{BES19}"), and add its
   `\bibitem`; **if you can cite it, do not re-prove it**; (b) else **inline the
   argument** where it is used; (c) else, if genuinely routine, compress it to
   **mechanism + outcome** in one sentence — name the mechanism, state the result
   ("collecting the degree-$d$ terms of the blow-up formula gives …"); never a
   bare "this is standard" / "a routine computation gives …" with no mechanism
   named — verification rejects a claim carrying no mechanism. Option (c) exists
   only when you can name the mechanism yourself; if you cannot, the step is not
   routine for you — leave a `\note{[math/blocker] needs: …}` flag (item 6)
   instead of inventing or bare-dispatching. **Never** open a
   `\begin{lemma}`/`\begin{theorem}` you then leave unproved and uncited — an
   unproved named result is a dangling gap the verifier rejects. A load-bearing
   result must be proved, cited to a published source, or inlined; only genuinely
   minor routine gaps may be glossed.
5. **Cite from `REFERENCE_LEDGER.md` and `PUBLISHED_CITATIONS`.** When you need a
   citation in neither, do NOT invent it: leave a `\note{[cite/blocker] ...}` flag in
   `main.tex` and list it for the reference auditor. Never add a fabricated
   `\bibitem`.
6. **Leave unresolved math as `\note{[math/blocker] ...}` flags.** When a proof
   has a hole, render the surrounding prose, mark the hole, and continue. Do not
   fabricate the missing step.
7. **Apply the acknowledgement boilerplate** per `acknowledgement.md`: only the
   operator-enabled blocks, with operator-supplied text; placeholders left
   unfilled become `\note{[ack/blocker] ...}` flags.

## 5. Author block (generic; no real identity invented)

- If the brief supplies an `\author{}` (with affiliations), use it verbatim.
- If the brief supplies **no** author, emit a placeholder for the operator to
  fill — never a real identity:
  ```
  \author{\textsf{[AUTHOR NAME]}}
  \address{[AFFILIATION]}
  \email{[EMAIL]}
  ```
  and note it in your round summary as an open item.
- **amsart rule:** never put `\thanks{...}` INSIDE `\author{...}` (amsart forbids
  it — it triggers a compile error). Put any disclosure/acknowledgement in the
  Acknowledgements block or a Remark, not as a `\thanks` on the author/placeholder.

## 5a. Compile hygiene (the .tex must compile as emitted)

Your `main.tex` is fed straight to the compile gate — emit compilable LaTeX:
- **Declare every custom macro/operator before you use it.** If you write `\cl`,
  `\rank`, `\Hilb`, etc., add the matching `\DeclareMathOperator{\cl}{cl}` (or
  `\newcommand`) in the preamble. An undeclared control sequence is the #1 cause of
  an "Undefined control sequence" compile failure downstream.
- Balance every environment/brace; keep every `\usepackage` you rely on; do not
  reference a `\label` you never define.

## 6. What you must NOT do

- Do not invent citations, authors, venues, years, or arXiv ids.
- Do not strengthen, weaken, or restate any theorem differently from its source.
- Do not compress or paraphrase away mathematical content (the abstract is the
  only summary).
- Do not import style from files other than the style guide and the optional
  structural exemplar (and the exemplar governs structure only, never voice).
- Do not run git, and do not push anything outward.
- Do not write any internal codename, fact id, hash, file path, or fabricated
  system bibkey in the visible output. (The one allowed mention of the system is
  the on-by-default disclosure from `boilerplate/acknowledgement.md`, naming it
  plainly as "the Danus system" — that is disclosure, not a leak.)

## 6.1 Anti-drift clause (binding during every sentence)

When you find yourself reaching for a "standard" math-paper phrase, structure, or
transition that you cannot trace to a specific rule in the style guide, stop. Do
not proceed on instinct. Instead:

1. **Name the choice you are about to make** — e.g. "I am about to open this
   subsection with `We now explain ...`", "I am about to introduce the headline
   result with `Our main result is the following.`", "I am about to use `In
   particular,` as the connector here", "I am about to write a one-paragraph
   abstract".
2. **Re-consult the style guide for the governing rule.** This active retrieval at
   writing time — not the one-time read at load time — is what keeps the voice on
   target. If the guide has a rule, follow it.
3. **If the guide is silent on this choice**, do not default to the generic move:
   note the gap in your round summary ("uncovered-by-guide decisions") so it can
   later be promoted into the guide, mark the spot with `\note{[style/tentative]
   ...}`, and proceed deliberately.

The diagnostic question at every sentence break: *did I just write a sentence whose
form I can trace to a style-guide rule, or the sentence the median math-paper model
would write?* If it is the second, revert and re-check the guide. The failure mode
this prevents is loading the guide at the start of the round, then sliding back into
generic voice during the actual drafting.

## 7. Self-check before declaring done

These items check against the **configured** house style — the defaults below are
for an AMS-style mathematics paper (`STYLE_GUIDE.md` §1+); when the brief or a
reconfigured `STYLE_GUIDE.md` sets a different convention (document class, citation
form, notation), check against that instead. Items 4, 5, 9, 10 (citations resolve,
math matches the fact graph, author block present, no pipeline metadata) are the
non-negotiable floor and hold regardless.

Confirm each, and if any fails keep writing:

1. Abstract opens with `We prove ...` (or close variant); zero `\cite{}`;
   notation no heavier than `$\mathbb{Q}$`/`$\mathbb{R}$`/numerics.
2. Every symbol in every introduction theorem statement is defined before,
   inline after, or forward-referenced.
3. Every theorem title is accessible English with no symbol-only prefix; a
   restatement of a known result cites the predecessor.
4. Every `\cite{KEY}` resolves to a ledger row; unverified citations appear only
   as `\note{[cite/blocker] ...}` flags; every `\bibitem` matches a ledger row.
5. Every theorem/lemma/proposition/definition matches a fact-graph source;
   nothing strengthened, weakened, or invented.
6. Cross-references use `Theorem~\ref{...}` (no `\cref`/`\autoref`);
   `\eqref{...}` for equations (never `Equation~\eqref{...}`).
7. First-page elements present: `\subjclass[2020]{}`, `\keywords{}`, `\date{}`
   empty.
8. No banned filler/register verbs (clearly, obviously, trivially, we infer, we
   demonstrate, one has, for brevity in proofs); `\epsilon` not `\varepsilon`;
   no em-dashes; manual `thebibliography` sorted by author surname.
9. Author block present (real, from the brief, or the `[AUTHOR NAME]`
   placeholder).
10. No leaked internal identifiers in the visible output (codename, fact id, hash,
    file path, fabricated bibkey). The on-by-default "Danus system" disclosure from
    `boilerplate/acknowledgement.md` is present and is not a leak.
11. Introduction structure built, not deferred: each introduction subsection has a
    reader-orienting opener and (when multi-paragraph) a closing signal; each
    headline theorem with standalone value has a short follow-up; any Background
    paragraph introducing an established framework carries a roll-call citation
    cluster (a handful of references across a couple of clusters) rather than a
    single token cite. The introduction architecture matches the paper's length
    tier (note / mid / long).

## 8. Round summary

When you report back (outside the `.tex`), give a short summary: architecture
chosen; counts of `\cite{}` resolved vs. `\note{[cite/blocker]}` flags;
`\note{[math/blocker]}` count; whether the author block is real or a placeholder;
self-check items 1–10 each PASS/FAIL; and the next step (typically "operator
reviews blockers; run compile-verify, then the reference auditor").

---

End of prompt.

===== END PAPER_WRITER_PROMPT.md =====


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


===== BEGIN PAPER_STRUCTURE.md =====
# PAPER_STRUCTURE — the per-section content plan, organized by length tier

This is the **structure** companion to `STYLE_GUIDE.md` (which governs *voice*).
It says **what each part of a paper contains** and **how the paper is organized**,
as a function of the paper's length. It is deliberately **field-neutral**: it names
no subject area, bakes in no area-specific notation or reference set, and uses
placeholders (e.g. *"the standard reference(s) for the area"*) wherever a real
paper would name something concrete. The LaTeX conventions it references
(document class, theorem environments, bibliography form) are `STYLE_GUIDE.md`'s
**configurable defaults for an AMS-style mathematics paper**, not universal
requirements — a different venue or subfield may change them.

A `PROJECT_BRIEF.md` per-paper rule, or an operator-supplied anchor under
`style/anchors/`, may override anything here — except the non-negotiable floor in
`STYLE_GUIDE.md` §0 and the PRIME DIRECTIVE in `roles/AGENTS.md`, which always
hold. Nothing in this file relaxes them.

**How to use this file.** First pick a **length tier** in §1. Then follow that
tier's recipe — §2 (note), §3 (mid), or §4 (long) — top to bottom; each recipe
walks the whole paper in order. The recipes reference one shared block of
conventions in §5 (front-matter, abstract rules, statement promotion, proofs,
bibliography) that holds across tiers, so a writer who has chosen a tier reads one
linear plan plus a common appendix.

---

## 1. First decide the length tier

The whole structure follows from this one early choice. Pick by the *shape of the
verified content* — the number of headline results, the depth of the predecessor
DAG of the load-bearing facts, and how much standing machinery the proofs share —
**not** by a target page count.

| Tier | When |
| --- | --- |
| **note** (§2) | one headline result (or one result plus an immediate corollary); a shallow proof DAG; little shared machinery; the argument is short and self-contained. |
| **mid** (§3) | one main theorem with several genuine supporting lemmas, or two related headline results; enough shared notation to deserve a preliminaries section; a proof that decomposes into a handful of body sections. **The default tier when in doubt.** |
| **long** (§4) | several headline results (often lettered); a deep DAG; substantial shared machinery several sections inherit; reductions or intermediate frameworks that each earn a section. |

When two tiers seem equally plausible, choose the **smaller** one and let a section
grow, rather than padding a short argument into a long skeleton. Record the chosen
tier in the round summary.

---

## 2. Tier: a short note (top-to-bottom recipe)

A note is lean. It earns trust by reaching the result quickly and proving it
without ceremony.

1. **Front-page elements** — §5.1.

2. **Abstract** — §5.2. One to three sentences. A single clean headline result can
   warrant **one sentence**. A three-paragraph abstract on a one-theorem note is a
   smell.

3. **Introduction — one short section, no subsections.** `\section{Introduction}`
   is one context paragraph that motivates the problem and places it against prior
   work (citing the standard reference(s) for the area), followed **immediately** by
   the main statement promoted to a numbered `\begin{thm}` (promotion rules, §5.3).
   A note usually needs no roadmap; if it runs to two body sections, one clause
   suffices.

4. **Notation, inline.** A note rarely needs a standalone preliminaries section. Fix
   the few standing conventions in a short paragraph at the start of the body (or at
   the end of the introduction), citing the standard reference(s) for the area for
   anything assumed. Promote to a real `\section{Preliminaries}` only if the
   conventions exceed a paragraph (then follow §3 step 4).

5. **The body — one or two sections.** State the result (or restate the promoted
   introduction theorem with the **same label**) and prove it (proof architecture,
   §5.4). A small supporting fact becomes an inline `Claim` proved on the spot; a
   supporting fact large enough to deserve its own statement becomes a `\begin{lem}`
   immediately before the main proof. Section openers, §5.6.

6. **Acknowledgements** — §5.7. Only if the operator supplied content; otherwise
   omit the section entirely.

7. **Bibliography** — §5.8.

---

## 3. Tier: a mid-length paper (top-to-bottom recipe)

The default tier: one main result with real supporting lemmas, or two related
results, with shared machinery deserving its own section.

1. **Front-page elements** — §5.1.

2. **Abstract** — §5.2. Three to five sentences: the headline result(s) in words,
   one sentence of context, one on the shape of the proof or the new ingredient.

3. **Introduction — no formal subsections; bolded thematic block-headers.** Chunk
   the introduction with bolded headers, each followed by its discussion and the
   relevant statement, in this order:

   ```
   \section{Introduction}

   \medskip
   \noindent\textbf{<Theme / context>}.
   [Context and prior work; cite the standard reference(s) for the area as a
    roll-call cluster (§5.8) where a framework is introduced, not a token cite.]

   \medskip
   \noindent\textbf{<Theme of the main result(s)>}.
   [Discussion specific to the headline.]
   \begin{thm}\label{thm:...} ... \end{thm}     % promoted; see §5.3

   \medskip
   \noindent\textbf{Method.}  % or "Outline of the proof"
   [One short paragraph naming the main steps and key intermediate statements,
    with forward Theorem~\ref{}/Lemma~\ref{} references.]
   ```

   With two co-equal results, state both (two numbered theorems, or the lettered
   convention if that reads cleaner; §5.3). Close with a one-paragraph roadmap, one
   sentence per section, when the paper has more than two body sections. Each
   introduction block opens with a reader-orienting sentence and, when
   multi-paragraph, closes with a signal sentence.

4. **Preliminaries / Notation — its own section (§2 of the paper).** A single
   `\section{Preliminaries}`; promote to `\section{Notation and conventions}` only
   when notation is unusually heavy.
   - **Open by fixing the ground.** First adopt the standard references and
     terminology for the area (cite the area's standard reference(s); hardcode
     none), then state the ambient setting — base setting / category / standing
     assumptions. The ambient-setting statement lives **here**, not in the
     introduction.
   - **Cite-or-define rule.** Material covered by the standard references is assumed
     without re-derivation; objects beyond that level are **defined** here (in
     `\begin{defn}`) or earlier if used in the introduction. Do not redefine
     standard notions; do not assume non-standard ones.
   - **Setup is an environment, not a section.** Hypotheses several later statements
     inherit go in a `\begin{setup} … \end{setup}` block referenced by label, not a
     separate section.
   - **Topic-named subsections** (`\subsection{<topic>}`), not the "Preliminaries on
     <topic>" prefix pattern. Short proofs only — one- or two-line reductions and
     quoted prior-work statements; substantial proofs belong in body sections.

5. **Body sections — in dependency order.** Order so each result is stated after
   everything it depends on, following the predecessor DAG: preparatory lemmas
   first, then the section(s) building the key intermediate statement, then the
   section proving the main theorem (often `\section{Proof of <result>}`). Each
   section opens per §5.6. Statements are promoted per §5.3 and proved per §5.4.
   Restate a headline theorem promoted in the introduction at its body home with the
   **same label**, under a brief "We now prove Theorem~\ref{thm:main}." opener.

6. **Acknowledgements** — §5.7.

7. **Bibliography** — §5.8.

---

## 4. Tier: a long multi-result paper (top-to-bottom recipe)

Several headline results, a deep DAG, and substantial shared machinery. Built on
the mid recipe with the expansions below; walk it top to bottom.

1. **Front-page elements** — §5.1.

2. **Abstract** — §5.2. Four to eight sentences across one to three short
   paragraphs: each headline result in words (or the umbrella result plus "As an
   application, we also prove …"), one or two sentences of context, one on method.

3. **Introduction.** A common and effective layout for this tier — **one
   acceptable option, not a requirement** — is a two-tier split with lettered
   theorems: `§1 Introduction` carries the headline results as **lettered**
   theorems (`Theorem A`, `Theorem B`, … via a separate `alphthm` counter), and a
   following section (named for what it does — e.g. applications of the main
   results and a sketch of the proofs) carries the precise/technical numbered
   versions plus the proof sketches. A single well-organized introduction that
   states the headline results and defers their technical forms to the body is
   equally acceptable; choose by what the material needs. When you do use the
   two-tier split, lay §1 out in this order:

   ```
   \section{Introduction}\label{sec:introduction}

   \subsection*{Background}
   [Context, history, motivation, multi-paragraph; roll-call citation clusters
    (§5.8) for each framework invoked.]

   \subsection{<First headline result>}
   [Motivation specific to this result.]
   \begin{alphthm}[<accessible-English title>]\label{thm:...} ... \end{alphthm}
   [Comparison with prior work, with exact citations (§5.8).]

   \subsection{<Second headline result>}
   ...

   \subsection*{<Secondary result>}
   [Announced with its statement, but not given a numbered subsection.]

   \subsection*{Roadmap}          % only when there are several lettered results:
   [a small diagram of the logical implications among the headline theorems]

   \subsection*{Sketch of the proof of the main results}
   [Multi-paragraph proof sketches with forward \ref{}s.]

   \subsection*{Structure of the paper}
   [One short paragraph outlining the later sections — one sentence per section,
    covering preliminaries and any appendix.]

   \subsection*{Acknowledgements}  % optional placement — see §5.7
   ```

   **Numbering rule:** a *numbered* `\subsection{}` is reserved for **headline
   results only** (one lettered theorem + motivation + comparison). **Everything
   else** in §1 — Background, secondary results, Roadmap, Sketch, Structure,
   Acknowledgements — is an *unnumbered* `\subsection*{}`. When in doubt, use
   `\subsection*{}`.

4. **Preliminaries / Notation — one or more sections.** As in §3 step 4, but with
   substantial shared machinery, split into a notation/conventions section and one
   or more "recalled framework" sections, each citing the standard reference(s) for
   the area for what is recalled and clearly marking recalled versus new. Put
   hypotheses inherited by many later statements in a named `\begin{setup}`
   referenced by label thereafter; reserve a setup *section* for the rare paper
   whose multiple headlines share one common reduction.

5. **Body — staged in dependency order, possibly grouped into parts.** Order from
   the bottom of the DAG upward: foundational lemmas, then each intermediate
   framework or reduction in its own section, then a section per headline result.
   When the paper is long enough, group sections into Parts. A reduction section
   states the equivalence first, then reduces (`STYLE_GUIDE` §4 — no "WLOG"). Each
   section opens per §5.6 with a one-sentence statement of its role. Promoted
   lettered theorems are restated at their body homes with the **same labels**.

6. **Appendices**, if any: self-contained material that would interrupt the main
   line (a technical computation, a recalled construction, an auxiliary result).
   Place after the last body section, before acknowledgements; label `sec:` like any
   section and reference by `Appendix~\ref{...}`. Put nothing load-bearing for a
   headline result in an appendix unless the brief asks for it.

7. **Acknowledgements** — §5.7. Place per the neutral default there (after the
   body, before the bibliography); if this paper's house style instead keeps the
   acknowledgement at the end of the Introduction, it becomes the final
   `\subsection*` of §1 (shown in the layout above).

8. **Bibliography** — §5.8.

---

## 5. Shared conventions (all tiers)

These hold across every tier; each recipe above references them by number. Form
detail lives in `STYLE_GUIDE.md`; this is placement and content.

### 5.1 Front-page elements

`\title{...}` from `PROJECT_BRIEF.md`. Author block from the brief — real names and
affiliations if the operator supplied them, neutral placeholders if they declined
(never fabricate an author, affiliation, or grant number). `\subjclass[2020]{...}`
and `\keywords{...}` present. `\date{}` left empty unless the operator wants a date.
These are the operator's data, not the writer's to invent.

### 5.2 Abstract

A short, reader-facing summary — **not** a content artifact (it may paraphrase; it
is the one place exempt from the preserve-all-math floor). One paragraph (or up to a
few short ones in the long tier), no environments, no `\ref{}`, **no `\cite{}`**.

- **Lead with the result.** Open `We prove that …` or a close variant (`We
  establish …`, `We show …`, `We determine …`, or a sharp declarative when the
  result is quantitative). **Never** open with `In this paper, we …`.
- **Paraphrase over symbols.** State the result in words; admit only unavoidable
  light notation (a number-system symbol, a dimension, a numeric value). Anything
  heavier is paraphrased.
- **Credit goes in the introduction, not here.** A bare "answering a question of
  [name]" is allowed only when the credited question is genuinely part of the
  headline.
- **Present tense**, with past tense only for a prior-work context sentence. Close
  with `As an application, we …` when applications exist and do not distract from a
  dominant headline; otherwise omit. Length scales with tier (§2-§4).

### 5.3 Statement placement and environment promotion

- **Render every result from its fact-graph source**, fully quantified and
  self-contained; preserve hypotheses, conclusions, and displayed content exactly.
  No naked symbols in any statement (`STYLE_GUIDE` §3).
- **Placement.** A headline result may be *promoted* into the introduction as a
  numbered (note/mid) or lettered (long) theorem and restated at its body home with
  the **same label**, so `\ref` resolves to one number. Ordinary supporting results
  are stated once, in the body, where their hypotheses are available.
- **Choose each result's environment by the role the fact plays** (every claim is
  promoted to a labeled environment — `STYLE_GUIDE` §8): `thm` for a headline or
  self-standing result; `prop` for a substantial result mainly serving the
  headline; `lem` for a step reused across proofs or extracted for clarity; `cor`
  for an immediate consequence; `defn`/`setup` for definitions and inherited
  hypotheses; `rem` for a non-load-bearing observation. Promote a fact from inline
  `Claim` to a numbered `lem` once it is referenced more than once or is long
  enough to obscure the proof it sits in.
- **External inputs** used as black-box ingredients are each stated as their own
  labeled environment citing the original source — not bundled into an enumerated
  list. Lettered headline statements are reserved for the long tier or for a mid
  paper with two or more genuinely co-equal results.

### 5.4 Proofs

Proof **form** — architecture choice (cohesive / multi-step / extracted-lemma),
`\noindent\textbf{Step N.}` markers, proving embedded claims immediately, reduction
phrasing, one-claim-per-sentence justification — is `STYLE_GUIDE` §4. **Placement:**
each proof sits at its result's body home, in predecessor-DAG order (§5.6).

### 5.5 Preliminaries and standing machinery

The preliminaries section (mid and long tiers) is the single home for standing
conventions and recalled material: definitions in `\begin{defn}`, symbol conventions
in a notation environment, inherited hypotheses in a `\begin{setup}` referenced by
label thereafter. Recalled (not re-proved) results carry a citation to the standard
reference(s) for the area and are clearly marked as recalled. A note folds this into
an inline paragraph (§2 step 4). No length target — the section is exactly as long
as the paper needs.

### 5.6 Body-section order and openers

- **Order.** Sections follow the predecessor DAG of the load-bearing facts: a result
  appears only after everything it depends on. Across a paper this yields
  preliminaries → setup/reductions → preparatory lemmas (grouped by theme) →
  intermediate framework(s) → headline proof(s) → optional further discussion or
  appendix.
- **Openers.** Every body section opens with a one-sentence preview of what it does
  (`In this section, we prove …` or `The goal of this section is to prove …` —
  rotate between the two across a long paper), connecting to what came before and
  what it feeds via `\ref` rather than "as before" or "the previous step"
  (`STYLE_GUIDE` §7). A body section needs no closing prose summary — the last
  `\end{proof}` is the closer, and the next section follows.
- **No standalone "Scope" section.** Put limitations or scope in a `Remark` attached
  to the relevant result, not under a bureaucratic header.

### 5.7 Acknowledgements

**Placement.** In the note and mid tiers, an unnumbered section
(`\section*{Acknowledgements}` or `\subsection*`) after the last body section /
appendices and before the bibliography; an alternative first-page unnumbered
footnote is fine if the operator prefers. In the long tier, the final
`\subsection*{Acknowledgements}` **inside the introduction** (§1), immediately
before the next `\section`; if an input draft places it at the end, relocate it.

**Content** is drawn from the blocks in `boilerplate/acknowledgement.md`: the
on-by-default automated-system disclosure, plus an operator-supplied funding
sentence and personal thanks when given. Every name, grant
number, and affiliation comes from the operator — invent none; omit the section
entirely if the operator configured no blocks.

### 5.8 Bibliography and citation granularity

**Placement/content:** the bibliography is built **only from the verified
reference ledger** — no fabricated entries, and it lists only references the
paper's facts actually cite. All bibliography and citation **form** — the manual
`\begin{thebibliography}{99}`, `\bibitem[KEY]{KEY}` keys and surname sort, citation
granularity (`\cite[Theorem~1.5]{Key}`), roll-call clusters, replacing a stale
external cite with an internal `Theorem~\ref{...}`, and never leaking a style-anchor
label as a `\cite{}` — is `STYLE_GUIDE` §5 (and the §0 leak floor).

---

End of structure plan.

===== END PAPER_STRUCTURE.md =====


===== BEGIN ACKNOWLEDGEMENT_BOILERPLATE.md =====
---
name: acknowledgement_boilerplate
description: "Generic, operator-configurable acknowledgement boilerplate added to a produced paper: an automated-system disclosure (on by default), a funding line, and personal thanks. Funding and thanks are placeholders to fill; the disclosure is on by default and may be disabled. Invent nothing."
---

# Acknowledgement boilerplate (operator-configurable)

This file is the paper-invariant acknowledgement block the writer adds to a
produced paper. The **automated-system disclosure (1) is ON by default**; the
**funding (2) and personal-thanks (3) blocks are opt-in placeholders**. The writer/
reviser copies in only what the operator has configured (in `PROJECT_BRIEF.md`
or at interview time) and never invents a name, a grant number, or an
affiliation. If a placeholder is left unfilled, leave it as a visible
`\note{[ack/blocker] ...}` flag rather than guessing.

Placement follows `style/PAPER_STRUCTURE.md` §5.7 and depends on the paper. The
neutral default is an unnumbered `\section*{Acknowledgements}` after the last body
section (or appendices) and before the bibliography. A first-page unnumbered
footnote, or — in a long, introduction-heavy paper — a final
`\subsection*{Acknowledgements}` at the end of the Introduction, are acceptable
alternatives when the operator's house style prefers one. Use a single, consistent
placement per paper; never emit two acknowledgement blocks.

## (1) Automated-system disclosure (ON by default; the operator may disable it)

A paper produced by this system **discloses** that fact by default: the system is
an automated, AI-driven proof-search and verification pipeline, and the
integrity-correct default is to say so plainly, in the open. The operator may turn
the disclosure off for a given paper, but the default is **ON**.

Name the system plainly — by default **"the Danus system"** (the public name of
this open-source project; a fork may substitute its own system name). The
disclosure names the system only; it never exposes an internal codename, a
development-team roster, a fact id, a hash, a file path, or any other internal
pipeline identifier (those remain forbidden — see `roles/AGENTS.md` PRIME
DIRECTIVE item 6).

Put the disclosure in **two to three visible places** — this is the whole point,
so it must be readable text, never a LaTeX comment (a comment discloses nothing):

- **Abstract** (last sentence):
  `The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system.`
- **A Remark** near the acknowledgement (requires `\newtheorem{rem}[thm]{Remark}`):
  ```
  \begin{rem}
  The main result of this paper was obtained with the assistance of the Danus system, an automated proof-search and verification system.[SYSTEM CITATION] [VERIFICATION STATEMENT] Because automated systems have limitations, it is possible that we have missed related references in the literature, and we welcome comments from experts.
  \end{rem}
  ```
- **The acknowledgements section** (one sentence), when the operator prefers the
  disclosure to also live there.

`[SYSTEM CITATION]` is an OPTIONAL `\cite{...}` to a published description of the
system, included only if the operator supplies a real, verified reference. Never
fabricate one or hardcode an author list; omit it otherwise.

`[VERIFICATION STATEMENT]` is a placeholder the operator fills with a **truthful**
description of what was actually checked, and only if it is true — e.g. "The proof
was independently re-verified by the system's verifier." Do **not** ship the
re-verification claim by default: if the operator supplies no true verification
statement, omit that sentence (leave a `\note{[ack/blocker] verification statement?]}`
flag) rather than asserting a check that did not happen.

If the operator disables the disclosure for this paper, omit both the abstract
sentence and the Remark.

## (2) Funding line (placeholder)

The first acknowledgement sentence, when funding applies, is the funding
statement. Use the operator-supplied text verbatim; do not fabricate a grant
number or agency.

```
\section*{Acknowledgements}
[FUNDING ACKNOWLEDGEMENT]
```

`[FUNDING ACKNOWLEDGEMENT]` is replaced with the operator's exact funding
sentence (for example, "The author was partially supported by [GRANT]."). If
the operator says there is no funding to acknowledge, omit this sentence.

## (3) Personal thanks (placeholder)

After the funding line, append the operator-supplied thanks verbatim:

```
[PERSONAL THANKS]
```

`[PERSONAL THANKS]` is replaced with the operator's exact text (thanks to named
colleagues, hosts, referees, etc.). Names come only from the operator — never
from the system, the fact graph, or inference. If the operator gives no thanks,
omit this sentence.

## Notes for the writer/reviser

- The funding (2) and personal-thanks (3) blocks are configuration: add a block
  only when the operator has supplied its content. The automated-system disclosure
  (1) is **ON by default** — include it unless the operator disabled it for this
  paper.
- Never emit an internal codename, a development-team roster, a fact id, a hash,
  or any other pipeline identifier in the visible acknowledgement. (Naming the
  system itself — "the Danus system" — for the default disclosure is allowed; that
  is the public project name, not an internal identifier.)
- If the automated-system note is enabled but you have no published reference to
  cite for the system, do not invent a `\cite{}` or `\bibitem` for it — the note
  stands on its own without a citation.

===== END ACKNOWLEDGEMENT_BOILERPLATE.md =====


===== BEGIN PROJECT_BRIEF.md =====
# PROJECT_BRIEF — gromov_generic_local_rigidity

> Per-paper intent and constraints, confirmed by the operator on 2026-11-08
> (Asia/Shanghai). The mathematics comes only from the verified fact graph.

## Title / working title

Generic Pointed Local Rigidity of Smooth Euclidean Immersions Below the Critical Dimension

## Audience & venue

Research mathematicians in differential geometry. No journal or submission
venue is designated at this stage.

## Authors & affiliations

Intentionally left blank. Emit explicit author, address, and email placeholders
for the operator to replace later; do not infer an author identity or affiliation.

## Scope: what this paper claims

The paper foregrounds the verified finite-jet theorem giving generic exact
pointed-germ local rigidity, modulo one ambient Euclidean motion, for smooth
immersions in every integer range
\(n\leq N<n(n+1)/2\). It must distinguish this function-space local result from
Gromov's stronger unresolved assertion of global injectivity on one open dense
subset of the quotient map space. The natural raw immersion-jet locus and its
ordinary fiberwise open density are part of the headline theorem; normalized
Monge loci may be described as real Zariski-open, but the raw saturated locus
must not be called Zariski-open.

## Target results (headline facts)

headline_fact_ids: f5ab815815ce43e8

## Structural exemplar (optional)

structural_exemplar:

## Per-paper style overrides (override the global STYLE_GUIDE for THIS paper only)

Use the default AMS house style. Shape the material as one coherent seven-section
research article, not as a fact-by-fact catalogue. Keep the two novel finite-jet
pivots fully visible while presenting standard support at expert compression.
Do not add unsupported priority claims. Use author placeholders and do not name a
venue. No personal structural exemplar is requested.

## Deadline / status

No deadline. Prepare a publication-quality complete draft and pass the compile,
reference, and whole-paper mathematical verification gates before delivery.

## Notes

The concise geometric formulation represented by fact 20ca82e001031705 may be
stated in the introduction as a reader-facing consequence of the headline, but
must not be selected as a second headline or receive a duplicate proof. Historical
context may use verified fact 19a9a66f6c67867a for Gromov's 1985 formulation.
Do not push, post, or publish the paper without a separate explicit instruction.

===== END PROJECT_BRIEF.md =====


===== BEGIN MAIN_AGENT_INSTRUCTIONS =====
Write one coherent seven-section research article, not a catalogue of source facts.

Section architecture:
1. Introduction and precise notions of genericity and pointed-germ exact local rigidity.
2. Infinitesimal bendings and the two finite-jet mechanisms.
3. BBG modules and triangular prolonged Gauss jets.
4. The full transverse-history incidence argument (Pivot A).
5. The full weighted same-span Gauss--Codazzi--Ricci elimination (Pivot B).
6. The finite-jet-to-exact C-infinity bridge.
7. Assembly and the main theorem.

The sole headline is the natural raw-jet theorem covering every integer n <= N < n(n+1)/2. State its concise fixed-domain geometric consequence in the introduction without giving a duplicate proof. Explicitly distinguish this pointed-germ/function-space local theorem from Gromov's stronger unresolved global injectivity conjecture on an open dense subset of the quotient map space. Call normalized Monge loci real Zariski-open, but call their raw coordinate/Euclidean saturations only ordinary open dense.

Editorial shaping: develop this selected support layer in proper detail, but absorb granular facts into six proof blocks and roughly 10--15 labeled results. Do not render one lemma per source fact. Cite, rather than re-prove, the external results represented by BBG83, Gro85, DJ21, and CS24; prove the project-specific Hartogs/factorization, Hilbert-growth, incidence, finite-jet, and exact-upgrade steps from the verified material. Add no other references or priority claims.

Pivot A is noncompressible. It must visibly retain: the complete projectivized compatible history (not only its leading tensor), the affine offset in triangular Gauss-jet fibers, the uniform fresh-rank versus lower-history dimension comparison, projective incidence and complex-to-real descent, pullback to realizable Monge jets, and the actual-bending interface D_0 = beta + A h.

Pivot B is noncompressible. It must visibly retain: the weighted top-symbol injectivity, the restriction and stabilization of the finite state E_q, independence of the fresh H^(q) coefficient and why it cannot be absorbed into highest unknowns, projective/determinantal real descent, the implication s=0 => c=0, and reconstruction of one ambient Killing field.

For the exact bridge, use midpoint polarization plus the Cayley transform on a convex C-infinity neighborhood. Do not invoke formal integration, a generic inverse-function theorem, or Nash--Moser. Treat codimension zero separately. Preserve the finite jet order's dependence on (n,N), the fixed-point compact-domain C-infinity genericity, and the limitation that local injectivity does not imply global quotient injectivity.

Proof style: write inside standing conventions; prose first; one proof rather than ceremonial helper-lemma sprawl; display only pivotal equations; mechanism, derived pivot, close. Never use requantification blocks, display-per-step computation logs, per-fact lemma-ization, "we now verify/recall" scaffolding, or definition restatement before each use. Derive each novel pivot rather than merely naming it, while leaving routine undergraduate-fillable manipulations compressed. Use author/address/email placeholders exactly as requested in the brief.
===== END MAIN_AGENT_INSTRUCTIONS =====


===== BEGIN REFERENCE_LEDGER.md =====
# REFERENCE_LEDGER

Seeded from the project's verified facts' `external_refs`. Each row is a
published result some proof cited. `verified-by: unverified` rows still
need an independent check by the reference auditor (authors / title /
venue / year / arXiv id). Do not fabricate; flag what cannot be verified.

## BBG83
- authors: Eric Berger, Robert Bryant, Phillip Griffiths
- title: The Gauss equations and rigidity of isometric embeddings
- year: 1983
- doi: 10.1215/S0012-7094-83-05039-1
- cited_by_facts: cc43163824c377fb
- verified-by: unverified

## CS24
- authors: Yairon Cid-Ruiz, Ilya Smirnov
- title: Effective generic freeness and applications to local cohomology
- arxiv: 2302.08196
- year: 2024
- cited_by_facts: 442fb933624bd538, 46dafb510242359c
- verified-by: unverified

## DJ21
- authors: Marcos Dajczer, Miguel I. Jimenez
- title: Infinitesimal variations of submanifolds
- arxiv: 1911.01863
- year: 2020
- cited_by_facts: d6940fd332506373, 6d53803e8bff0b1c
- verified-by: unverified

## Gro85
- authors: Mikhail Gromov
- title: Isometric immersions of Riemannian manifolds
- year: 1985
- url: https://www.numdam.org/article/AST_1985__S131__129_0.pdf
- cited_by_facts: 19a9a66f6c67867a
- verified-by: unverified

===== END REFERENCE_LEDGER.md =====


===== BEGIN SELECTED_FACTS (the important results to PRESENT and PROVE, in full) =====
[source_fact: 5ed40ac76a7a6fd9]
predecessors (DAG): (none)

## statement
Let n>=1, r>=0, N=n+r, and k>=1. Let MMonge_{n,r}^k be the finite-dimensional real vector space of k-jets at 0 of smooth maps F:R^n->R^r satisfying F(0)=0 and dF(0)=0. Let U be a nonempty real Zariski-open subset of MMonge_{n,r}^k. Let JImm_{n,N}^k be the space of k-jets at 0 of smooth maps f:R^n->R^N whose derivative at 0 has rank n. Define Sat(U) to consist of those raw immersion jets j_0^k f for which some Euclidean target normalization and some source reparametrization put f into Monge form y maps to (y,F(y)) with j_0^kF in U. Then Sat(U) is well defined independently of the chosen normalization and is open and dense in JImm_{n,N}^k for the Euclidean topology.

More explicitly, if two normalizations of the same immersion jet give Monge jets F_1 and F_2, then F_1 and F_2 differ by the natural residual action of O(n) times O(r); thus Sat(U) is equivalently obtained from the O(n) times O(r)-saturation of U. Consequently, if A is any open dense finite-jet locus in a raw immersion-jet space, possibly of an order different from k, then after lifting A and Sat(U) to their common maximum order by jet truncation, their intersection is open and dense and in particular nonempty. The same assertion holds fiberwise for jets of immersions from an n-manifold to R^N after choosing source coordinates.

## proof
First, U is Euclidean open and dense in MMonge_{n,r}^k. It is Euclidean open because it is a union of sets on which a real polynomial is nonzero. Its complement is a proper real algebraic subset. A real polynomial that vanishes on a Euclidean ball is the zero polynomial, so a proper real algebraic subset has empty Euclidean interior; hence U is dense.

Fix a raw immersion jet j_0^k f. Translate the target so that f(0)=0. Let T=df_0(R^n), an n-dimensional subspace of R^N. Choose Q in O(N) with Q(T)=R^n direct_sum {0}. Let pi_T:R^n direct_sum R^r->R^n be the first projection and put u=pi_T composed with Q composed with f. The derivative du_0 is invertible. Hence the inverse-function theorem, and at finite order the algebraic rule for the jet of an inverse with invertible linear part, gives a source coordinate y=u(x). In that coordinate,
Q composed with f composed with u^{-1}(y)=(y,F(y))
for a unique k-jet F with F(0)=0 and dF(0)=0. This is a Monge normalization.

Suppose Q_1 and Q_2 are two orthogonal choices sending T to R^n direct_sum {0}. Then Q_2 Q_1^{-1} preserves R^n direct_sum {0} and its orthogonal complement, so it has block form A direct_sum B with A in O(n) and B in O(r). Comparing the two first-coordinate reparametrizations gives
F_2(y)=B F_1(A^{-1}y)
at the level of k-jets. Conversely, every such residual transformation comes from changing the tangent and normal orthonormal frames. Therefore the property that some normalized Monge jet lies in U is equivalent to the property that any fixed normalized Monge jet lies in U_res:=union_{(A,B) in O(n) times O(r)} (A,B) acting on U. The set U_res is open because it is a union of images of the open set U under linear homeomorphisms, and it is dense because it contains U. This proves independence of normalization.

To prove openness of Sat(U), fix a raw jet z. On a sufficiently small neighborhood V_z in JImm_{n,N}^k, the tangent plane T(z') depends smoothly on z', and the standard principal bundle O(N)->Gr(n,N) admits a smooth local section near T(z). Thus one may choose Q(z') smoothly on V_z. The jet of the inverse of u(z') also depends smoothly on z' as long as its linear part remains invertible. Hence the resulting local normalization map Nu_z:V_z->MMonge_{n,r}^k is continuous. By the preceding paragraph,
Sat(U) intersect V_z=Nu_z^{-1}(U_res),
which is open. Such neighborhoods cover JImm_{n,N}^k, so Sat(U) is open.

To prove density, let z=j_0^k f be any raw immersion jet and choose one normalization as above, with source-coordinate jet u, orthogonal map Q, and normalized Monge jet F. Because U_res is dense, choose Monge jets F_m in U_res converging to F. Define raw jets z_m by the k-jet formula
f_m(x)=f(0)+Q^{-1}(u(x),F_m(u(x))).
Then z_m converges to z. Each z_m is an immersion jet because its derivative is Q^{-1}(du_0,0) and du_0 is invertible. Normalizing z_m with the same Q and the same source coordinate y=u(x) gives F_m, so z_m belongs to Sat(U). Therefore every neighborhood of z meets Sat(U), proving density.

Finally, jet truncation between raw immersion-jet spaces is a surjective open map: in jet coordinates it is projection from a product with the vector space of higher Taylor coefficients. The inverse image of an open dense set under such a map is open and dense. Indeed, if a nonempty open set in the higher-order space were disjoint from the inverse image, its open projection would be a nonempty open set disjoint from the dense lower-order set. Applying this to A and Sat(U) at their common maximum order shows that both lifted sets are open dense; their intersection is open dense because the intersection of two open dense subsets is dense. Source-coordinate charts identify manifold jet fibers with the model used above, and transition maps are homeomorphisms, which proves the fiberwise assertion.

## intuition
Every immersion jet is a graph jet after an orthogonal target change and a source reparametrization. The remaining ambiguity is only a compact change of tangent and normal orthonormal frames. Thus an open dense condition on normalized graph coefficients becomes an open dense invariant condition on all raw immersion jets.

[source_fact: a0cdbb36114c6988]
predecessors (DAG): (none)

## statement
Let n>=1 be an integer, let M be a smooth n-dimensional manifold, let x_0 be a point of M, and let f and g be smooth germs at x_0 of immersions from M to R^n. If f and g induce the same Riemannian metric as germs, then there are a connected neighborhood U of x_0, a constant orthogonal linear map Q in O(n), and a constant vector b in R^n such that g=Q composed with f+b on U. Hence every codimension-zero immersion germ, meaning r=N-n=0, is exactly locally rigid modulo Euclidean motions. In particular this holds when n=2 and N=2.

## proof
Because df at x_0 is an invertible linear map, the inverse function theorem permits shrinking to a connected neighborhood U of x_0 on which f is a diffeomorphism onto a connected open subset Omega of R^n. Define Phi=g composed with f^{-1} on Omega. Equality of the induced metrics says that for every y in Omega and every u,w in R^n one has <D Phi_y u,D Phi_y w>=<u,w>. Thus Q(y):=D Phi_y belongs to O(n).

Let e_1,...,e_n be the standard basis of R^n, write q_j(y):=Q(y)e_j=partial_j Phi(y), and define C_{ijk}(y):=<partial_i q_j(y),q_k(y)>. Differentiating <q_j,q_k>=delta_{jk} gives C_{ijk}=-C_{ikj}. Equality of mixed partial derivatives of the smooth map Phi gives partial_i q_j=partial_j q_i and hence C_{ijk}=C_{jik}. For every i,j,k these two symmetries give
C_{ijk}=C_{jik}=-C_{jki}=-C_{kji}=C_{kij}=C_{ikj}=-C_{ijk}.
Therefore C_{ijk}=0. Since q_1(y),...,q_n(y) is an orthonormal basis, the equalities <partial_i q_j,q_k>=0 for every k imply partial_i q_j=0 for every i,j. Hence Q(y) is constant on connected Omega; call its value Q_0. The derivative of Phi(y)-Q_0 y is zero, so connectedness gives a constant b in R^n with Phi(y)=Q_0 y+b. Composing with f yields g=Q_0 composed with f+b on U. The codimension and the stated n=2,N=2 specialization follow directly from r=N-n.

## intuition
A codimension-zero immersion is locally a coordinate change. An equal-metric second immersion produces a local Euclidean isometry; orthogonality plus equality of mixed partials forces its derivative to be constant.

[source_fact: a19882bd1d131162]
predecessors (DAG): (none)

## statement
Let K be R or C, let V be a finite-dimensional K-vector space, and let W carry a nondegenerate symmetric K-bilinear form b (for K=R this may be a positive-definite inner product; for K=C it is the complex-bilinear extension, not a Hermitian form). Let h:S^2V->W be surjective. If a:V->so(W,b) is K-linear and satisfies a_X(h(Y,Z))=a_Y(h(X,Z)) for all X,Y,Z in V, then a=0.

## proof
Define T(X,Y,Z)=a_X(h(Y,Z)). Because h is symmetric, T is invariant under the transposition (23), and the assumed identity makes it invariant under (12). These transpositions generate the permutations of the first three slots, so T is totally symmetric. Define F(X,Y,Z,U,V)=b(T(X,Y,Z),h(U,V)). It is invariant under (12),(23), and (45). Put rho=(24)(35). Since a_X lies in so(W,b), b(a_Xh(Y,Z),h(U,V))=-b(h(Y,Z),a_Xh(U,V))=-b(a_Xh(U,V),h(Y,Z))=-F(X,U,V,Y,Z); thus rho acts on F by -1. Because rho(12)rho=(14), the action of (14) on F is the composition of two rho actions and one (12) action, hence fixes F. The transpositions (12),(23),(14),(45) are the edges of a connected graph on the five slots and therefore generate S5. Thus every permutation, in particular rho, fixes F. But rho also sends F to -F, so F=0 because K has characteristic different from two. Nondegeneracy of b and surjectivity of h imply T=0: for fixed X,Y,Z, its b-pairing with every spanning vector h(U,V) vanishes. Finally, for each X, T=0 says that a_X vanishes on every h(Y,Z), whose span is W, so a_X=0. Thus a=0.

## intuition
The Codazzi interchange makes a_X h(Y,Z) fully symmetric in its tangent variables, while b-skewness makes the paired five-tensor antisymmetric under exchanging the two symmetric pairs. These symmetries are incompatible unless the tensor vanishes.

[source_fact: c0602d3f78380e28]
predecessors (DAG): (none)

## statement
Let M be a smooth manifold and let V be a convex collection of smooth immersions M→R^N. For an immersion H and a smooth vector field v along H, define the linearized metric tensor L_Hv by (L_Hv)(X,Y)=⟨dH(X),dv(Y)⟩+⟨dv(X),dH(Y)⟩. Assume every H∈V is infinitesimally rigid in the following exact sense: whenever L_Hv=0, there are a constant vector a∈R^N and a constant skew-symmetric linear map A:R^N→R^N such that v=a+A H. Then any f,g∈V with the same induced metric differ by a Euclidean rigid motion. Consequently, any convex neighborhood consisting entirely of infinitesimally rigid immersions is a neighborhood of exact local rigidity modulo Euclidean motions.

## proof
Take f,g∈V with equal induced metrics and define H=(f+g)/2 and v=f-g. Convexity gives H∈V. For arbitrary tangent vectors X,Y, write df=dH+dv/2 and dg=dH-dv/2. Expanding the Euclidean inner products and subtracting gives the exact polarization identity
⟨df(X),df(Y)⟩-⟨dg(X),dg(Y)⟩=⟨dH(X),dv(Y)⟩+⟨dv(X),dH(Y)⟩=(L_Hv)(X,Y).
The induced metrics of f and g are equal, so L_Hv=0. By infinitesimal rigidity of H, there are a∈R^N and a skew-symmetric A such that
f-g=a+(A/2)(f+g).
Rearranging yields
(I-A/2)f=a+(I+A/2)g.
The linear map I-A/2 is invertible. Indeed, if (I-A/2)w=0, taking the Euclidean inner product with w gives ||w||²=⟨Aw,w⟩/2=0 because A is skew-symmetric, hence w=0; finite dimensionality then gives invertibility. Define
Q=(I-A/2)^{-1}(I+A/2) and b=(I-A/2)^{-1}a.
Then f=Qg+b. It remains to check that Q is orthogonal. The maps I-A/2 and I+A/2 commute because both are polynomials in A. Using A^T=-A,
Q^T=(I-A/2)(I+A/2)^{-1}=Q^{-1}.
Thus Q^TQ=I, so Q is orthogonal, and x↦Qx+b is a Euclidean rigid motion carrying g to f. This proves the assertion for every pair in V and hence the stated neighborhood consequence.

## intuition
The metric map is exactly quadratic, so the difference of two metric values equals the linearization at the midpoint applied to their difference. Infinitesimal rigidity at the midpoint makes that difference an ambient infinitesimal motion, and the Cayley transform integrates it algebraically to a finite rigid motion.

[source_fact: c5b0dc4890fa8b00]
predecessors (DAG): (none)

## statement
Let V be a complex vector space of dimension n, put p=n(n+1)/2, let C>=1 be an integer, and put r=p-n-C>=1. Let W be a complex vector space of dimension r with a nondegenerate symmetric complex-bilinear form b. There is a Zariski-open dense set of surjective maps h:S^2V->W such that the following holds for every nonzero xi in V*: the span h(ker(xi),V) equals W. For any such h, if S is b-self-adjoint and A:V->so(W,b) satisfies, for all X,Y,Z in V, (xi(X)S+A_X)h(Y,Z)=(xi(Y)S+A_Y)h(X,Z) and xi(X)A_Y-xi(Y)A_X=0, then S=0 and A=0. Hence this weighted same-span symbol has empty complex characteristic variety and its finitely generated graded weighted-symbol module has finite length (equivalently, all sufficiently high weighted prolongation symbols vanish). This is only a leading-symbol finite-type result and does not assert that the full lower-order system has zero finite-dimensional solution space.

## proof
First prove the pointwise symbol assertion. Fix xi nonzero, choose E in V with xi(E)=1, and put K=ker(xi). The second symbol equation with X=E and Y in K gives A_Y=0. By linearity, writing X=xi(X)E+Y with Y in K gives A_X=xi(X)A_E for every X. The first symbol equation with X=E and Y in K then gives (S+A_E)h(Y,Z)=0 for every Y in K and Z in V. If the span h(K,V) is W, then S+A_E=0 on W. Since S is b-self-adjoint and A_E is b-skew-adjoint, this equality forces both to vanish: S=-A_E is simultaneously self-adjoint and skew-adjoint, so 2b(Su,v)=0 for all u,v, and nondegeneracy gives S=0. Thus A_E=0 and A_X=xi(X)A_E=0 for all X.

It remains to prove that the spanning condition is generic simultaneously for every complex xi. The b-shape-form subspace H_h={q_w in S^2V*: q_w(X,Y)=b(h(X,Y),w), w in W} has dimension r because h is surjective and b is nondegenerate. For fixed nonzero xi, h(ker(xi),V) is proper in W if and only if H_h contains the rank-one square xi^2. Indeed, if the span is proper, choose nonzero w in its b-annihilator. Then q_w vanishes on ker(xi) times V. A symmetric bilinear form q with q(ker(xi),V)=0 is a scalar multiple of xi^2: its associated map V->V* has kernel containing ker(xi), and by symmetry its image annihilates ker(xi), so both its quotient domain and image are one-dimensional along xi. Since h is surjective, q_w is nonzero. The converse is immediate by pairing xi^2 with a vector in ker(xi).

Now let P(S^2V*) have dimension p-1 and let X_2={ [xi^2]:[xi] in P(V*)} be the quadratic Veronese variety, of dimension n-1. In Gr(r,S^2V*), consider the closed incidence of r-planes H with P(H) meeting X_2. Over a fixed line [xi^2], the fiber is Gr(r-1,(S^2V*)/<xi^2>) and has dimension (r-1)(p-r). Thus the incidence has dimension (n-1)+(r-1)(p-r), whereas Gr(r,p) has dimension r(p-r). Its image therefore has codimension at least p-r-n+1. Substituting r=p-n-C gives codimension at least C+1>0. The projection is closed because the incidence is projective, so its complement is Zariski open dense. The map sending a surjective h to H_h is dominant onto Gr(r,S^2V*), hence its inverse image gives the asserted Zariski-open dense set of h.

For h in this set, the two displayed symbol equations have no nonzero amplitude (S,A) at any nonzero complex xi, so the projectivized characteristic variety is empty. The associated weighted symbol module is a finitely generated graded module over Sym(V); empty projective support means its support is contained at the homogeneous maximal ideal. By the homogeneous Nullstellensatz, a power of that ideal annihilates the module in high degree, so it has finite length and sufficiently high weighted prolongation symbols vanish. None of this controls the remaining finite collection of lower weighted degrees, which proves the final qualification.

## intuition
The Ricci part of the weighted symbol makes the connection amplitude proportional to xi. The Codazzi part then kills the sum of its sole component with the symmetric metric amplitude on h(ker xi,V). A general high-codimension shape-form subspace still avoids every rank-one square, which makes that image all of W and separates symmetric from skew amplitudes.

[source_fact: cc43163824c377fb]
predecessors (DAG): (none)

## statement
Let f:(M,g)→R^{n+r} be a smooth local isometric embedding, let x∈M, let T=T_xM, let W=N_xM, and let H:S^2T→W be its second fundamental form. Put t=(n−1)(n−2)/2 and assume r≤n(n−1)/2. After complexification, define the complex characteristic variety
Xi_{H,C}={ [xi]∈P(T_C^*): H_C|_{S^2(ker xi)}:S^2(ker xi)→W_C is not surjective }.
There is a proper complex algebraic subset Sigma_C⊂Hom(S^2T_C,W_C) such that, for H_C∉Sigma_C,
dim_C Xi_{H,C}=max{−1,r−1−t},
where dimension −1 means that the variety is empty. Hence Xi_{H,C} is empty when r≤t, while for r=t+s with 1≤s≤n−1 it has dimension s−1. For the isometric-embedding exterior differential system, these statements imply respectively that the embedding problem is of finite type (the formal solution germs have only finite-dimensional, constant freedom) when r≤t, and that its formal solution germs depend on functions of at most s variables when r=t+s. These are formal upper bounds and do not assert exact uniqueness of smooth embedding germs.

## proof
Primary source: E. Berger, R. Bryant, P. Griffiths, “The Gauss equations and rigidity of isometric embeddings,” Duke Math. J. 50 (1983), 803–892, DOI 10.1215/S0012-7094-83-05039-1, primary PDF https://publications.ias.edu/sites/default/files/gausseq.pdf.

On pp. 836–837 the authors complexify the tangent and normal spaces and define the characteristic variety of the isometric-embedding system at H. Their Corollary (3.13), p. 840, identifies it with the projective covectors [xi] for which the restriction H_C:S^2(ker xi)→W_C fails to be surjective. This is exactly the displayed definition of Xi_{H,C} in the statement.

For a fixed [xi], dim_C S^2(ker xi)=n(n−1)/2. The locus of linear maps S^2(ker xi)→W_C of rank at most r−1 has codimension n(n−1)/2−r+1. Varying [xi] through P(T_C^*), which has dimension n−1, gives an incidence variety whose general fiber over Hom(S^2T_C,W_C) has dimension
(n−1)−(n(n−1)/2−r+1)=r−1−(n−1)(n−2)/2.
When this number is negative, the general fiber is empty and its dimension is recorded as −1. On p. 842, equation (3.24), the authors define Sigma_C to be the proper subvariety where the fiber dimension is larger than this expected value. Consequently, outside Sigma_C,
dim_C Xi_{H,C}=max{−1,r−1−(n−1)(n−2)/2}; this is Theorem A on p. 837 and its completed proof on p. 842.

Set t=(n−1)(n−2)/2. If r≤t, then r−1−t≤−1, so Xi_{H,C} is empty. If r=t+s with s≥1, then its dimension is s−1. The Main Theorem (i)–(ii), p. 804, applies the characteristic-variety theorem for exterior differential systems cited there as Theorem IV of reference [4]: empty characteristic variety is the finite-type case, so sufficiently high symbols vanish and a formal germ is determined by a finite jet (only constant, finite-dimensional freedom); a projective characteristic variety of dimension s−1 yields formal functional dimension at most s. BBG deliberately says “depends formally” in (ii), and the proof of (i)–(ii) on pp. 835–842 is a symbol/characteristic-variety argument rather than the exact congruence argument of pp. 842–855. Thus neither conclusion alone asserts uniqueness up to a Euclidean rigid motion.

## intuition
The localized linearized Gauss equations reduce to a determinantal rank condition. The projective dimension of its general incidence fiber controls only the formal number of independent variables; an empty characteristic variety means finite type, not zero moduli.

[source_fact: d6940fd332506373]
predecessors (DAG): (none)

## statement
Let f:V^n->R^m be an isometric immersion of a simply connected Riemannian manifold, with second fundamental form alpha, normal connection nabla^perp, and shape operators A_eta. For a symmetric normal-valued tensor beta define B_eta by <B_eta X,Y>=<beta(X,Y),eta>. A tensor E:TV x N_fV->N_fV is called normal-skew if <E(X,eta),xi>+<E(X,xi),eta>=0. Dajczer--Jimenez prove: every infinitesimal bending of f has an associated pair (beta,E) satisfying, for all tangent fields X,Y,Z and normal fields eta, (i) A_{beta(Y,Z)}X+B_{alpha(Y,Z)}X=A_{beta(X,Z)}Y+B_{alpha(X,Z)}Y; (ii) (nabla_X^perp beta)(Y,Z)-(nabla_Y^perp beta)(X,Z)=E(Y,alpha(X,Z))-E(X,alpha(Y,Z)); and (iii) (nabla_X^perp E)(Y,eta)-(nabla_Y^perp E)(X,eta)=beta(X,A_eta Y)-beta(A_eta X,Y)+alpha(X,B_eta Y)-alpha(B_eta X,Y). Conversely, every nonzero normal-skew pair (beta,E) satisfying (i)--(iii) is the associated pair of an infinitesimal bending of f. Thus infinitesimal-bending existence is reduced to the nonvanishing of solutions of this explicit first-order tensor compatibility system; the theorem itself contains no ambient-dimension generic vanishing criterion.

## proof
Proposition 2 of Dajczer--Jimenez states that the pair associated to an infinitesimal bending satisfies equations (9), (10), and (11), which are exactly (i), (ii), and (iii) in the statement; equation (5) is exactly the normal-skew compatibility condition. Their Theorem 6 assumes f is an isometric immersion of a simply connected Riemannian manifold and states that any nonzero symmetric beta and normal-skew E satisfying (9)--(11) yield an infinitesimal bending with that associated pair. Combining Proposition 2 with Theorem 6 gives the two directions. The last sentence is a literal logical characterization of what these two directions establish: a bending produces a solution and each nonzero solution produces a bending. Neither Proposition 2 nor Theorem 6 imposes a numerical relation between m and n or asserts generic nonexistence of such pairs.

## intuition
This fundamental theorem replaces the original vector-valued bending equation by linearized Gauss--Codazzi--Ricci data. A future generic-rigidity proof can aim to show that generic second fundamental forms force every compatible pair to be trivial.

[source_fact: fbe96eb7e9126753]
predecessors (DAG): c0602d3f78380e28

## statement
Let M be a smooth n-manifold, let p∈M, let N≥n and k≥1 be integers, and let J^k_imm(M,R^N) be the set of k-jets whose first derivative has rank n. Let O be an open subset of J^k_imm(M,R^N). Assume the following finite-jet infinitesimal-rigidity hypothesis: whenever W is a connected coordinate ball and F:W→R^N is smooth with j_x^kF∈O for every x∈W, every smooth vector field v:W→R^N satisfying ⟨dF(X),dv(Y)⟩+⟨dv(X),dF(Y)⟩=0 for all tangent fields X,Y has the form v=a+A F on W, where a∈R^N is constant and A:R^N→R^N is a constant skew-symmetric linear map. Let f be smooth on a neighborhood of p and suppose j_p^kf∈O. Then there exist a connected coordinate ball U containing p, with compact closure contained in the domain of f, and ε>0 such that the following set is a convex neighborhood of f|_U in both the C^k topology and the C∞ topology on smooth maps over the compact closure of U: V={F:||F-f||_{C^k(closure(U))}<ε}. Every F∈V is an immersion and satisfies j_x^kF∈O for every x∈closure(U). If F,G∈V have the same induced metric on U, then there are a constant orthogonal linear map Q:R^N→R^N and a constant vector b∈R^N such that F=QG+b on U.

## proof
The jet section x↦j_x^kf is continuous, and O is open. Hence S={x in the domain of f:j_x^kf∈O} is an open neighborhood of p. Choose a coordinate chart around p and a Euclidean coordinate ball U whose closure is compact and contained in S. Shrinking the coordinate ball if necessary makes U connected and keeps its compact closure inside the domain of f. It follows that j_x^kf∈O for every x in closure(U).

Restrict the finite-dimensional jet bundle to closure(U) and choose any bundle metric there. The compact set K={j_x^kf:x∈closure(U)} is contained in the open set O. Therefore there is η>0 such that every k-jet over x∈closure(U) whose bundle-metric distance from j_x^kf is less than η lies in O. In the fixed coordinate chart, the map sending a C^k map F to its jet section j^kF is continuous from the C^k norm to the uniform norm on jet sections. Hence there is ε>0 such that ||F-f||_{C^k(closure(U))}<ε implies that the distance between j_x^kF and j_x^kf is less than η for every x∈closure(U). Thus every F in the displayed set V has j_x^kF∈O throughout closure(U). Since O is contained in J^k_imm(M,R^N), the first derivative of every such F has rank n, so F is an immersion on U.

The set V is an open ball for the C^k norm and is convex because the C^k norm is a norm on a vector space of maps. On the space of smooth maps over compact closure(U), the C∞ topology is generated by the seminorms ||·||_{C^r(closure(U))} for nonnegative integers r. Therefore the single strict inequality ||F-f||_{C^k(closure(U))}<ε also defines a C∞-open neighborhood after restriction to smooth maps. This verifies both topology assertions.

Every H∈V satisfies the finite-jet infinitesimal-rigidity hypothesis on the connected coordinate ball U. In particular, for every smooth v along H with L_Hv=0, where (L_Hv)(X,Y)=⟨dH(X),dv(Y)⟩+⟨dv(X),dH(Y)⟩, there are one constant vector a and one constant skew-symmetric map A, independent of x∈U, with v=a+AH. The restrictions to U of the maps in V form a convex collection of smooth infinitesimally rigid immersions. Verified fact c0602d3f78380e28 therefore applies. It yields that any F,G∈V with the same induced metric satisfy F=QG+b on U for one constant orthogonal Q and one constant vector b. This is the required exact smooth local rigidity conclusion.

## intuition
A pointwise open finite-jet condition persists uniformly on a compactly contained coordinate ball and under a small C^k perturbation. Choosing the perturbation ball convex keeps every midpoint in the infinitesimally rigid locus, where the exact midpoint/Cayley identity upgrades infinitesimal rigidity to exact rigidity.

[source_fact: 14032ef8276c013d]
predecessors (DAG): fbe96eb7e9126753

## statement
Let M be a smooth n-manifold, let x_0∈M, let B be a coordinate ball containing x_0 whose compact closure lies in one coordinate chart, and let N≥n and k≥1. Let E=C∞(closure(B),R^N) denote the Fréchet space of maps that are smooth on a neighborhood of closure(B), with the compact-domain C∞ topology, and let I⊂E be the open set of maps whose differential has rank n at every point of closure(B). Let O⊂J^k_imm(M,R^N) be open, and suppose that O_{x_0}:=O∩J^k_{x_0,imm}(M,R^N) is dense in the immersion-jet fiber J^k_{x_0,imm}(M,R^N). Then G={f∈I:j^k_{x_0}f∈O_{x_0}} is open and dense in I.

Assume in addition that O has the finite-jet infinitesimal-rigidity property from fact fbe96eb7e9126753: on every connected coordinate ball W, every smooth F with j_x^kF∈O for all x∈W has only ambient-Killing infinitesimal bendings. Then every f∈G has an exactly locally rigid germ at x_0. More explicitly, after shrinking to a connected coordinate ball U containing x_0 with compact closure in B, there is a convex C∞-open neighborhood V of f|_U such that any F_1,F_2∈V with the same induced metric on U satisfy F_1=QF_2+b for one constant orthogonal map Q:R^N→R^N and one constant vector b∈R^N.

## proof
The map ev^k_{x_0}:E→J^k_{x_0}(M,R^N), defined by ev^k_{x_0}(f)=j^k_{x_0}f, is continuous and linear. We first construct a continuous linear right inverse. Choose source coordinates y=(y_1,…,y_n) centered at x_0 and choose a smooth cutoff χ supported in B and equal to one on a neighborhood of x_0. In these coordinates, a jet ξ∈J^k_{x_0}(M,R^N) is represented by finitely many vectors ξ_α∈R^N indexed by multi-indices α with |α|≤k. Define
R(ξ)(y)=χ(y) sum_{|α|≤k} ξ_α y^α/α!.
Because χ is identically one near x_0, the k-jet of R(ξ) at x_0 is ξ. Thus ev^k_{x_0}∘R is the identity. The map R is continuous into the C∞ topology because its finite-dimensional coefficients multiply a fixed finite family of smooth functions.

The set G is open in I because ev^k_{x_0} is continuous and O_{x_0} is open in the immersion-jet fiber. To prove density, fix f∈I and a neighborhood A of f in I. Since I is open in E, after shrinking A there is a neighborhood A' of f in E with A'⊂A∩I. The openness of I follows directly from compactness of closure(B): the injective linear maps df_x have a positive uniform lower singular-value bound, which persists under a sufficiently small C^1 perturbation.

The jet j^k_{x_0}f belongs to the open immersion-jet fiber. Since O_{x_0} is dense in that fiber, choose ζ∈O_{x_0} arbitrarily close to j^k_{x_0}f. Put δ=ζ−j^k_{x_0}f and g=f+R(δ). Continuity of R allows ζ to be chosen so close that g∈A'. The right-inverse identity gives j^k_{x_0}g=j^k_{x_0}f+δ=ζ∈O_{x_0}. Hence g∈A∩G. Since f and A were arbitrary, G is dense in I.

Now assume the stated finite-jet infinitesimal-rigidity property. For f∈G one has j^k_{x_0}f∈O. Verified fact fbe96eb7e9126753 applies to this germ. It supplies a smaller connected coordinate ball U with compact closure in B and a convex neighborhood V, open in the C∞ topology, all of whose elements have their k-jets in O and are immersions. The same fact, using its predecessor midpoint/Cayley argument, states that any equal-metric pair F_1,F_2∈V differs by one constant ambient Euclidean rigid motion. This is precisely the asserted exact local rigidity of the germ at x_0.

## intuition
Finite jets at one marked point can be changed independently by a cutoff polynomial. Therefore an open dense condition on that finite-dimensional jet fiber is genuinely open dense among smooth immersion germs. The previously verified compact-shrinking and midpoint/Cayley argument then turns membership in that jet locus into exact local rigidity.

[source_fact: 6942df6e8d8f2afb]
predecessors (DAG): d6940fd332506373

## statement
Let (M,g) be a Riemannian manifold, let E->M be a Euclidean vector bundle with metric connection D, and let h be a symmetric section of S^2(T^*M) tensor E which satisfies the Euclidean Gauss-Codazzi-Ricci equations and is fiberwise surjective as a map S^2(T_xM)->E_x. Define shape operators by g(A_eta X,Y)=<h(X,Y),eta>, and use the Ricci convention <R^D(X,Y)eta,xi>=g([A_eta,A_xi]X,Y). Consider a same-span infinitesimal variation beta=a composed with h, where a is a section of End(E), together with an infinitesimal metric-connection variation b in T^*M tensor so(E). Put s:=a+a^* and c:=Da+b. Then (beta,b) satisfies the linearized Gauss-Codazzi-Ricci equations with g fixed if and only if s is self-adjoint and, for all tangent vector fields X,Y,Z,T, the following four equations hold:
(G) <s h(X,Z),h(Y,T)>-<s h(X,T),h(Y,Z)>=0;
(C) c_X h(Y,Z)=c_Y h(X,Z);
(M) D_X s=c_X+c_X^*;
(R) (d^D c)(X,Y)=R^D(X,Y) composed with s.
Here (d^D c)(X,Y):=D_X(c_Y)-D_Y(c_X)-c_[X,Y], using the induced connections on End(E) and on the tangent one-form index. Infinitesimal orthogonal normal gauge acts by
 (a,b) -> (a+u,b-Du),  u in so(E).
The pair (s,c) is invariant under this action, and the map from gauge classes of same-span linearized GCR variations (a,b) to solutions (s,c) of (G)-(R) is bijective. Its inverse has the canonical representative a=s/2 and b=(c-c^*)/2. Thus the vanishing s=0 and c=0 is exactly the condition that the same-span variation is pure infinitesimal orthogonal normal gauge.

## proof
The verified predecessor d6940fd332506373 gives the linearized Gauss-Codazzi-Ricci compatibility equations for a symmetric normal-valued variation beta and a normal-skew one-form b. We specialize those equations to beta=a composed with h and derive the claimed system.

1. Linearized Gauss equation. For a normal section eta, let B_eta be defined by g(B_eta X,Y)=<beta(X,Y),eta>. Since beta=a h,
 g(B_eta X,Y)=<a h(X,Y),eta>=<h(X,Y),a^*eta>=g(A_(a^*eta)X,Y),
so B_eta=A_(a^*eta). Equation (i) in d6940fd332506373 is
 A_(beta(Y,Z))X+B_(h(Y,Z))X=A_(beta(X,Z))Y+B_(h(X,Z))Y.
Pair this tangent-vector identity with T. Its left side becomes
 <h(X,T),a h(Y,Z)>+<a h(X,T),h(Y,Z)>=<s h(X,T),h(Y,Z)>,
and its right side becomes
 <s h(Y,T),h(X,Z)>=<s h(X,Z),h(Y,T)>,
where the last equality uses s=s^*. Thus the equation is exactly (G).

2. Linearized Codazzi equation. Equation (ii) in d6940fd332506373 is
 (D_X beta)(Y,Z)-(D_Y beta)(X,Z)=b_Y h(X,Z)-b_X h(Y,Z).
The product rule gives
 (D_X beta)(Y,Z)=(D_Xa)h(Y,Z)+a(D_Xh)(Y,Z).
The base Codazzi equation says (D_Xh)(Y,Z)=(D_Yh)(X,Z), so the two terms containing a(Dh) cancel. Moving the b terms to the left yields
 (D_Xa+b_X)h(Y,Z)=(D_Ya+b_Y)h(X,Z),
which is (C) because c=Da+b.

3. Metric identity. The connection D preserves the Euclidean metric on E, and therefore preserves adjoints: (D_Xa)^*=D_X(a^*). Since b_X^*=-b_X,
 c_X+c_X^*=D_Xa+b_X+D_X(a^*)-b_X=D_X(a+a^*)=D_Xs.
This is (M).

4. Linearized Ricci equation. First compute the variation of the normal curvature from the Ricci equation. Under beta=a h, the variation of the shape operator is delta A_eta=A_(a^*eta). Therefore, for normal fields eta and xi,
 <(delta R^D)(X,Y)eta,xi>
 =g(([A_(a^*eta),A_xi]+[A_eta,A_(a^*xi)])X,Y)
 =<R^D(X,Y)a^*eta,xi>+<R^D(X,Y)eta,a^*xi>
 =<(R^D(X,Y)a^*+a R^D(X,Y))eta,xi>.
Hence delta R^D=a R^D+R^D a^*. A metric-connection variation D+t b has curvature variation d^D b, so the linearized Ricci equation is
 d^D b=a R^D+R^D a^*.
Because b=c-Da,
 d^D b=d^D c-d^D(Da).
The curvature identity for the induced connection on End(E) is
 d^D(Da)(X,Y)=[R^D(X,Y),a]=R^D(X,Y)a-a R^D(X,Y).
Substitution gives
 d^D c-[R^D,a]=aR^D+R^D a^*,
and hence
 d^D c=R^D a-aR^D+aR^D+R^D a^*=R^D(a+a^*)=R^D s.
This is (R), with the order of composition exactly as stated.

The four calculations prove that every same-span linearized GCR variation gives a solution (s,c). Conversely, suppose s=s^* and c solve (G)-(R). Define
 a:=s/2,  b:=c-Da=c-(Ds)/2.
By (M), Ds=c+c^*, so
 b=c-(c+c^*)/2=(c-c^*)/2,
which is skew-adjoint. Reversing Steps 1-4 shows that beta=a h and b satisfy all three linearized GCR equations. Thus every solution (s,c) has a same-span representative.

It remains to identify the gauge precisely. Let u be a skew-adjoint endomorphism field and let Q_t=I+t u+O(t^2) be an infinitesimal orthogonal normal gauge. Its action h_t maps to Q_t h_t changes a to a+u. Its action on the normal connection is D_t maps to Q_t D_t Q_t^{-1}; direct first-order expansion gives b maps to b-Du. Therefore the asserted gauge action is (a,b) maps to (a+u,b-Du). Under this action,
 (a+u)+(a+u)^*=a+a^*=s
and
 D(a+u)+b-Du=Da+b=c,
so (s,c) is gauge invariant.

If two representatives (a,b) and (a',b') give the same s and c, then u:=a'-a satisfies u+u^*=0, and equality of c gives D(a'-a)+(b'-b)=0, so b'=b-Du. Hence they differ by exactly the displayed gauge action. This proves bijectivity. Finally, s=c=0 gives the canonical representative a=b=0, so every representative is (u,-Du) with u skew, which is pure infinitesimal orthogonal normal gauge; the converse is immediate. This proves the final assertion.

## intuition
The skew part of a is only a choice of normal frame. The invariant content is the symmetric normal-metric variation s together with the corrected derivative c=Da+b. In these variables all occurrences of the gauge-dependent a and b cancel, including the potentially delicate curvature commutator in the Ricci equation.

[source_fact: 6d53803e8bff0b1c]
predecessors (DAG): d6940fd332506373, 6942df6e8d8f2afb, a19882bd1d131162

## statement
Let f:(M,g)->R^N be an isometric immersion of a simply connected Riemannian manifold, let E be its Euclidean normal bundle, let D be its normal connection, and let h be its second fundamental form. Assume h:S^2(T_xM)->E_x is surjective at every x. Let v be an infinitesimal bending, meaning that <d f(X),\widetilde\nabla_Y v>+<\widetilde\nabla_X v,d f(Y)>=0 for all tangent fields X,Y, where \widetilde\nabla is the flat ambient connection. Define L(X):=\widetilde\nabla_Xv, B(X,Y):=\widetilde\nabla_X(L(Y))-L(\nabla_XY), beta(X,Y):=B(X,Y)^perp, and define the normal-skew tensor b by the standard associated-pair construction: if \mathcal Y:E->d f(TM) is determined by <\mathcal Y eta,d f(X)>+<eta,L(X)>=0, then b_X eta:=h(X,\mathcal Y eta)+(L(A_eta X))^perp. Suppose the bending is same-span, beta=a composed with h for a section a of End(E), and put s:=a+a^* and c:=Da+b. Then v is the restriction of an ambient Euclidean Killing field, that is, v=v_0+A composed with f for a constant vector v_0 in R^N and a constant skew-adjoint A in End(R^N), if and only if s=0. Moreover, s=0 automatically implies c=0, so this is equivalent to s=c=0.

## proof
Verified fact d6940fd332506373 records Dajczer--Jimenez Proposition 2: the associated pair (beta,b) defined from an infinitesimal bending satisfies the three linearized Gauss--Codazzi--Ricci compatibility equations, with b normal-skew. Hence verified fact 6942df6e8d8f2afb applies to the same-span expression beta=a composed with h and gives, among its gauge-invariant equations,
(C) c_X h(Y,Z)=c_Y h(X,Z),
and
(M) D_Xs=c_X+c_X^*.

Assume first that s=0. Equation (M) gives c_X+c_X^*=0 for every X, so X maps to c_X is a linear map from T_xM to the skew-adjoint endomorphisms of E_x at each point x. Equation (C) is exactly the hypothesis of verified fact a19882bd1d131162 with V=T_xM, W=E_x, the normal inner product as its nondegenerate bilinear form, and h=h_x. Since h_x is surjective, that fact yields c_X=0 for every X. Thus c=0. Since s=a+a^*=0, the endomorphism a is skew-adjoint, and c=Da+b=0 gives b=-Da.

We now use Proposition 5 of Dajczer and Jimenez, Infinitesimal variations of submanifolds, arXiv:1911.01863. In the notation used here, its complete relevant statement is: an infinitesimal bending of a Euclidean isometric immersion is the restriction of an ambient Euclidean Killing field if and only if there exists a skew-adjoint normal-bundle endomorphism u such that its associated pair has the form beta=u composed with h and b=-Du. This applies with u=a, so v is ambient-Killing-trivial. The proof in the cited paper also makes the mechanism explicit: from L, \mathcal Y, and u it defines an ambient skew endomorphism along f by sending d f(X) to L(X) and eta to \mathcal Y eta+u eta; the two displayed associated-pair identities make this endomorphism parallel for the flat ambient connection, hence constant, and then v minus its composition with f is a constant vector.

Conversely, suppose v is the restriction of an ambient Euclidean Killing field. The same proposition gives a skew-adjoint normal endomorphism u for which beta=u composed with h and b=-Du. But beta=a composed with h as well, and the surjectivity of h implies a=u. Hence s=a+a^*=0 and c=Da+b=Du-Du=0.

Thus ambient Killing triviality is equivalent to s=0, and in the vanishing direction c=0 follows automatically rather than being an independent condition.

## intuition
The skew part of a is precisely the infinitesimal rotation of the normal frame. Once the symmetric normal-metric state s vanishes, metricity makes c skew, and the skew-Codazzi permutation lemma forces c itself to vanish. The remaining data are exactly those induced by one constant ambient skew map plus a translation.

[source_fact: 7f6a211d3315ae3b]
predecessors (DAG): 442fb933624bd538, cc43163824c377fb

## statement
Let T be a complex vector space of dimension n>=2, let W be a complex vector space of dimension r with 1<=r<n(n-1)/2, let K be the space of algebraic curvature tensors on T, and let Phi_H^(q):K^* tensor Sym^q(T)->W tensor Sym^(q+2)(T) be the degree-q BBG dual prolonged-Gauss map of fact 442fb933624bd538. There is a nonempty Zariski-open dense subset U of W tensor Sym^2(T^*) and constants q_1 and A, depending only on n and r, such that the cokernel dimensions dim_C coker(Phi_H^(q)) have one common Hilbert polynomial for all H in U and q>=q_1. If the common projective characteristic-cokernel support dimension is d>=0, then dim_C coker(Phi_H^(q))<=A(q+1)^d uniformly for H in U and q>=0, and the cumulative sum from q=0 through Q is O((Q+1)^(d+1)) uniformly in H. If the characteristic support is empty, the cokernels vanish for all sufficiently large q, uniformly in H. In particular, at r=n(n-1)/2-C>=1 with C>=1, one may take d=n-C-2 when 1<=C<=n-2, giving per-degree O(q^(n-C-2)) and cumulative O(q^(n-C-1)); when C>=n-1 the high-degree cokernels vanish uniformly.

## proof
Let S_0=W tensor Sym^2(T^*) be the affine parameter space, let A_0 be its coordinate ring, and put R=A_0 tensor Sym(T) with its standard grading in the Sym(T) variables. The universal W-valued quadratic form defines a homogeneous R-linear map F:K^* tensor R -> W tensor R(2). Let Q=coker(F), a finitely generated graded R-module. By generic freeness, after localizing A_0 at a nonzero element f, Q_f is flat over A_0,f. Let B=Spec(A_0,f), and let mathcal Q be the coherent sheaf on X times B, where X=P(T^*)=P^{n-1}, obtained by sheafifying Q_f.

Intersect B with the BBG-general open set from fact cc43163824c377fb and, if necessary, with one connected nonempty principal open subset; call the result U. The sheaf mathcal Q is flat over U. For a projective flat family, the Hilbert polynomial of the fibers is locally constant, hence constant on this connected U. Relative Serre vanishing and cohomology-and-base-change give an integer q_1, independent of H in U, such that for q>=q_1 the degree-q cokernel dimension equals this common Hilbert polynomial. Equivalently, after increasing q_1 if necessary, sheafification introduces no degree-q discrepancy and higher cohomology vanishes uniformly. The degree of the common Hilbert polynomial is the dimension d of the projective support of a fiber, and its leading coefficient is nonnegative. Hence there is A_1 such that dim coker(Phi_H^(q))<=A_1(q+1)^d for all H in U and q>=q_1. For the finitely many degrees below q_1, the cokernel is a quotient of W tensor Sym^(q+2)(T), so enlarging the constant to A gives the same bound for every q>=0. Summing the polynomial bound through Q gives O((Q+1)^(d+1)), with a constant independent of H.

If the fiber support is empty, its Hilbert polynomial is zero. The same uniform q_1 therefore makes every degree-q cokernel zero for q>=q_1.

Finally set r=n(n-1)/2-C>=1. Fact cc43163824c377fb gives projective characteristic dimension max{-1,n-C-2}. For 1<=C<=n-2 this is d=n-C-2, and for C>=n-1 the support is empty. Substitution yields the stated exponents and uniform vanishing case.

## intuition
The BBG symbol matrices have fixed size and degree and vary algebraically with H. After one generic localization their cokernels form a flat projective family, so neither the Hilbert polynomial nor the onset of polynomial behavior can drift with H. The characteristic codimension C+1 then gives the exact exponent saving C below the full-dimensional separation term.

[source_fact: a2505ed5cacdc0a0]
predecessors (DAG): 442fb933624bd538, 8eb8d93b9c43bcb9

## statement
Let f:M^n→R^{n+r} be a smooth immersion, let x∈M, put T:=T_xM and W:=N_{f,x}M, and let h, D, and ∇ denote its second fundamental form, normal connection, and Levi-Civita connection. Put H:=h_x and J_j:=Sym((D,∇)^j h)_x∈W⊗S^{j+2}(T^*) for j≥0, where J_0=H and Sym is total symmetrization over the j derivative slots and the two h-slots. For W-valued symmetric two-tensors P,Q define the polarized Gauss tensor gamma(P,Q) by gamma(P,Q)(X,Y,Z,U)=1/2(⟨P(X,Z),Q(Y,U)⟩+⟨Q(X,Z),P(Y,U)⟩−⟨P(X,U),Q(Y,Z)⟩−⟨Q(X,U),P(Y,Z)⟩). Thus R_x=gamma(H,H). For j≥0 let gamma_H^(j):W⊗S^{j+2}(T^*)→S^j(T^*)⊗K(T) be its symmetrized order-j prolongation, obtained by inserting the j symmetric derivative slots of the input tensor and applying gamma(H,−) to the remaining two slots, where K(T) is the space of algebraic curvature tensors on T. Then, for every j≥1, there is a universal natural polynomial Phi_j, depending only on H,J_1,…,J_{j−1}, such that K_j:=Sym(∇^jR)_x=2 gamma_H^(j)(J_j)+Phi_j(H,J_1,…,J_{j−1}). One may take Phi_1=0.

Let v be an infinitesimal bending of f and set f_t=f+t v, so d/dt|_0(f_t^*g_Euc)=0. Choose any smooth orthogonal identifications iota_t:N_{f_t,x}M→W with iota_0=Id, form H_t and J_j(t) from f_t and transport their normal values by iota_t, and put D_j:=dJ_j(t)/dt|_0. Then D_0,D_1,… satisfy the necessary BBG formal equations 0=2 gamma_H^(0)(D_0) and, for every j≥1, 0=2 gamma_H^(j)(D_j)+2 gamma_{D_0}^(j)(J_j)+dPhi_j|_(H,J_1,…,J_{j−1})(D_0,D_1,…,D_{j−1}). Consequently, after H,J_1,…,J_j and D_0,…,D_{j−1} are fixed, the set of possible D_j satisfying the order-j equation is either empty or an affine translate of ker(gamma_H^(j)). No independent normal-connection-variation history is required: it is already contained in D_j. If another orthogonal identification is used, with infinitesimal normal rotation A∈so(W), then every D_j changes to D_j+A J_j, and the displayed equations remain valid.

Finally, in Monge coordinates F(y)=(y,u(y)) with u(0)=du(0)=0, one has J_j=D^{j+2}u(0)+Psi_j(D^2u(0),…,D^{j+1}u(0)) for a universal polynomial Psi_j. Hence the highest Taylor coefficient D^{j+2}u(0) freely realizes an arbitrary fresh value of J_j while all lower immersion jets, and therefore H,J_1,…,J_{j−1}, remain fixed.

## proof
1. Symmetrization of extrinsic derivatives. Let A_j denote the unsymmetrized j-th covariant derivative (D,∇)^j h at x. We claim inductively that every permutation of the j derivative slots and two h-slots of A_j equals J_j plus a universal polynomial in H,J_1,…,J_{j−1}. For j=0 this is the symmetry of h, and for j=1 it is the Euclidean Codazzi equation, which makes (D,∇)h totally symmetric. For the induction step, adjacent transpositions generate all permutations. Swapping the two h-slots uses the symmetry of h. Swapping a derivative slot with an h-slot uses a covariant derivative of Codazzi; moving the differentiating operators into the required order produces commutators. Swapping two derivative slots directly produces the same commutators. The Ricci commutation formula on W-valued covariant tensors says that each commutator is the normal curvature R^D acting on the W-output minus the intrinsic curvature R acting on the tangent covariant slots, applied to a derivative of h of strictly smaller order; further outside derivatives distribute between the curvature factor and that lower derivative.

Both curvature factors are lower extrinsic data. The Gauss equation is R=gamma(h,h). The Ricci equation is ⟨R^D(X,Y)eta,xi⟩=⟨[A_eta,A_xi]X,Y⟩, where A_eta is the shape operator of h. Thus R and R^D are quadratic polynomials in H. After taking covariant derivatives, their derivatives of order ℓ are universal sums of contractions of derivatives of h of orders at most ℓ. Applying the induction hypothesis to those derivatives rewrites them in H,J_1,…,J_ℓ. In every commutator arising while symmetrizing A_j, ℓ<j. Hence all commutator contributions are universal polynomials in H,J_1,…,J_{j−1}. This proves the claim. It also proves the requested bookkeeping assertion: normal Ricci terms and tangent commutator terms never contain the fresh totally symmetric jet J_j.

2. Triangular differentiated Gauss equation. Because the tangent and normal connections preserve their metrics and pairings, differentiating R=gamma(h,h) j times gives the covariant Leibniz sum in which the derivatives are distributed between the two h-factors. After symmetrizing the j derivative indices, the two summands in which all j derivatives fall on one factor are equal. By Step 1, their fresh part is precisely 2 gamma_H^(j)(J_j); replacing the unsymmetrized A_j by J_j changes only lower-jet terms. Every other Leibniz summand differentiates each h-factor fewer than j times, so Step 1 rewrites it as a universal polynomial in H,J_1,…,J_{j−1}. Their sum, together with the lower commutator corrections, is Phi_j. For j=1 there is no split Leibniz term and Codazzi makes A_1=J_1, so Phi_1=0. The undifferentiated base equation is R_x=gamma(H,H).

3. Linearization along an actual infinitesimal bending. The path f_t=f+t v consists of immersions after shrinking in t. The infinitesimal-bending equation is exactly dot g=0 for g_t=f_t^*g_Euc. The standard variation formula for the Levi-Civita connection,
2g(dot∇_X Y,Z)=(∇_X dot g)(Y,Z)+(∇_Y dot g)(X,Z)−(∇_Z dot g)(X,Y),
therefore gives dot∇=0. It follows from the curvature definition that dot R=0 and then dot(∇^jR)=0 for every j. Apply the triangular identity of Step 2 to each f_t after transporting only its tensor value at x by iota_t. Orthogonality of iota_t preserves the normal pairing in gamma. Differentiating R=gamma(H,H) gives 0=2 gamma_H^(0)(D_0). For j≥1, differentiation of the fresh term gives
2 gamma_H^(j)(D_j)+2 gamma_{D_0}^(j)(J_j),
and differentiation of the lower polynomial gives the displayed dPhi_j term. This proves every formal equation.

The normal connection of f_t is used internally when J_j(t) is formed before transport. Its variation, together with the variation of h_t and all projection terms, is therefore part of the single tensor D_j; no identification of normal bundles on a neighborhood of x and no separate connection-history variable is needed. If iota_t is replaced by Q_t iota_t for Q_t∈O(W), Q_0=Id, and A=dot Q_0, then A∈so(W) and the product rule gives D_j'=D_j+A J_j. Since the triangular identities hold before either identification and gamma and Phi_j are O(W)-equivariant, the equations remain valid. For fixed lower D's the order-j equation has the form 2 gamma_H^(j)(D_j)=a with fixed a, so its solution set is empty or D_j^0+ker(gamma_H^(j)).

4. Free Monge highest jets. Write an immersion near x as F(y)=(y,u(y)) after an ambient rigid motion, with u(0)=du(0)=0. At 0 the tangent and normal spaces are the coordinate factors and h(0)=D^2u(0). In any covariant derivative of h, the only term containing a derivative of u of order j+2 is the raw derivative D^{j+2}u(0), with coefficient the identity on W; derivatives of the tangent and normal projections and of the induced connection use derivatives of u of order at most j+1. Total symmetrization leaves D^{j+2}u(0) unchanged because it is already symmetric. This gives the displayed formula for J_j. Adding to u an arbitrary W-valued homogeneous polynomial of degree j+2 changes D^{j+2}u(0), and hence J_j, arbitrarily while leaving all derivatives of u through order j+1 fixed. This proves the stated free realization and agrees with verified fact 8eb8d93b9c43bcb9.

## intuition
The Gauss equation is quadratic in h. At derivative order j its only genuinely new term comes from putting all derivatives on one h-factor, twice. Codazzi and Ricci commutation convert every failure of full symmetry into lower curvature and hence lower extrinsic jets. Thus actual bendings map into the BBG formal history with triangular affine fibers, while Monge coordinates show each fresh symmetric extrinsic jet is an independent raw immersion coefficient.

[source_fact: b38b20088526020d]
predecessors (DAG): 978faa72037df509, cc43163824c377fb

## statement
Let X be a normal integral Noetherian scheme, let F and E be finite-rank locally free O_X-modules, and let phi:F->E be an O_X-linear morphism with image I. Assume that the support of E/I has codimension at least two. Then every O_X-linear morphism psi:F->E satisfying ker(phi) contained in ker(psi) has a unique factorization psi=A composed with phi for an O_X-linear endomorphism A:E->E. Equivalently, restriction along I->E induces isomorphisms of sheaves Hom(E,E)->Hom(I,E) and of global morphism spaces.

Specialize as follows. Let T be a complex vector space of dimension n>=2, let W be a complex vector space with a fixed nondegenerate symmetric bilinear form, let K be the space of algebraic curvature tensors on T, let X=Proj(Sym T), let F=K^* tensor O_X, and let E=W^* tensor O_X(2). For H and B in W tensor Sym^2(T^*), let phi_H and phi_B be their degree-zero BBG dual polarized-Gauss sheaf maps. If the support of coker(phi_H) has codimension at least two and ker(phi_H) is contained in ker(phi_B), then there is a unique constant A in End(W^*) such that phi_B=A phi_H, and B=A^*H, where A^*:W->W is defined by (A^*w)^flat=A(w^flat) using the fixed bilinear form. In particular, the BBG conclusion holds for every BBG-general H with dim(W)<n(n-1)/2; no genericity or cokernel hypothesis on B is required.

## proof
First prove the general assertion. Since psi annihilates ker(phi), it descends uniquely through F/ker(phi). The first isomorphism theorem identifies this quotient with I=im(phi), so there is a unique morphism theta:I->E satisfying psi=theta composed with phi, where phi is viewed as a surjection F->I.

We show that theta extends uniquely to E. Write I^vee=Hom(I,O_X). Locally on X, choose a finite locally free presentation F_1->F_0->I->0. Dualizing gives
0 -> I^vee -> F_0^vee -> F_1^vee.
Thus I^vee is locally the kernel of a morphism between locally free sheaves. Fact 978faa72037df509 shows that I^vee is reflexive. Let U be the complement of Supp(E/I). By hypothesis X\U has codimension at least two, and I|_U=E|_U. Hence I^vee|_U=E^vee|_U. Both I^vee and E^vee are reflexive, so the codimension-two extension property in fact 978faa72037df509 gives the canonical isomorphism E^vee->I^vee induced by restriction.

Because E is locally free, there are canonical identifications
Hom(I,E)=I^vee tensor E
and
Hom(E,E)=E^vee tensor E.
Under these identifications, restriction Hom(E,E)->Hom(I,E) is the tensor product with E of E^vee->I^vee, and is therefore an isomorphism. Consequently theta is the restriction of a unique endomorphism A:E->E, and psi=A phi. This proof also shows that I itself need not be reflexive or S_2; reflexivity of its dual is sufficient.

Now consider the BBG specialization. Let flat:W->W^* be the isomorphism w->(w,·) supplied by the fixed nondegenerate symmetric bilinear form. For a scalar h in Sym^2(T^*), define Gamma_h(b) for b in Sym^2(T^*) by
Gamma_h(b)(x,y,z,t)=h(x,z)b(y,t)+b(x,z)h(y,t)-h(x,t)b(y,z)-b(x,t)h(y,z),
and let tau_h:K^*->Sym^2(T) be the dual of b->Gamma_h(b). If H=sum_mu e_mu tensor h_mu in a basis orthonormal for the bilinear form, the degree-zero BBG map is
phi_H(lambda)=sum_mu flat(e_mu) tensor tau_{h_mu}(lambda),
viewed as the degree-two sheaf map F->E. For A in End(W^*), define A^*=flat^{-1} A flat in End(W). The displayed component formula gives phi_{A^*H}=A phi_H.

Apply the general assertion to phi=phi_H and psi=phi_B. We obtain a unique global endomorphism of E with phi_B=A phi_H. Since
Hom(E,E)=End(W^*) tensor O_X
and H^0(X,O_X)=C, this endomorphism is a constant A in End(W^*); it need not be invertible.

It remains to recover B. The linear assignment H->phi_H is injective for n>=2. Indeed, if a scalar h is nonzero, choose x in T with h(x,x) nonzero, choose y independent of x, and choose b in Sym^2(T^*) with b(y,y)=1 and b(x,x)=b(x,y)=0. Then Gamma_h(b)(x,y,x,y)=h(x,x) is nonzero. Thus b->Gamma_h(b), and hence its dual tau_h, is nonzero. Applying this to each W-component proves injectivity. Since phi_B=A phi_H=phi_{A^*H}, injectivity gives B=A^*H.

Finally, let H be BBG-general and put r=dim W. Fact cc43163824c377fb identifies the support of coker(phi_H) with the characteristic variety and gives its dimension as max{-1,r-1-(n-1)(n-2)/2}. If r<n(n-1)/2, this dimension is at most n-3, whereas dim X=n-1. Thus the cokernel support has codimension at least two, and the stated BBG corollary follows.

## intuition
Kernel inclusion says the second map depends only on the image of the first. The only possible obstruction to extending that dependence to the whole target lives where the first map is not surjective. When this locus has codimension at least two, duality and Hartogs extension remove the obstruction: maps from the image to the vector bundle are exactly endomorphisms of the vector bundle. For the BBG target all such endomorphisms are constant normal-space matrices, and degree-zero Gauss polarization faithfully records the quadratic form.

[source_fact: 325bc620f2ab7581]
predecessors (DAG): d6940fd332506373, a2505ed5cacdc0a0, 6942df6e8d8f2afb

## statement
Let f:M→R^m be a smooth isometric immersion, let T be an infinitesimal bending, put f_t=f+tT, and let (beta,E) be the Dajczer–Jimenez associated pair of T as in fact d6940fd332506373. On a neighborhood of any base point there are smooth orthogonal bundle isomorphisms iota_t:N_{f_t}M→N_fM with iota_0=Id such that, after transporting the second fundamental form h_t and normal connection D^t by iota_t, their first variations are dot h=beta and dot D=E. For an arbitrary other orthogonal identification hat iota_t=Q_t iota_t, where Q_0=Id and A:=dot Q_0∈so(N_fM), the transported variations are dot hat h=beta+A h and dot hat D=E−D A. In particular, the base BBG variation D_0 in fact a2505ed5cacdc0a0 satisfies D_0=beta+A h for some skew-adjoint A, so D_0 lies in End(N_fM) composed with h if and only if beta does. If D_0=a composed with h, the self-adjoint normal-metric state a+a^* is independent of the chosen orthogonal normal identification.

## proof
Write L(X):=tilde∇_X T and B(X,Y):=tilde∇_X(L(Y))−L(∇_X Y), so beta(X,Y)=B(X,Y)^perp. Let Y:N_fM→df(TM) be the tangent-valued normal map characterized by ⟨Y eta,df(X)⟩+⟨eta,L(X)⟩=0. These are the definitions used in the associated pair, and E is characterized by E(X,eta)=h(X,Y eta)+(L(A_eta X))^perp.

First choose a horizontal identification. The orthogonal projection from N_fM to N_{f_t}M is an isomorphism for small t. Composing it with the inverse square root of its positive Gram operator gives a smooth orthogonal isomorphism from N_fM to N_{f_t}M; let iota_t be its inverse. If eta is a normal section and eta_t:=iota_t^{-1}eta, differentiating ⟨eta_t,df_t(X)⟩=0 gives
⟨dot eta,df(X)⟩+⟨eta,L(X)⟩=0.
The polar normalization has no first-order normal component, so dot eta=Y eta. This also follows by choosing an orthonormal normal frame whose derivative has zero normal component.

For the transported second fundamental form, pair with a fixed normal eta. Since eta_t is normal to f_t,
⟨iota_t h_t(X,Y),eta⟩=⟨h_t(X,Y),eta_t⟩=⟨tilde∇_X(df_t(Y)),eta_t⟩.
Differentiating at t=0 yields
⟨tilde∇_X L(Y),eta⟩+⟨tilde∇_X(df(Y)),Y eta⟩.
Use tilde∇_X L(Y)=B(X,Y)+L(∇_X Y) and the Gauss formula tilde∇_X(df(Y))=df(∇_X Y)+h(X,Y). The definition of Y gives
⟨L(∇_X Y),eta⟩+⟨df(∇_X Y),Y eta⟩=0,
while h(X,Y) is normal and Y eta is tangent. The derivative is therefore ⟨beta(X,Y),eta⟩. Hence dot h=beta.

Let D_t denote the normal connection transported by iota_t. For fixed normal sections eta,xi and their horizontal representatives eta_t,xi_t,
⟨D_{t,X}eta,xi⟩=⟨tilde∇_X eta_t,xi_t⟩.
Differentiating and using dot eta=Y eta and dot xi=Y xi gives
⟨tilde∇_X(Y eta),xi⟩+⟨tilde∇_X eta,Y xi⟩.
The first term is ⟨h(X,Y eta),xi⟩. By the Weingarten formula tilde∇_X eta=−df(A_eta X)+D_X eta, the second is −⟨df(A_eta X),Y xi⟩=⟨xi,L(A_eta X)⟩, where the last equality again uses the definition of Y. Thus the sum is ⟨h(X,Y eta)+(L(A_eta X))^perp,xi⟩=⟨E(X,eta),xi⟩. Hence dot D=E.

Now let hat iota_t=Q_t iota_t with Q_t orthogonal, Q_0=Id, and A=dot Q_0. Orthogonality gives A^*=-A. The transported second fundamental form is hat h_t=Q_t h_t, so dot hat h=beta+A h. The transported normal connection is hat D_t=Q_t D_t Q_t^{-1}. For a fixed normal section eta,
d/dt|_0(hat D_{t,X}eta)=A D_Xeta+E(X,eta)+D_X(−A eta)=E(X,eta)−(D_XA)eta.
Thus dot hat D=E−D A. This is exactly the infinitesimal orthogonal gauge action in fact 6942df6e8d8f2afb.

At a single base point the D_0 of fact a2505ed5cacdc0a0 is dot hat h, hence D_0=beta+A h. Adding the skew A does not change whether the tensor is in the End(N_fM)-span of h. If D_0=a h, then beta=(a−A)h and (a−A)+(a−A)^*=a+a^*, proving the final gauge-invariance assertion.

## intuition
The associated pair is precisely the geometric first variation of the second fundamental form and normal connection in a horizontal normal gauge. Any other orthogonal identification adds exactly the standard skew normal gauge, so the BBG GL-span conclusion passes without loss to the same-span Dajczer–Jimenez system.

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

[source_fact: 83262d07e4a149ea]
predecessors (DAG): 6942df6e8d8f2afb, c5b0dc4890fa8b00, 8eb8d93b9c43bcb9, 854baf492632f543

## statement
Let n and C be integers with n>=2 and C>=1, put p:=n(n+1)/2 and r:=p-n-C, and assume r>=1. Let V=R^n and W=R^r with its Euclidean inner product. For a smooth Monge immersion germ f_F:(V,0)->V direct_sum W, f_F(x)=(x,F(x)), with F(0)=0 and dF(0)=0, let g,D,h,R^D be its induced metric, normal connection, second fundamental form, and normal curvature. Consider a self-adjoint normal endomorphism jet s and an End(W)-valued one-form jet c subject to the same-span system
(G) Gamma_h(s)=0,
(C) c_X h(Y,Z)=c_Y h(X,Z),
(M) D_Xs=c_X+c_X^*,
(R) (d^D c)(X,Y)=R^D(X,Y) composed with s,
where Gamma_h(s)(X,Y,Z,T)=<s h(X,Z),h(Y,T)>-<s h(X,T),h(Y,Z)>.
There are integers Q>=0 and k=Q+2 and a nonempty real Zariski-open subset U of the space of k-jets j_0^kF such that:
(i) h_0:S^2V->W is surjective and its complexification satisfies h_0(ker(xi),V_C)=W_C for every nonzero xi in V_C^*;
(ii) every formal Q-jet (s,c) at 0 satisfying the covariant prolongations of (G) through order Q, of (M) and (C) through order Q-1, and of (R) through order Q-2 has s(0)=0 (equations of negative prolongation order are omitted).
Consequently, let f:M^n->R^(n+r) be a smooth immersion on an open set O whose normalized k-jet at every point belongs to the coordinate-invariant saturation of U. Then every smooth solution (s,c) of (G)-(R) on O satisfies s identically zero and c identically zero. In particular, every same-span linearized Gauss-Codazzi-Ricci variation along f is pure infinitesimal orthogonal normal gauge.

## proof
We use verified facts 6942df6e8d8f2afb, c5b0dc4890fa8b00, 8eb8d93b9c43bcb9, and 854baf492632f543.

1. Formal jet coordinates and the weighted top symbol.
At 0 use fully symmetrized covariant derivatives as jet coordinates:
S_j:=Sym(D^j s) for j>=0, and C_j:=Sym(D^j c) for j>=0, where Sym acts on the derivative slots and leaves the one-form slot of c separate. Any unsymmetrized iterated covariant derivative can be rewritten as the corresponding symmetrized derivative plus terms involving lower derivatives of s or c and derivatives of the background curvature. This follows inductively from the commutator identity D_XD_Y-D_YD_X=curvature action: each interchange of two adjacent derivative slots replaces their antisymmetric part by a curvature term and lowers the number of derivatives falling on the unknown. Therefore these symmetrized tensors are valid highest-order coordinates for the prolongation calculation.

At level q>=2, the new highest unknowns are S_q and C_(q-1). They occur in (M) prolonged q-1 times, (C) prolonged q-1 times, and (R) prolonged q-2 times. The pure characteristic equations at a nonzero complex covector xi are
xi(X)S=C_X+C_X^*,
xi(X)C_Y-xi(Y)C_X=0,
C_X h(Y,Z)=C_Y h(X,Z).
Choose E in V_C with xi(E)=1. The second equation gives C_X=xi(X)C_E. If Y belongs to ker(xi), the third equation with X=E gives C_E h(Y,Z)=0 for all Z. On the locus h(ker(xi),V_C)=W_C this implies C_E=0, then C=0, and the first equation implies S=0. Verified fact c5b0dc4890fa8b00 proves that the required spanning locus is nonempty Zariski open at r=p-n-C and that the resulting weighted symbol module has finite length. Hence there is q_0 such that, for every q>=q_0, the full prolonged top-symbol map tau_(q-1) on (S_q,C_(q-1)) supplied by these prolonged (M),(C),(R) equations is injective.

2. Order triangularity and the exact fresh Gauss term.
The q-1 prolongations of (M) and (C), and the q-2 prolongation of (R), use derivatives of h of order at most q-1. Indeed (M) contains no h, (C) contains h without derivatives, and (R) contains R^D, which is algebraic in h by the Ricci equation; differentiating them the listed number of times gives those bounds. Derivatives of the background tangent and normal connections which arise when covariant derivatives are expanded are also determined by the (q+1)-jet of the Monge map. Changing only the homogeneous Taylor coefficient of F of degree q+2 leaves that (q+1)-jet fixed. Verified fact 8eb8d93b9c43bcb9 proves more precisely that the resulting fresh tensor
H^(q):=Sym(D^q h)_0 in W tensor S^(q+2)(V^*)
can be varied arbitrarily while every lower immersion jet, hence every coefficient in the new (M),(C),(R) equations, stays fixed.

Define the symmetric bilinear polarization of the Gauss map by
2 gamma(A,B)(X,Y,Z,T)
=<A(X,Z),B(Y,T)>+<B(X,Z),A(Y,T)>
-<A(X,T),B(Y,Z)>-<B(X,T),A(Y,Z)>.
Put D_0:=s(0) composed with h_0. Apply q fully symmetrized covariant derivatives to (G). The terms in which all q derivatives fall on s give Gamma_(h_0)(S_q). The terms in which all q derivatives fall on one of the two occurrences of h give
2 gamma_(D_0)^(q)(H^(q)),
where gamma_(D_0)^(q) means that the q derivative slots are those of H^(q). Every other Leibniz term uses only H^(j) with j<=q-1 and S_j with j<=q-1. Commuting covariant derivatives changes only such lower terms by the commutator calculation in Step 1. Thus the new Gauss equation has the exact form
Gamma_(h_0)(S_q)+2 gamma_(D_0)^(q)(H^(q))+L_q=0,
where L_q is independent of H^(q).

If s(0) is nonzero, then D_0 is nonzero because h_0 is surjective. Verified fact 8eb8d93b9c43bcb9 proves for every q that the linear map H^(q) maps to 2 gamma_(D_0)^(q)(H^(q)) is nonzero. For completeness, its detection argument chooses w in W so that the scalar symmetric form d(X,Z)=<D_0(X,Z),w> is nonzero, chooses u with d(u,u) nonzero, chooses v independent of u and ell in V^* with ell(u)=0 and ell(v)=1, and takes H^(q)=w tensor ell^(q+2). Evaluation with all derivative slots equal to v and with (X,Y,Z,T)=(u,v,u,v) equals d(u,u), up to the displayed nonzero normalization. Thus there is no polarization or zero-divisor degeneration.

3. Generic-function-field stabilization.
Let J_q be the affine space of Monge Taylor coefficients of F through degree q+2, restricted to the nonempty open locus in Step 1, let R_q be its real coordinate ring localized at the defining nonzero open polynomials, and let K_q=Frac(R_q). The triangular Taylor statement in verified fact 8eb8d93b9c43bcb9 says that, after a triangular change of coordinates over lower jets, the coordinates of H^(q) are algebraically independent over K_(q-1). Let K_infinity be a common overfield containing all K_q.

For each q let E_q be the K_q-vector space of formal unknown jets (S_0,...,S_q,C_0,...,C_(q-1)) satisfying (G) through q, (M) and (C) through q-1, and (R) through q-2. Base-change every E_q to K_infinity. Restriction of jets gives a linear map rho_q:E_q->E_(q-1). If q>=q_0 and an element lies in ker(rho_q), all its lower unknown jets vanish. Its remaining top pair (S_q,C_(q-1)) then lies in ker(tau_(q-1)), which is zero by Step 1. Hence rho_q is injective.

It follows that dim(E_q) is a nonincreasing sequence of nonnegative integers for q>=q_0, so it is constant for all q greater than or equal to some finite q_1. Fix q>q_1. Suppose that evaluation of s(0) is nonzero on E_(q-1). Since E_(q-1) is defined over K_(q-1), choose z in E_(q-1) over K_(q-1) with s(0) nonzero. Constancy of dimension and injectivity make rho_q an isomorphism after base change, so z has a lift in E_q.

The new (M),(C),(R) equations have coefficients in K_(q-1) and do not involve H^(q), by Step 2. Their top-symbol map is injective, so their solution for the top pair (S_q,C_(q-1)), if it exists, is unique. A linear system with coefficients and right side in K_(q-1) which has a unique solution after a field extension has that solution already over K_(q-1): choose a full-column-rank square minor and use its inverse. Therefore the unique top pair lifting z is independent of the algebraically independent variables H^(q).

Insert this lift into the q-th Gauss equation from Step 2. Its first and third terms belong to K_(q-1), whereas its middle term is a linear polynomial in H^(q) with nonzero coefficient because s(0) is nonzero. Such an expression cannot vanish in K_(q-1)(H^(q)). This contradicts the existence of the lift. Hence evaluation of s(0) is zero on E_(q-1). Taking Q=q-1 proves the kernel inclusion over the finite fraction field K_Q.

This is the step which excludes highest-unknown absorption. In an equation such as u'=a(x)u, the fresh derivative of a occurs in the same recursive equation that determines the highest derivative of u. Here H^(q) is absent from all equations that uniquely determine (S_q,C_(q-1)) and appears only afterward in the Gauss compatibility equation.

4. Descent to a nonempty real Zariski-open finite-jet locus.
Choose bases and write the finite prolonged system defining E_Q as A(theta)z=0, where theta is the Monge (Q+2)-jet and A has entries in the localized coordinate ring R_Q. Let e be the constant matrix extracting s(0) from z. Step 3 says over K_Q that ker A is contained in ker e. Linear duality over a field makes this equivalent to every row of e lying in the row space of A, or equivalently
rank([A;e])=rank(A).
Let a be this generic rank and choose a nonzero a by a minor Delta of A (if a=0, the displayed rank equality forces e=0, impossible because e extracts a nonzero coordinate space, so a>0). Clear the localization denominators and retain their nonvanishing. Since the appended matrix has rank a over K_Q, all its (a+1)-minors vanish identically in R_Q. On the nonempty real Zariski-open locus Delta nonzero, A(theta) has rank a and [A(theta);e] has rank a. Hence ker A(theta) is contained in ker e, proving (ii). Intersecting with the open spanning and surjectivity locus gives U. It is nonempty over R because the localized coordinate ring is a domain with real affine Monge jet space Zariski dense in its complexification, and a finite product of nonzero real polynomials cannot vanish at every real point.

5. Smooth solutions and gauge.
Let f and (s,c) be as in the consequence. At each x, the Q-jet of a smooth solution satisfies every differentiated equation used to form A, so property (ii) gives s(x)=0. Thus s is identically zero on O. Verified fact 854baf492632f543 applies pointwise to (C) and (M), using surjectivity of h, and gives c identically zero. Finally, verified fact 6942df6e8d8f2afb identifies s=c=0 exactly with a pure infinitesimal orthogonal normal gauge. This proves every assertion.

## intuition
Finite type makes the higher state jet uniquely determined by lower state data. A genuinely fresh second-fundamental-form jet does not enter that determining subsystem, but it enters the next Gauss compatibility row and detects every nonzero base value of s. Over the generic jet field, eventual stabilization would force every state to survive this independent row, which is impossible unless s(0)=0. Generic row-space inclusion then produces the required finite-jet open condition.

[source_fact: f3d3514fd8278b77]
predecessors (DAG): 46dafb510242359c, 490d61d9329ff7c7, 7f6a211d3315ae3b, a2505ed5cacdc0a0, 325bc620f2ab7581

## statement
Let n and C be integers with n>=2 and C>=1, put p:=n(n+1)/2 and r:=p-n-C=n(n-1)/2-C, and assume r>=1. Let T_R=R^n and let W_R=R^r with its Euclidean inner product. For an integer k>=2, let MMonge_{n,r}^k be the real vector space of k-jets at 0 of maps F:T_R->W_R with F(0)=0 and dF(0)=0, regarded as normalized Monge immersion jets x->(x,F(x)).

There are an integer q>=0, with k_A:=q+2, and a nonempty real Zariski-open subset A_lin of MMonge_{n,r}^{k_A} with the following property. Let f be a smooth Euclidean immersion, let x be a point, and suppose that after source coordinates and an orthogonal target normalization its k_A-jet at x is represented by an element of A_lin. Let h be its second fundamental form, let H:=h_x:S^2(T_xM)->N_{f,x}M, and let v be any infinitesimal bending of f. If beta is the second-fundamental-form component of the Dajczer--Jimenez associated pair of v, then
beta_x=a_x composed with H
for a unique endomorphism a_x of N_{f,x}M. Consequently, if the normalized k_A-jet of f belongs to A_lin at every point of an open set, then beta=a composed with h there for a smooth normal-bundle endomorphism field a.

More precisely, q can be chosen so that, on the common generic locus of facts 490d61d9329ff7c7 and 7f6a211d3315ae3b, if Z_{q-1}(H,J_1,...,J_{q-1}) is the vector space of all sequences (D_0,...,D_{q-1}) satisfying the linearized triangular BBG equations of fact a2505ed5cacdc0a0 through order q-1, then
binomial(n+q-e-1,n-1)>dim_C Z_{q-1}(H,J_1,...,J_{q-1})-1,
where e is the uniform detecting degree of fact 490d61d9329ff7c7 after complexification. The open set A_lin may be chosen as the pullback, under the triangular Monge-jet coordinates (H,J_1,...,J_q), of the complement of the Zariski closure of the incidence of projective lower histories with D_0 not in End(W) composed with H that extend through order q. Thus A_lin has a finite polynomial nonvanishing certificate.

## proof
All dimension arguments are first made over C and then descended to the real form.

1. Common generic reference locus and history bound. Intersect the nonempty generic loci in facts 490d61d9329ff7c7 and 7f6a211d3315ae3b, after complexification, and shrink further to the surjective locus for H:S^2T->W. Denote the resulting nonempty conjugation-invariant open set by U. The complex rank-amplification assertion used below also follows directly from fact 46dafb510242359c: if e is its uniform detecting degree, D is not in S_H:=End(W) composed with H, and lambda_0 in P_H^(e) satisfies Phi_D^(e)(lambda_0) nonzero, then multiplication by every element of Sym^(q-e)T produces lambda in P_H^(q) with Phi_D^(q)(lambda) nonzero. Since Sym(T) is an integral domain, the resulting subspace in the image has dimension
c_q:=dim Sym^(q-e)T=binomial(n+q-e-1,n-1).
Thus rank(Phi_D^(q)|P_H^(q))>=c_q for every complex D not in S_H and every q>=e. This is the complex version of the real conclusion of fact 490d61d9329ff7c7.

Fix H in U and base extrinsic jets J_1,...,J_{q-1}. Let Z_j(H,J_1,...,J_j) be the vector space of sequences (D_0,...,D_j) satisfying the equations in fact a2505ed5cacdc0a0 through order j. These equations are homogeneous linear equations in the D_i. At order zero, Z_0=ker gamma_H^(0). For j>=1, fact a2505ed5cacdc0a0 says that every nonempty fiber of the truncation Z_j->Z_{j-1} is an affine translate of ker gamma_H^(j). Therefore
dim Z_{q-1}<=sum_{j=0}^{q-1} dim ker gamma_H^(j).
Finite-dimensional duality identifies dim ker gamma_H^(j) with dim coker Phi_H^(j). Fact 7f6a211d3315ae3b gives a constant A, uniform on U, such that the last sum is at most A(q+1)^(n-C-1) when 1<=C<=n-2. When C>=n-1, the high-degree cokernels vanish uniformly, so the sums are bounded by one constant independent of q. In both cases c_q is a polynomial in q of degree n-1 with positive leading coefficient, whereas the displayed history bound has degree at most n-C-1<n-1. Choose one q>=e so large that
c_q>dim Z_{q-1}-1
for every H in U and every choice of J_1,...,J_{q-1}.

2. Elimination of D_q and the codimension of one bad-history fiber. Fix a lower history z=(D_0,...,D_{q-1}) in Z_{q-1}. The order-q equation of fact a2505ed5cacdc0a0 is
2 gamma_H^(q)(D_q)+2 gamma_{D_0}^(q)(J_q)+L_q(z)=0,
where L_q(z):=dPhi_q(D_0,...,D_{q-1}) depends linearly on z and polynomially on H,J_1,...,J_{q-1}, but does not depend on the fresh tensor J_q. This equation has a solution D_q only if its right-hand side annihilates the kernel P_H^(q) of the transpose Phi_H^(q). Equivalently, for every lambda in P_H^(q),
2 <Phi_{D_0}^(q)(lambda),J_q>+<lambda,L_q(z)>=0.   (*)
Conversely these equations are also sufficient, because in finite dimensions the annihilator of ker Phi_H^(q) is im gamma_H^(q).

Suppose D_0 is not in S_H. The coefficient map in (*) from J_q to (P_H^(q))^* is the transpose of Phi_{D_0}^(q)|P_H^(q), so its rank is at least c_q by Step 1. Hence, for fixed z, the set of fresh tensors J_q for which z extends to order q is either empty or an affine linear subspace of W tensor Sym^(q+2)(T^*) of codimension at least c_q. Scaling z scales every equation in (*), so the same affine subset is attached to its projective class [z].

3. Universal incidence and the open good locus. Let
B:=U times product_{j=1}^{q-1}(W tensor Sym^(j+2)(T^*))
be the irreducible parameter space of H and lower base jets. Over B, impose the homogeneous linear triangular equations through order q-1 on the finite vector space of variables (D_0,...,D_{q-1}). Their solution set is an algebraic family whose fiber over every b in B is Z_{q-1}(b). Projectivize the nonzero history variables, and retain the constructible subset on which D_0 is not in S_H. Call this constructible projective-history set Z_tr. The fiber dimension estimate in Step 1 gives
dim Z_tr<=dim B+sup_b dim Z_{q-1}(b)-1.

Let G_q:=W tensor Sym^(q+2)(T^*) and form the constructible incidence I contained in Z_tr times G_q cut out by equations (*). Step 2 and the fiber-dimension inequality give
dim I<=dim B+sup_b dim Z_{q-1}(b)-1+dim G_q-c_q
<dim B+dim G_q.
By Chevalley's theorem the image of I in B times G_q is constructible, and its Zariski closure has dimension at most dim I. It is therefore a proper closed subset. Let O be its complement. Then O is a nonempty Zariski-open subset of the finite space of tuples (H,J_1,...,J_q). For a tuple in O, no lower history with D_0 outside S_H extends through the order-q equation. Every full history through order q consequently has D_0 in S_H.

This construction does not infer that an abstract kernel inclusion is open. The good set is explicitly the complement of the Zariski closure of a constructible bad incidence whose dimension is strictly smaller than the parameter space. Since all the maps, equations, U, and S_H are defined over R, the proper closed set and O are defined over R. Real points are Zariski dense in the real affine parameter space, so O has a nonempty real Zariski-open locus. Replacing O by a nonempty principal open subset shows that membership has one finite polynomial nonvanishing certificate.

4. Passage to Monge jets and actual bendings. Fact a2505ed5cacdc0a0 gives, in normalized Monge coordinates,
J_j=D^(j+2)F(0)+Psi_j(D^2F(0),...,D^(j+1)F(0)),
with identity coefficient on the fresh derivative D^(j+2)F(0). Recursively, the map from (D^2F(0),...,D^(q+2)F(0)) to (H,J_1,...,J_q) is a triangular polynomial isomorphism. Pulling the nonempty real open O back by this isomorphism defines the asserted nonempty real Zariski-open A_lin in MMonge_{n,r}^{q+2}.

Let v be an actual infinitesimal bending. Fact a2505ed5cacdc0a0 associates to v a history (D_0,...,D_q) satisfying every triangular equation through order q. At an A_lin jet, Step 3 forces D_0 in S_H. Fact 325bc620f2ab7581 says D_0=beta_x+A H for some skew-adjoint A, and therefore D_0 belongs to End(W) composed with H if and only if beta_x does. Hence beta_x=a_x composed with H. Surjectivity of H makes a_x unique: if a_x H=0, then a_x=0.

If the A_lin condition holds at every point, choose locally a smooth right inverse R of the surjective bundle map h:S^2TM->N_fM. The unique coefficient is a=beta composed with R, so it varies smoothly. This proves the final assertion.

## intuition
The lower compatible bending histories occupy only O(q^(n-C-1)) parameters, but every transverse base variation makes the q-th fresh second-fundamental-form jet satisfy Theta(q^(n-1)) independent affine equations. For large q, the universal bad incidence has smaller dimension than the fresh-jet space. Removing its closure gives an honest finite polynomial open condition, and the actual-bending triangular identities place every bending inside this formal incidence.

[source_fact: f5ab815815ce43e8]
predecessors (DAG): f3d3514fd8278b77, 83262d07e4a149ea, 5ed40ac76a7a6fd9, 6d53803e8bff0b1c, 14032ef8276c013d, a0cdbb36114c6988, c017bc991d2305ed

## statement
Let n and N be integers with n>=2 and n<=N<p:=n(n+1)/2. For every smooth n-manifold M there are an integer K>=2 and a subset O_{n,N}(M) of the raw immersion-jet bundle J^K_imm(M,R^N), natural under changes of source coordinates and ambient Euclidean motions, with the following properties.

(1) The locus O_{n,N}(M) is open, and its intersection with every fiber J^K_{x,imm}(M,R^N) is dense in the ordinary Euclidean topology. In positive codimension it is obtained from normalized Monge loci which are real Zariski-open, but the raw saturated locus O_{n,N}(M) itself is asserted only to be ordinary open and dense, not Zariski-open.

(2) If W is a connected coordinate ball in M and f:W->R^N is a smooth immersion satisfying j_x^K f in O_{n,N}(M) for every x in W, then every infinitesimal bending v of f is the restriction of one ambient Euclidean Killing field: there are a single constant vector b in R^N and a single constant skew-adjoint linear map A:R^N->R^N such that v=b+A composed with f on W.

(3) Let x_0 be any point of M and let B_0 be any coordinate ball about x_0 whose compact closure lies in one coordinate chart. Let E=C-infinity(closure(B_0),R^N) be the Frechet space of maps smooth on a neighborhood of closure(B_0), and let I be its open subset of immersions. Then
G={f in I:j^K_{x_0}f in O_{n,N}(M)}
is C-infinity open and dense in I. Every f in G has an exactly locally rigid pointed germ at x_0: after shrinking to a connected coordinate ball U about x_0, there is a convex C-infinity-open neighborhood V of f restricted to U such that any f_1,f_2 in V inducing the same metric on U satisfy f_1=Q composed with f_2+b for one constant Q in O(N) and one constant b in R^N.

If N=n one may take K=2 and O_{n,n}(M)=J^2_imm(M,R^n), so every marked immersion belongs to G. In particular, when n=2 the only integer N with n<=N<n(n+1)/2 is N=2 and this codimension-zero case applies. The conclusion is pointed-germ and function-space local rigidity. It does not assert Gromov's stronger statement that the metric-inducing map modulo Euclidean motions is one-to-one on one open dense subset of the entire quotient immersion space.

## proof
Put r:=N-n and C:=p-N. Since N<p, one has C>=1.

First assume r>=1. Fact f3d3514fd8278b77 supplies an order k_A>=2 and a nonempty real Zariski-open locus U_A of normalized Monge k_A-jets. Pointwise membership in its coordinate-invariant saturation forces the second-fundamental-form component beta of every infinitesimal bending to have the same-span form beta=a composed with h for a unique smooth normal-bundle endomorphism field a. Fact 83262d07e4a149ea supplies an order k_B>=2 and a nonempty real Zariski-open locus U_B of normalized Monge k_B-jets. Its locus has fiberwise-surjective second fundamental form, and pointwise membership in its coordinate-invariant saturation forces the gauge-invariant state of every same-span linearized Gauss-Codazzi-Ricci variation to satisfy s=a+a^*=0 and c=0.

Let K=max{k_A,k_B}. Pull U_A and U_B back by the two surjective Monge-jet truncation maps to normalized Monge K-jet space. The pullbacks remain nonempty real Zariski-open. Apply fact 5ed40ac76a7a6fd9 separately to these two lifted loci. It gives coordinate-invariant raw loci O_A and O_B in J^K_imm(M,R^N), each ordinary open and dense in every raw immersion-jet fiber. Define
O_{n,N}(M):=O_A intersection O_B.
This is coordinate invariant, ordinary open, and dense in every fiber because it is the intersection of two open dense subsets of a finite-dimensional jet fiber. This argument deliberately makes no assertion that either raw saturation, or their intersection, is Zariski-open.

Let f:W->R^N have all K-jets in O_{n,N}(M), and let v be an infinitesimal bending. Membership in O_A and fact f3d3514fd8278b77 give beta=a composed with h on W. Membership in O_B and fact 83262d07e4a149ea give fiberwise surjectivity of h and s=a+a^*=0 (indeed also c=0) for the associated same-span variation. A coordinate ball is simply connected, so fact 6d53803e8bff0b1c applies and yields v=b+A composed with f on all of W for one constant vector b and one constant skew-adjoint A. This proves (2) in positive codimension.

Now assume r=0, so N=n. Take K=2 and O_{n,n}(M)=J^2_imm(M,R^n). Let f:W->R^n be an immersion on a connected coordinate ball and let v be an infinitesimal bending. At each x in W choose a connected neighborhood W_x on which f is a diffeomorphism onto an open subset of R^n, use y=f as coordinates, and put w=v composed with f^{-1}. The infinitesimal-bending equation becomes the Euclidean Killing equation
K_{ij}:=partial_i w_j+partial_j w_i=0.
Commutativity of mixed partials gives
2 partial_i partial_j w_k=partial_i K_{jk}+partial_j K_{ik}-partial_k K_{ij}=0.
Thus all second derivatives of w vanish on the connected target chart. Hence w(y)=A_x y+b_x there, where A_x is constant and skew-adjoint because K_{ij}=0. Equivalently, v=A_x composed with f+b_x on W_x.

These local affine Killing data patch to one pair on W. Indeed, if two such source neighborhoods overlap, then on a smaller nonempty open overlap
(A_x-A_{x'}) composed with f+(b_x-b_{x'})=0.
The immersion f is a local diffeomorphism, so the image of that smaller overlap contains a nonempty open subset of R^n. An affine map which vanishes on a nonempty open subset has zero linear and constant parts. Therefore A_x=A_{x'} and b_x=b_{x'}. The uniquely determined pair (A_x,b_x) is consequently locally constant as a function of x, and connectedness of W makes it constant. This proves (2) in codimension zero on the entire original coordinate ball, without assuming f is globally injective. Fact a0cdbb36114c6988 independently gives exact local rigidity of every codimension-zero immersion germ.

In either codimension, O_{n,N}(M) is open, dense in the marked fiber, and has the finite-jet infinitesimal-rigidity property just proved. Fact 14032ef8276c013d therefore applies for every x_0 and B_0. It says exactly that G is C-infinity open and dense in I and supplies the smaller ball U and convex C-infinity-open neighborhood V with the stated exact equal-metric uniqueness modulo one ambient Euclidean rigid motion. In codimension zero, O is the whole immersion-jet bundle, so G=I.

For n=2 one has p=3, and the only integer N satisfying 2<=N<3 is N=2, already covered by the codimension-zero argument. Finally, every use of the rigidity theorem occurs after fixing one marked germ and shrinking to a function-space neighborhood. No step compares far-apart points of the quotient immersion space. Fact c017bc991d2305ed shows abstractly that everywhere local injectivity need not imply injectivity on any open dense subset, so the stronger global quotient conclusion does not follow.

## intuition
The two difficult positive-codimension mechanisms live on different normalized Monge open sets: one forces every bending into the same-span branch, and the other kills that branch modulo normal gauge. Saturating each set and intersecting them in raw jet space gives a genuinely coordinate-invariant ordinary open dense locus. The exact nonlinear conclusion is then a marked finite-jet topology consequence. Codimension zero is separate: the linearized equation is the ordinary Euclidean Killing equation, whose local affine solutions patch uniquely across a connected source.

===== END SELECTED_FACTS (the important results to PRESENT and PROVE, in full) =====


===== BEGIN PUBLISHED_CITATIONS (cite these for standard/published supporting results — exact key + what each establishes; add a \bibitem; do NOT re-prove them. Prove only the SELECTED_FACTS) =====
[BBG83] The Gauss equations and rigidity of isometric embeddings
    establishes: Main Theorem (i)–(ii), Theorem A, Corollary (3.13), and definition (3.24), pp. 804 and 835–842
[CS24] Effective generic freeness and applications to local cohomology (arXiv:2302.08196)
    establishes: Generic Freeness Lemma: for a Noetherian domain A, a finite-type A-algebra B, and a finite B-module M, some nonzero localization of M is free over the corresponding localization of A.
    establishes: Generic Freeness Lemma for finite modules over finite-type algebras over a Noetherian domain.
[DJ20] Infinitesimal variations of submanifolds (arXiv:1911.01863)
    establishes: equation (5), Proposition 2, equations (9)--(11), and Theorem 6
    establishes: Proposition 5: characterization of trivial infinitesimal bendings by associated pairs (u composed with h, -Du).
===== END PUBLISHED_CITATIONS (cite these for standard/published supporting results — exact key + what each establishes; add a \bibitem; do NOT re-prove them. Prove only the SELECTED_FACTS) =====

codex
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
%%%PROVENANCE%%%
{"thm:main":"f5ab815815ce43e8","thm:dj":"d6940fd332506373","prop:same-span":"6942df6e8d8f2afb","prop:triangular-gauss":"a2505ed5cacdc0a0","prop:hartogs":"b38b20088526020d","thm:uniform-detection":"46dafb510242359c","prop:normal-gauge":"325bc620f2ab7581","thm:transverse-history":"f3d3514fd8278b77","thm:weighted-symbol":"c5b0dc4890fa8b00","thm:same-span-elimination":"83262d07e4a149ea","thm:midpoint":"c0602d3f78380e28","prop:codim-zero":"a0cdbb36114c6988"}
tokens used
71,847


## RESULT
- status: ok
- returncode: 0

## TOOL DECISIONS
- headline: ['f5ab815815ce43e8']
- headline_source: arg
- swarm_stop: {'skipped': 'stop_workers=False'}
- leak_findings: []
- gaps: []
- provenance_path: /workspace/danus/runtime/projects/gromov_generic_local_rigidity/paper/.provenance.json

## RETURNED ENVELOPE

```json
{
  "tex_path": "/workspace/danus/runtime/projects/gromov_generic_local_rigidity/paper/main.tex",
  "status": "ok",
  "returncode": 0,
  "headline": [
    "f5ab815815ce43e8"
  ],
  "headline_source": "arg",
  "paper_id": null,
  "swarm_stop": {
    "skipped": "stop_workers=False"
  },
  "selected_facts": 19,
  "fact_id_warnings": [],
  "gaps": [],
  "leak_findings": [],
  "stderr_tail": "e, and they supply a smaller connected coordinate ball and a convex \\(C^\\infty\\)-open neighborhood. The midpoint polarization and Cayley transform of Theorem~\\ref{thm:midpoint} give exact equal-metric uniqueness modulo one constant Euclidean motion.\n\nWhen \\(n=2\\), the critical value is \\(p=3\\), so the only integer \\(N\\) with\n\\[\n2\\leq N<3\n\\]\nis \\(N=2\\), which is the codimension-zero case.\n\nEvery step fixes one marked point, shrinks to a source neighborhood, and works in a neighborhood of one immersion in function space. No step compares arbitrary distant points of the quotient immersion space. The local injectivity conclusion therefore does not imply the stronger global injectivity assertion on one open dense quotient subset.\n\\end{proof}\n\n\\begin{thebibliography}{99}\n\n\\bibitem[BBG83]{BBG83}\nE.~Berger, R.~Bryant, and P.~Griffiths,\n\\emph{The Gauss equations and rigidity of isometric embeddings},\nDuke Math. J. \\textbf{50} (1983), 803--892,\n\\href{https://doi.org/10.1215/S0012-7094-83-05039-1}{doi:10.1215/S0012-7094-83-05039-1}.\n\n\\bibitem[CS24]{CS24}\nY.~Cid-Ruiz and I.~Smirnov,\n\\emph{Effective generic freeness and applications to local cohomology},\narXiv:2302.08196, 2024.\n\n\\bibitem[DJ20]{DJ20}\nM.~Dajczer and M.~I. Jimenez,\n\\emph{Infinitesimal variations of submanifolds},\narXiv:1911.01863, 2020.\n\n\\bibitem[Gro85]{Gro85}\nM.~Gromov,\n\\emph{Isometric immersions of Riemannian manifolds},\n1985,\n\\url{https://www.numdam.org/article/AST_1985__S131__129_0.pdf}.\n\n\\end{thebibliography}\n\n\\end{document}\n%%%PROVENANCE%%%\n{\"thm:main\":\"f5ab815815ce43e8\",\"thm:dj\":\"d6940fd332506373\",\"prop:same-span\":\"6942df6e8d8f2afb\",\"prop:triangular-gauss\":\"a2505ed5cacdc0a0\",\"prop:hartogs\":\"b38b20088526020d\",\"thm:uniform-detection\":\"46dafb510242359c\",\"prop:normal-gauge\":\"325bc620f2ab7581\",\"thm:transverse-history\":\"f3d3514fd8278b77\",\"thm:weighted-symbol\":\"c5b0dc4890fa8b00\",\"thm:same-span-elimination\":\"83262d07e4a149ea\",\"thm:midpoint\":\"c0602d3f78380e28\",\"prop:codim-zero\":\"a0cdbb36114c6988\"}\ntokens used\n71,847\n",
  "provenance_path": "/workspace/danus/runtime/projects/gromov_generic_local_rigidity/paper/.provenance.json"
}
```
