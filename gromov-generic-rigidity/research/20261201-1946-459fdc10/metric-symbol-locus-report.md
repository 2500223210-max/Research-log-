# Actual metric-symbol locus: checked scope

Source `Local/MetricSymbolLocus.lean`, Git blob `da875b4843b3752ef4d79780699c7a8b8548243d`, implements the seven public declarations in its interface. Its targeted pinned build passed 6273 jobs. The separate seven-name module-mode audit in `metric-symbol-locus-review.md` passed with only `propext`, `Classical.choice` and `Quot.sound`. The aggregate stage5 evidence is recorded separately once it actually completes.

The first two lemmas preserve both the actual Euclidean metric jet and the actual ordinary coordinate jet under equality of germs. The third uses a smooth cutoff representative on an open domain, so the global polynomial metric-family computation holds at each interior mark without any global smoothness hypothesis on the original formula. All orders are the original ordinary derivative orders, with metric order K requiring map order K+1.

The map-jet polynomial `metricSymbolCondition q P v` is the exact substitution of the formal partial of P. Its evaluation equals that same partial at the actual induced metric jet. The nonzero condition therefore supplies a nonzero homogeneous covector symbol at the very same mark. The final theorem fixes the positive least-order relation and its surviving top partial in maximal dimension N=n(n+1)/2−1 for every n≥2, and quantifies over every smooth open-domain map. Formal nonzero and nonzero at a particular jet remain distinct statements. No common witness with the graph model is assumed.

The final failed elaboration was an `aeval`/`eval` notation boundary after composing substitution homomorphisms; the residual goal was definitional equality and was closed by `rfl`. This repair changed no premise or conclusion. No placeholder or extra axiom occurs in the checked source.

Sections 1 and 3 of the fixed manuscript supply the mathematical scope. The root read the complete arguments and the fixed primary least-relation proof before use. A different collaborator reviewed this file and then the complete same-symbol-to-residual chain, including q=0, empty open domains, the positive maximal-target hypothesis, and the explicit continuous coordinate equivalences. The latter review is `common-symbol-chain-review.md`. No claim of independent external Danus admission is made.

The actual generic separating Hessian pencil and strong-topology avoidance are separate tasks. `FiniteJetLoci` already gives common-order lifting, product nonzero and actual Taylor realization when all finitely many nonzero factors are supplied; this file supplies the symbol factor only.
