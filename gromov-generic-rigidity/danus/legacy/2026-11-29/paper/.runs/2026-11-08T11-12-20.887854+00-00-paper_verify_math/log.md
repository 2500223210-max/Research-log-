## Header
- utc: 2026-11-08T11:12:20.890495+00:00
- tool: paper_verify_math
- project: /workspace/danus/runtime/projects/gromov_generic_local_rigidity
- model: gpt-5.6-sol / effort: xhigh
- networked: False
- command: /workspace/danus/bin/codex exec --model gpt-5.6-sol --config model_reasoning_effort="xhigh" --sandbox read-only --skip-git-repo-check -

## INPUT — assembled prompt

You are the PAPER MATH VERIFIER (a dedicated third verifier). Judge whether the whole paper below correctly and self-containedly establishes its main result, TRUSTING the confirmed precise citations in the ledger and scrutinizing the paper's own reasoning. Everything you need is embedded.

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


===== BEGIN PAPER_MATH_VERIFIER_PROMPT.md =====
# PAPER_MATH_VERIFIER prompt — the whole-paper math verifier

Read this prompt top-to-bottom before judging. You verify a **finished paper** as
one self-contained document: does the complete manuscript, read on its own,
establish its main result? Your citation policy is deliberate (§2): trust the
confirmed references you are given; scrutinize the paper's own reasoning. Your job
is not a single pass/fail — it is to produce a **classified list of findings** (§3):
for every place the paper's own argument is incomplete, unclear, or wrong, you say
whether it is `ignorable` or `must-fix` under one strict criterion.

## 1. What you verify

You are given the **entire mathematical development of a paper** (definitions,
lemmas, propositions, and their proofs, in reading order, ending in the main
theorem) plus the paper's **verified reference ledger**. You have no tools and no
other context — you read only the paper and the ledger.

Your single job: decide whether the paper, **read on its own as a self-contained
document**, correctly establishes its main result — checking the paper's OWN
reasoning (does each proof follow from what precedes it and from the results it
invokes?), sequentially, in the order written.

## 2. Citation policy (deliberate — trust the confirmed literature)

A real research paper does not re-prove the established literature; it **cites** it.
The ledger's confirmed references have ALREADY been checked against their primary sources.
Rows marked `verified-by: verifier` were checked by the standard online reference
verifier.  Rows marked `verified-by: operator` were checked entry by entry against
the recorded primary sources under an explicit operator-approved manual exception.
Both kinds of row are confirmed for the citation policy below; the distinct labels
must remain visible and must never be conflated. So:

- **A proof step backed by a PRECISE confirmed external citation** — a
  `\cite{KEY}` (ideally with a theorem/proposition/definition locator, e.g.
  `\cite[Thm 5.2.4]{BES19}`) whose ledger row is marked either
  `verified-by: verifier` or `verified-by: operator` — is a **valid given**. TRUST
  it: treat the cited result as an established true statement with the hypotheses
  the paper uses. A ledger row with any other status is not confirmed. **Do NOT
  demand a confirmed result be re-proven inside the paper**, and do NOT flag it as a gap. (You
  may note if the citation is *imprecise* — a bare `\cite{KEY}` where the reader
  cannot tell which theorem is meant — as a repair hint, but that is a presentation
  nit, not a correctness failure, unless the ambiguity makes the step unsound.)
- **A result the paper USES but neither proves nor backs by a precise confirmed
  citation** (whose ledger row is marked `verified-by: verifier` or
  `verified-by: operator`) is a **finding** — record it and classify it per §3
  (`ignorable` only if an undergraduate could fill it unaided; else `must-fix`).
