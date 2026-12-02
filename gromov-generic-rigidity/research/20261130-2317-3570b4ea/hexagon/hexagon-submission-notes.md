# Hexagon submission draft

## Metadata

- **Title**: Smooth Maps into Euclidean Space Are Generically Determined by Their Pullback Metrics up to Rigid Motion
- **Primary subject**: math.DG (Differential Geometry)
- **Title, abstract and keywords**: If the form asks for keywords, use generic rigidity, pullback metric, Whitney topology, Euclidean motions.
- **Contributors**: Enter the actual human contributors and their ORCID identities. The manuscript has an empty author field for now. If the form requires names in the TeX, fill the author field with the agreed names and regenerate the preview.
- **License**: Select the terms you are authorized to grant. No publication or code license has been selected in this package.
- **Text provenance**: “Primarily AI-generated text” is the proposed selection if it accurately describes the final manuscript. Select the human-understanding level based on what the named contributors actually checked and understood. Kernel verification does not establish the level of human understanding.

## Abstract for the form

We prove that for $n\ge 2$ and $1\le q<n(n+1)/2$, a generic smooth map $M^n\to\mathbb R^q$ is rigid in the following sense. Given a connected, second-countable smooth manifold $M^n$ without boundary, there is an open dense subset $\mathcal O$ of the mapping space $C_s^\infty(M,\mathbb R^q)$ with the strong Whitney topology. For $f\in\mathcal O$ and $g\in C^\infty(M,\mathbb R^q)$, if $f^*\delta=g^*\delta$, where $\delta$ is the standard Euclidean metric, then $f$ and $g$ differ by a rigid-body motion. This proves a conjecture of Gromov [1, p. 132].

## AI-use statement for the form

LLMs were used to develop and revise the proof, draft and edit the manuscript, and implement the Lean formalization. The mathematical statement was formalized in Lean 4.36.0. GitHub Actions built the project and checked all 2,461 imported project declarations for axiom dependencies. The main theorem is `GenericRigidity.genericMetricRigidity`.

## Files

- `hexagon-generic-metric-rigidity.tex` is the self-contained manuscript source. Upload it in the TeX source field. The PDF is a local preview.
- `generic-metric-rigidity-lean.zip` is the independent reproducibility package. Hexagon excludes Lean files from submission attachments. The manuscript cites the pinned GitHub project as a source reference. Leave the optional Formalization field blank for the current package. Hexagon lists mathlib, Palomar, prove2.me and TauCeti. A direct GitHub repository link is not on that public list.
- To fill Formalization through Palomar, obtain a public registry entry first. Palomar asks for a public pinned commit with `Challenge.lean`, `Solution.lean`, Comparator configuration, `formalization.yaml` and a license. The current ZIP reproduces the proof and is not a Palomar registration package.

[Pinned Lean project](https://github.com/2500223210-max/Research-log-/tree/688c607205cb14fa7ff9a5d40628c037b8e13c44/gromov-generic-rigidity/lean) · [Theorem](https://github.com/2500223210-max/Research-log-/blob/688c607205cb14fa7ff9a5d40628c037b8e13c44/gromov-generic-rigidity/lean/GenericRigidity/GenericMetricRigidity.lean) · [GitHub Actions evidence](https://github.com/2500223210-max/Research-log-/actions/runs/46704770493) · [Hexagon’s deposit instructions](https://hexagonmath.org/about)
