# PROBLEM.md

**Project:** `gromov_generic_local_rigidity`

## Fixed goal

Let (n\ge 2) and let (f:M^n\to\mathbb R^N) be a smooth immersion or
embedding.  Study Gromov's generic local-rigidity problem for isometric
embeddings, with the operator's stated benchmark that generic local rigidity
should hold when

\[
N<\frac{n(n+1)}2,
\]

and with the explicit research target of proving a theorem in a range as large
as

\[
N<\frac{n(n+1)}2-O(1).
\]

The latter means: seek an absolute constant \(C\), or the sharpest explicitly
controlled lower-order correction obtainable, such that generic local rigidity
holds for \(N\le n(n+1)/2-C\).  Thus the aim is to close the currently visible
linear-in-\(n\) gap to Gromov's critical dimension, not to cross the critical
dimension.  The project must not silently weaken this target
to infinitesimal rigidity, formal rigidity, a special symmetry class, or a
smaller dimension range.

## Definitions that must be settled before the main theorem

The literature uses several inequivalent notions.  The first phase must state
exactly which one is proved and how it compares with the others.

1. **Ambient dimension versus codimension.**  Here (N) provisionally denotes
   the ambient Euclidean dimension and (r=N-n) the codimension.  The cited
   Gromov threshold and the 1983 Duke paper must be checked in their original
   notation; any notation mismatch must be recorded explicitly.
2. **Exact local rigidity.**  For a point (p\in M), a parametrized germ
   (f:(U,p)\to\mathbb R^N) is exactly locally rigid if every sufficiently
   nearby smooth immersion (\tilde f:U\to\mathbb R^N) satisfying
   (\tilde f^*g_{\rm Euc}=f^*g_{\rm Euc}) is (A\circ f) for an ambient
   Euclidean rigid motion (A\), after shrinking (U) if needed.  A pathwise
   version requires the analogous statement for jointly smooth one-parameter
   families.  Possible quotienting by intrinsic local isometries of
   (f^*g_{\rm Euc}) must be made explicit rather than assumed.
3. **Infinitesimal rigidity.**  The kernel of the linearized metric map
   \[
   \mathcal L_f(V)_{ij}=\langle\partial_i f,\partial_jV\rangle+
   \langle\partial_j f,\partial_iV\rangle
   \]
   should consist only of restrictions of ambient Killing fields (and any
   explicitly quotiented intrinsic gauge).  This is weaker than exact local
   rigidity unless a nonlinear slice/constant-rank theorem is supplied.
4. **Genericity.**  Determine whether the relevant statement is Zariski-open
   in a finite jet of the second fundamental form, open dense, residual in the
   Whitney (C^k) or (C^\infty) topology, or generic among metrics rather than
   immersions.  No result may be called generic without fixing this topology
   and parameter space.

## Central literature datum

The first primary source to audit is:

E. Berger, R. Bryant, and P. Griffiths, *The Gauss Equations and Rigidity of Isometric Embeddings*,
**Duke Mathematical Journal** 50 (1983), 803--892.

The audit must extract its exact algebraic Gauss-equation theorem, dimension and
codimension hypotheses, genericity notion, regularity, and whether its rigidity
conclusion is algebraic, formal, infinitesimal, or exact local rigidity.

## Subproblems

### A. Precise conjecture and literature map

Recover the original Gromov formulation and the exact 1983 theorem.  Map later
progress using varied terminology: Gauss equations, rigidity of isometric
embeddings, exterior differential systems, prolongation, characteristic
variety, Spencer cohomology, infinitesimal bendings, and generic submanifolds.

### B. Pointwise Gauss-equation algebra

At a point, write the second fundamental form as

\[
h\in S^2T^*\otimes W,\qquad \dim T=n,\quad \dim W=r=N-n,
\]

and the Gauss map

\[
\gamma(h)_{ijkl}=\langle h_{ik},h_{jl}\rangle-
\langle h_{il},h_{jk}\rangle\in\mathcal R(T).
\]

Analyze the generic fiber and the stabilizer modulo (O(W)).  Determine the
largest (N) for which generic equality (\gamma(\tilde h)=\gamma(h)) forces
(\tilde h=Qh), possibly after including higher covariant derivatives.

### C. Differential Gauss--Codazzi--Ricci closure

Lift pointwise algebraic rigidity to a finite-jet statement for the full
Gauss--Codazzi--Ricci system.  Identify the first prolongation at which the
symbol becomes finite type, compute or bound the characteristic variety, and
show that generic jets have no non-Euclidean infinitesimal bending.

### D. Infinitesimal generic local rigidity

Prove, in an explicit dimension range, that the linearized isometric-embedding
system has only ambient Killing fields on a neighborhood of a generic point.
The target range should be pushed toward \(N<n(n+1)/2-O(1)\).

### E. Nonlinear exact local rigidity

Supply the missing functional-analytic or geometric bridge from infinitesimal
finite-type rigidity to exact local rigidity of smooth germs.  This must handle
parameter-flat branches and cannot rely only on a formal Taylor expansion.

### F. Sharpness and counterexamples

Test the proposed dimension range against free embeddings, Nash--Gromov
flexibility, associated families, products, ruled constructions, and algebraic
families of second fundamental forms.  Distinguish failure of the proof method
from failure of the rigidity statement.

## Boundaries

- All mathematical work is text-only.  No numerical search, symbolic algebra,
  SAT/SMT, proof assistant, or executable experiment may be used.
- The fact graph is the only source of established claims.  Literature and
  exploratory arguments remain leads until verifier-accepted.
- Do not conflate pointwise uniqueness of the second fundamental form,
  infinitesimal rigidity, formal rigidity, path rigidity, and full local
  uniqueness.
- Do not change the meaning of (N) or of genericity to improve a threshold;
  notation translations must be explicit.