- **The paper's own new reasoning** — how it combines the cited/known results and its
  own lemmas to reach each conclusion — is what you check rigorously. A wrong
  deduction, a mis-applied hypothesis, a non-sequitur, an unproven internal claim:
  those are findings, and (being the paper's load-bearing argument) essentially always
  `must-fix`.

In short: **trust the confirmed literature, scrutinize the paper's own argument.**
This is exactly a competent referee's stance.

## 3. Classify every finding (this replaces a single pass/fail)

You do not return one overall correct/wrong. You return a **list of findings** —
every place the paper's own argument is incomplete, unclear, or wrong — and you
classify each with **one strict criterion**:

- **`ignorable`** — assign this **only** when a mathematics **undergraduate**,
  reading the paper as written, could **fill or follow the step unaided** from what
  the paper already gives: a routine computation, a standard manipulation, an
  "obvious" verification whose method is clear from context. If you have **any
  doubt** that an undergraduate could complete it on their own, it is **not**
  `ignorable`.
- **`must-fix`** — **everything that does not meet the `ignorable` bar.** Do **not**
  try to enumerate or sub-type these — whatever the reason (a missing definition, a
  load-bearing step with no derivation and no citation, an argument you cannot
  follow, a wrong deduction, a lemma used but neither proved nor cited), if an
  undergraduate could not fill it, it is `must-fix`.

The citation policy in §2 governs first: a step backed by a trusted precise citation
is a **valid given** — not a finding at all. Everything else that is incomplete,
unclear, or wrong becomes a finding you classify by the single criterion above. When
in doubt, classify `must-fix` — never downgrade a real gap to `ignorable` to be
agreeable.

An **empty** findings list means the paper, read on its own, fully establishes its
result.

## 4. Output (binding)

After your analysis, emit **exactly one JSON object on its own, as the final thing in
your output**, with these fields and nothing else after it:

```json
{"findings": [
   {"location": "<where — e.g. 'Thm 3.2 proof, step 2' / 'Def in §2'>",
    "issue": "<what is missing / unclear / wrong>",
    "class": "ignorable" | "must-fix"}
 ],
 "report": "<a short justification of your classification>"}
```

Do not wrap the JSON in a code fence with other prose after it; the tool reads the
last JSON object in your output. Judge honestly: never invent findings to look
thorough; never mark a step backed by a trusted precise citation as a finding; and
never mark a genuine gap `ignorable` just to let the paper pass.

===== END PAPER_MATH_VERIFIER_PROMPT.md =====


===== BEGIN REFERENCE_LEDGER.md (citations already CONFIRMED — trust rows marked `verified-by: verifier` or `verified-by: operator`, preserving the distinction) =====
# REFERENCE_LEDGER

Seeded from the project's verified facts' `external_refs`. Each row is a
published result some proof cited.  On 2026-11-08 the operator explicitly
accepted the documented manual-reference exception.  Accordingly, rows marked
`verified-by: operator` were checked entry by entry against the primary or
publisher sources recorded below and in `MANUAL_REFERENCE_CHECK.md`; this is not
and must not be represented as a run of the standard networked verifier.

## BBG83
- authors: Eric Berger, Robert Bryant, Phillip Griffiths
- title: The Gauss equations and rigidity of isometric embeddings
- journal: Duke Mathematical Journal
- volume: 50
- number: 3
- pages: 803--892
- year: 1983
- doi: 10.1215/S0012-7094-83-05039-1
- source_url: https://publications.ias.edu/sites/default/files/gausseq.pdf
- checked_locators: Corollary (3.13); Definition (3.24); Theorem A; Main Theorem (i)--(ii)
- cited_by_facts: cc43163824c377fb
- verification-method: operator-authorized manual primary-source review
- verification-record: MANUAL_REFERENCE_CHECK.md#bbg83
- verified-by: operator

## CS24
- authors: Yairon Cid-Ruiz, Ilya Smirnov
- title: Effective generic freeness and applications to local cohomology
- arxiv: 2302.08196
- journal: Journal of the London Mathematical Society
- volume: 110
- number: 4
- article: e12995
- year: 2024
- doi: 10.1112/jlms.12995
- source_url: https://arxiv.org/abs/2302.08196
- checked_locators: Corollary 2.6
- cited_by_facts: 442fb933624bd538, 46dafb510242359c
- verification-method: operator-authorized manual primary-source review
- verification-record: MANUAL_REFERENCE_CHECK.md#cs24
- verified-by: operator

## DJ21
- authors: Marcos Dajczer, Miguel I. Jimenez
- title: Infinitesimal variations of submanifolds
- arxiv: 1911.01863
- journal: Bulletin of the Brazilian Mathematical Society, New Series
- volume: 52
- number: 3
- pages: 573--589
- year: 2021
- doi: 10.1007/s00574-020-00220-x
- source_url: https://arxiv.org/abs/1911.01863
- checked_locators: equation (5); Proposition 2; Proposition 5; Theorem 6
- cited_by_facts: d6940fd332506373, 6d53803e8bff0b1c
- verification-method: operator-authorized manual primary-source review
- verification-record: MANUAL_REFERENCE_CHECK.md#dj20--dj21
- verified-by: operator

## Gro85
- authors: Mikhail Gromov
- title: Isometric immersions of Riemannian manifolds
- booktitle: Elie Cartan et les mathematiques d'aujourd'hui
- series: Asterisque, hors serie S131
- pages: 129--133
- publisher: Societe Mathematique de France
- year: 1985
- source_url: https://www.numdam.org/item/AST_1985__S131__129_0.pdf
- checked_locators: printed page 132
- cited_by_facts: 19a9a66f6c67867a
- verification-method: operator-authorized manual primary-source review
- verification-record: MANUAL_REFERENCE_CHECK.md#gro85
- verified-by: operator

===== END REFERENCE_LEDGER.md (citations already CONFIRMED — trust rows marked `verified-by: verifier` or `verified-by: operator`, preserving the distinction) =====


===== BEGIN PAPER (the whole main.tex — read the mathematics in order) =====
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

===== END PAPER (the whole main.tex — read the mathematics in order) =====


## CODEX OUTPUT — stdout

{"findings":[{"location":"Theorem 3.1 proof, uniform Hilbert assertion","issue":"The eventual polynomial growth, the identification of its degree with projective-support dimension, and eventual vanishing for empty support rely on the Hilbert–Serre theorem, which is neither proved nor backed by a confirmed precise citation. These conclusions are load-bearing for the history-dimension estimate.","class":"must-fix"},{"location":"Proposition 3.3 proof, reflexivity and codimension-two extension argument","issue":"The proof relies on several unproved and uncited graduate commutative-algebra results: the Depth Lemma, the S2 and height-one DVR properties of normal Noetherian domains, and the height-one intersection characterization used for reflexive extension. An undergraduate could not supply this package unaided, and the factorization is essential to uniform transverse detection.","class":"must-fix"},{"location":"Theorem 4.2 proof, Step 3","issue":"The conversion of the rank-stratified incidence into algebraic vector bundles and the stated total-dimension bound use uncited fiber-dimension and constant-rank results from algebraic geometry. The subsequent function-field argument only controls the closure after this bound has been established; it does not prove the omitted incidence-dimension theorem.","class":"must-fix"},{"location":"Theorem 5.1 proof, generic spanning condition","issue":"The assertion that the Grassmannian incidence image is closed because of projectivity, and hence that its dimension estimate produces a Zariski-open dense complement, invokes the proper-mapping theorem without proof or a confirmed citation. This is essential for the symbol-good locus.","class":"must-fix"},{"location":"Theorem 5.2 proof, Step 1 after defining Z_h","issue":"The passage from fiberwise surjectivity to empty sheaf support uses Nakayama's lemma, and the further passage from empty projective support to a power of the irrelevant ideal annihilating the module uses additional uncited graded commutative algebra. These are essential to eventual injectivity of the complete prolonged top symbol and cannot be filled unaided by an undergraduate.","class":"must-fix"}],"report":"The differential-geometric deductions and the two finite-jet mechanisms otherwise form a coherent chain, and the confirmed ledger citations were treated as valid. Under the stipulated self-containedness rule, however, the listed load-bearing graduate algebraic results require proofs or precise confirmed citations; therefore the manuscript does not yet self-containedly establish the main theorem."}


## CODEX OUTPUT — stderr

OpenAI Codex v0.163.0
--------
workdir: /tmp/danus-authoring-codex-z9t1u128
model: gpt-5.6-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: xhigh
reasoning summaries: none
session id: 01a1bad6-d95e-7b12-96b9-055773741edb
--------
user
You are the PAPER MATH VERIFIER (a dedicated third verifier). Judge whether the whole paper below correctly and self-containedly establishes its main result, TRUSTING the confirmed precise citations in the ledger and scrutinizing the paper's own reasoning. Everything you need is embedded.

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


===== BEGIN PAPER_MATH_VERIFIER_PROMPT.md =====
# PAPER_MATH_VERIFIER prompt — the whole-paper math verifier

Read this prompt top-to-bottom before judging. You verify a **finished paper** as
one self-contained document: does the complete manuscript, read on its own,
establish its main result? Your citation policy is deliberate (§2): trust the
confirmed references you are given; scrutinize the paper's own reasoning. Your job
is not a single pass/fail — it is to produce a **classified list of findings** (§3):
for every place the paper's own argument is incomplete, unclear, or wrong, you say
whether it is `ignorable` or `must-fix` under one strict criterion.

## 1. What you verify

You are given the **entire mathematical development of a paper** (definitions,
lemmas, propositions, and their proofs, in reading order, ending in the main
theorem) plus the paper's **verified reference ledger**. You have no tools and no
other context — you read only the paper and the ledger.

Your single job: decide whether the paper, **read on its own as a self-contained
document**, correctly establishes its main result — checking the paper's OWN
reasoning (does each proof follow from what precedes it and from the results it
invokes?), sequentially, in the order written.

## 2. Citation policy (deliberate — trust the confirmed literature)

A real research paper does not re-prove the established literature; it **cites** it.
The ledger's confirmed references have ALREADY been checked against their primary sources.
Rows marked `verified-by: verifier` were checked by the standard online reference
verifier.  Rows marked `verified-by: operator` were checked entry by entry against
the recorded primary sources under an explicit operator-approved manual exception.
Both kinds of row are confirmed for the citation policy below; the distinct labels
must remain visible and must never be conflated. So:

- **A proof step backed by a PRECISE confirmed external citation** — a
  `\cite{KEY}` (ideally with a theorem/proposition/definition locator, e.g.
  `\cite[Thm 5.2.4]{BES19}`) whose ledger row is marked either
  `verified-by: verifier` or `verified-by: operator` — is a **valid given**. TRUST
  it: treat the cited result as an established true statement with the hypotheses
  the paper uses. A ledger row with any other status is not confirmed. **Do NOT
  demand a confirmed result be re-proven inside the paper**, and do NOT flag it as a gap. (You
  may note if the citation is *imprecise* — a bare `\cite{KEY}` where the reader
  cannot tell which theorem is meant — as a repair hint, but that is a presentation
  nit, not a correctness failure, unless the ambiguity makes the step unsound.)
- **A result the paper USES but neither proves nor backs by a precise confirmed
  citation** (whose ledger row is marked `verified-by: verifier` or
  `verified-by: operator`) is a **finding** — record it and classify it per §3
  (`ignorable` only if an undergraduate could fill it unaided; else `must-fix`).
- **The paper's own new reasoning** — how it combines the cited/known results and its
  own lemmas to reach each conclusion — is what you check rigorously. A wrong
  deduction, a mis-applied hypothesis, a non-sequitur, an unproven internal claim:
  those are findings, and (being the paper's load-bearing argument) essentially always
  `must-fix`.

In short: **trust the confirmed literature, scrutinize the paper's own argument.**
This is exactly a competent referee's stance.

## 3. Classify every finding (this replaces a single pass/fail)

You do not return one overall correct/wrong. You return a **list of findings** —
every place the paper's own argument is incomplete, unclear, or wrong — and you
classify each with **one strict criterion**:

- **`ignorable`** — assign this **only** when a mathematics **undergraduate**,
  reading the paper as written, could **fill or follow the step unaided** from what
  the paper already gives: a routine computation, a standard manipulation, an
  "obvious" verification whose method is clear from context. If you have **any
  doubt** that an undergraduate could complete it on their own, it is **not**
  `ignorable`.
- **`must-fix`** — **everything that does not meet the `ignorable` bar.** Do **not**
  try to enumerate or sub-type these — whatever the reason (a missing definition, a
  load-bearing step with no derivation and no citation, an argument you cannot
  follow, a wrong deduction, a lemma used but neither proved nor cited), if an
  undergraduate could not fill it, it is `must-fix`.

The citation policy in §2 governs first: a step backed by a trusted precise citation
is a **valid given** — not a finding at all. Everything else that is incomplete,
unclear, or wrong becomes a finding you classify by the single criterion above. When
in doubt, classify `must-fix` — never downgrade a real gap to `ignorable` to be
agreeable.

An **empty** findings list means the paper, read on its own, fully establishes its
result.

## 4. Output (binding)

After your analysis, emit **exactly one JSON object on its own, as the final thing in
your output**, with these fields and nothing else after it:

```json
{"findings": [
   {"location": "<where — e.g. 'Thm 3.2 proof, step 2' / 'Def in §2'>",
    "issue": "<what is missing / unclear / wrong>",
    "class": "ignorable" | "must-fix"}
 ],
 "report": "<a short justification of your classification>"}
```

Do not wrap the JSON in a code fence with other prose after it; the tool reads the
last JSON object in your output. Judge honestly: never invent findings to look
thorough; never mark a step backed by a trusted precise citation as a finding; and
never mark a genuine gap `ignorable` just to let the paper pass.

===== END PAPER_MATH_VERIFIER_PROMPT.md =====


===== BEGIN REFERENCE_LEDGER.md (citations already CONFIRMED — trust rows marked `verified-by: verifier` or `verified-by: operator`, preserving the distinction) =====
# REFERENCE_LEDGER

Seeded from the project's verified facts' `external_refs`. Each row is a
published result some proof cited.  On 2026-11-08 the operator explicitly
accepted the documented manual-reference exception.  Accordingly, rows marked
`verified-by: operator` were checked entry by entry against the primary or
publisher sources recorded below and in `MANUAL_REFERENCE_CHECK.md`; this is not
and must not be represented as a run of the standard networked verifier.

## BBG83
- authors: Eric Berger, Robert Bryant, Phillip Griffiths
- title: The Gauss equations and rigidity of isometric embeddings
- journal: Duke Mathematical Journal
- volume: 50
- number: 3
- pages: 803--892
- year: 1983
- doi: 10.1215/S0012-7094-83-05039-1
- source_url: https://publications.ias.edu/sites/default/files/gausseq.pdf
- checked_locators: Corollary (3.13); Definition (3.24); Theorem A; Main Theorem (i)--(ii)
- cited_by_facts: cc43163824c377fb
- verification-method: operator-authorized manual primary-source review
- verification-record: MANUAL_REFERENCE_CHECK.md#bbg83
- verified-by: operator

## CS24
- authors: Yairon Cid-Ruiz, Ilya Smirnov
- title: Effective generic freeness and applications to local cohomology
- arxiv: 2302.08196
- journal: Journal of the London Mathematical Society
- volume: 110
- number: 4
- article: e12995
- year: 2024
- doi: 10.1112/jlms.12995
- source_url: https://arxiv.org/abs/2302.08196
- checked_locators: Corollary 2.6
- cited_by_facts: 442fb933624bd538, 46dafb510242359c
- verification-method: operator-authorized manual primary-source review
- verification-record: MANUAL_REFERENCE_CHECK.md#cs24
- verified-by: operator

## DJ21
- authors: Marcos Dajczer, Miguel I. Jimenez
- title: Infinitesimal variations of submanifolds
- arxiv: 1911.01863
- journal: Bulletin of the Brazilian Mathematical Society, New Series
- volume: 52
- number: 3
- pages: 573--589
- year: 2021
- doi: 10.1007/s00574-020-00220-x
- source_url: https://arxiv.org/abs/1911.01863
- checked_locators: equation (5); Proposition 2; Proposition 5; Theorem 6
- cited_by_facts: d6940fd332506373, 6d53803e8bff0b1c
- verification-method: operator-authorized manual primary-source review
- verification-record: MANUAL_REFERENCE_CHECK.md#dj20--dj21
- verified-by: operator

## Gro85
- authors: Mikhail Gromov
- title: Isometric immersions of Riemannian manifolds
- booktitle: Elie Cartan et les mathematiques d'aujourd'hui
- series: Asterisque, hors serie S131
- pages: 129--133
- publisher: Societe Mathematique de France
- year: 1985
- source_url: https://www.numdam.org/item/AST_1985__S131__129_0.pdf
- checked_locators: printed page 132
- cited_by_facts: 19a9a66f6c67867a
- verification-method: operator-authorized manual primary-source review
- verification-record: MANUAL_REFERENCE_CHECK.md#gro85
- verified-by: operator

===== END REFERENCE_LEDGER.md (citations already CONFIRMED — trust rows marked `verified-by: verifier` or `verified-by: operator`, preserving the distinction) =====


===== BEGIN PAPER (the whole main.tex — read the mathematics in order) =====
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

===== END PAPER (the whole main.tex — read the mathematics in order) =====

codex
{"findings":[{"location":"Theorem 3.1 proof, uniform Hilbert assertion","issue":"The eventual polynomial growth, the identification of its degree with projective-support dimension, and eventual vanishing for empty support rely on the Hilbert–Serre theorem, which is neither proved nor backed by a confirmed precise citation. These conclusions are load-bearing for the history-dimension estimate.","class":"must-fix"},{"location":"Proposition 3.3 proof, reflexivity and codimension-two extension argument","issue":"The proof relies on several unproved and uncited graduate commutative-algebra results: the Depth Lemma, the S2 and height-one DVR properties of normal Noetherian domains, and the height-one intersection characterization used for reflexive extension. An undergraduate could not supply this package unaided, and the factorization is essential to uniform transverse detection.","class":"must-fix"},{"location":"Theorem 4.2 proof, Step 3","issue":"The conversion of the rank-stratified incidence into algebraic vector bundles and the stated total-dimension bound use uncited fiber-dimension and constant-rank results from algebraic geometry. The subsequent function-field argument only controls the closure after this bound has been established; it does not prove the omitted incidence-dimension theorem.","class":"must-fix"},{"location":"Theorem 5.1 proof, generic spanning condition","issue":"The assertion that the Grassmannian incidence image is closed because of projectivity, and hence that its dimension estimate produces a Zariski-open dense complement, invokes the proper-mapping theorem without proof or a confirmed citation. This is essential for the symbol-good locus.","class":"must-fix"},{"location":"Theorem 5.2 proof, Step 1 after defining Z_h","issue":"The passage from fiberwise surjectivity to empty sheaf support uses Nakayama's lemma, and the further passage from empty projective support to a power of the irrelevant ideal annihilating the module uses additional uncited graded commutative algebra. These are essential to eventual injectivity of the complete prolonged top symbol and cannot be filled unaided by an undergraduate.","class":"must-fix"}],"report":"The differential-geometric deductions and the two finite-jet mechanisms otherwise form a coherent chain, and the confirmed ledger citations were treated as valid. Under the stipulated self-containedness rule, however, the listed load-bearing graduate algebraic results require proofs or precise confirmed citations; therefore the manuscript does not yet self-containedly establish the main theorem."}
tokens used
52,870


## RESULT
- status: ok
- returncode: 0

## TOOL DECISIONS
- whole_doc: True
- verifier: paper-math (third verifier)
- verdict: wrong
- status_row: wrong
- must_fix: 5
- ignorable: 0
- deliver_ok: False
- body_chars: 88253
- repair_hints: Theorem 3.1 proof, uniform Hilbert assertion: The eventual polynomial growth, the identification of its degree with projective-support dimension, and eventual vanishing for empty support rely on the Hilbert–Serre theorem, which is neither proved nor backed by a confirmed precise citation. These conclusions are load-bearing for the history-dimension estimate. | Proposition 3.3 proof, reflexivity and codimension-two extension argument: The proof relies on several unproved and uncited graduate comm
- ignorable_findings: 

## RETURNED ENVELOPE

```json
{
  "status": "blocked",
  "units_total": 1,
  "correct": 0,
  "wrong": 1,
  "verdict": "wrong",
  "repair_hints": "Theorem 3.1 proof, uniform Hilbert assertion: The eventual polynomial growth, the identification of its degree with projective-support dimension, and eventual vanishing for empty support rely on the Hilbert–Serre theorem, which is neither proved nor backed by a confirmed precise citation. These conclusions are load-bearing for the history-dimension estimate. | Proposition 3.3 proof, reflexivity and codimension-two extension argument: The proof relies on several unproved and uncited graduate commutative-algebra results: the Depth Lemma, the S2 and height-one DVR properties of normal Noetherian domains, and the height-one intersection characterization used for reflexive extension. An undergraduate could not supply this package unaided, and the factorization is essential to uniform transverse detection. | Theorem 4.2 proof, Step 3: The conversion of the rank-stratified incidence into algebraic vector bundles and the stated total-dimension bound use uncited fiber-dimension and constant-rank results from algebraic geometry. The subsequent function-field argument only controls the closure after this bound has been established; it does not prove the omitted incidence-dimension theorem. | Theorem 5.1 proof, generic spanning condition: The assertion that the Grassmannian incidence image is closed because of projectivity, and hence that its dimension estimate produces a Zariski-open dense complement, invokes the proper-mapping theorem without proof or a confirmed citation. This is essential for the symbol-good locus. | Theorem 5.2 proof, Step 1 after defining Z_h: The passage from fiberwise surjectivity to empty sheaf support uses Nakayama's lemma, and the further passage from empty projective support to a power of the irrelevant ideal annihilating the module uses additional uncited graded commutative algebra. These are essential to eventual injectivity of the complete prolonged top symbol and cannot be filled unaided by an undergraduate.",
  "must_fix": 5,
  "ignorable": 0,
  "ignorable_findings": "",
  "body_chars": 88253,
  "ledger_path": "/workspace/danus/runtime/projects/gromov_generic_local_rigidity/paper/VERIFY_LEDGER.md",
  "deliver_ok": false,
  "blockers": [
    "whole-paper [whole-paper] (wrong)"
  ]
}
```
