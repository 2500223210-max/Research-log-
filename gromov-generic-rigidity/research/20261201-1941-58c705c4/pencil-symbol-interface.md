# Common symbol forces the actual determinant to vanish, v1

Owned file: Local/PencilSymbol.lean, root. Inputs: checked stage5 PencilPolynomial
e48560d60d0437f30a70d635e6dfdd8c5277672e, SymbolPolynomial
6b7b50b326b21002de45f36a603cafbef72f2185, NormalHessian
dd1789cce3d5a4e2a09d492639619603f4281097, and their fixed dependencies.

For any square real matrix, a nonzero linear functional annihilating every
column forces its determinant to vanish. Apply this at each covector to the
actual determinant pencil, after reindexing its rows by independent symmetric
entries. The actual metric symbol is the functional: it annihilates every
selected component residual, every twice-symmetric-product column, and the
comparison component residual. A surviving top coefficient makes this functional
nonzero on a dense polynomial nonvanishing locus, so the determinant polynomial
vanishes identically. This implication needs no independence assumption on the
first columns; independence is needed separately for the model kernel calculation.

Main intended endpoint: local smooth F,G on open U, fderiv F x injective, common
actual metric, universal metric relation P, nonzero ordinary-jet symbol coefficient,
arbitrary selected component list and a square pencil indexing equivalence imply
that scalarResidual F (G_a) x belongs to the actual pencil coefficient kernel.
With a separately proved equality of that kernel to componentHessianSpan F x,
deduce one vector matching the ordinary first and second derivatives. G has no
immersion, genericity or closeness assumption. The generic kernel equality and
full open-dense rigidity are not assumed proved by this module.
