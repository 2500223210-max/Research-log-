module

public import GenericRigidity.Jets.Basic
public import GenericRigidity.Jets.Taylor
public import GenericRigidity.Jets.Metric
public import GenericRigidity.Jets.Dimension
public import GenericRigidity.Jets.PolynomialRelation
public import GenericRigidity.Jets.RelationDerivative
public import GenericRigidity.Jets.PolynomialDetermination
public import GenericRigidity.Jets.PolynomialDescent
public import GenericRigidity.Jets.TotalDerivative
public import GenericRigidity.Jets.SmoothMetric
public import GenericRigidity.Jets.PolynomialAvoidance
public import GenericRigidity.Jets.TopOrderRelation
public import GenericRigidity.ScalarModel
public import GenericRigidity.ScalarJet
public import GenericRigidity.GraphDerivatives
public import GenericRigidity.Jets.LocalSmoothJet
public import GenericRigidity.Jets.Prolongation
public import GenericRigidity.Jets.MetricZeroOrder
public import GenericRigidity.Jets.MetricVariation
public import GenericRigidity.Jets.MetricSymbol
public import GenericRigidity.Jets.CriticalSymbol
public import GenericRigidity.GraphConstraints
public import GenericRigidity.ScalarSmoothJet
public import GenericRigidity.GraphElimination
public import GenericRigidity.GraphPencil
public import GenericRigidity.Local.JetElimination
public import GenericRigidity.Local.KernelTransfer
public import GenericRigidity.Jets.PolynomialTruncation
public import GenericRigidity.Jets.CriticalTruncation
public import GenericRigidity.Jets.HessianSymbol
public import GenericRigidity.Jets.GramHessian
public import GenericRigidity.Jets.NormalHessian
public import GenericRigidity.Jets.SymbolPolynomial
public import GenericRigidity.Local.PencilPolynomial
public import GenericRigidity.Local.PencilSymbol
public import GenericRigidity.Local.ProlongedElimination
public import GenericRigidity.Local.EliminationKernel
public import GenericRigidity.GraphNormal
public import GenericRigidity.GraphMinorRows
public import GenericRigidity.GraphKernel

public import GenericRigidity.GraphDimensions
public import GenericRigidity.GraphNormalWeights
public import GenericRigidity.GraphPencilKernel
public import GenericRigidity.Jets.GramImmersion
public import GenericRigidity.Jets.JointPolynomial
public import GenericRigidity.Jets.NormalPolynomial
public import GenericRigidity.Local.CoordinateFrame
public import GenericRigidity.Local.FiniteJetConditions
public import GenericRigidity.Local.GenericElimination
public import GenericRigidity.Local.GenericPencil
public import GenericRigidity.Local.PencilClearing
public import GenericRigidity.Local.PolynomialMotion
public import GenericRigidity.Local.ResidualElimination
public import GenericRigidity.Local.ScalarJetRecovery
public import GenericRigidity.Local.MaximalBadFiber
public import GenericRigidity.Local.PolynomialAtlas

/-! Ordinary coordinate jets, Taylor realization, the metric polynomial map,
polynomial relations, actual smooth metric jets, the explicit scalar model,
graph derivative rank, the actual prolonged scalar matrix and its complete model
kernel, actual common-metric symbols and normal Hessians, finite determinant
coefficient matrices, and the critical-jet density implication.

The bundle includes an actual maximal-target local-motion polynomial, a closed
exceptional fiber adapter, and global motion under dense good-chart loci and
everywhere derivative rank. It does not assert strong Whitney open density or
the full generic rigidity theorem.
-/
