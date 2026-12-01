# Pointwise row identification in primary coordinates

Fixed external inputs, independently fetched from the public session refs:

* 58c commit 833c2b9c16526a78200609a5dd4a2cb609429310, Local/JetElimination.lean SHA256 bb49effdad099fe70be77f2b876c4c1fa893c8679a5d08938de2edd6e8720793. Local.derivativeMatrix uses Fin n ⊕ Sym2 (Fin n), factorial-free ordinary jet entries rowIndex hs r, and Fin q columns. Local.eliminatedJet uses an embedding I : Fin q ↪ DerivativeRow n.
* 459 commit d0e87820c7107d3a74c3ec3a73ec9d4941524bf9. Local/RowElimination.lean 32e3d4ce96a34277b437f4a9fa8aa0c66a0c336e77f61966fda19b13840c5e68; Local/PolynomialProlongation.lean d3f1be53cd92cde30f3dc3c7e64967015f267c5d2f6d3a06f2297756d7ccd47c; Local/TruncatedRowEquivalence.lean d88ee49af72910f50dff1618f215d18d87ab3b2ac995c883be885dd5941bc60d. These use a separate row-ordering API and determinant-cleared polynomial prolongation. Local/ModelResidualTranslation.lean specializes nullity under polynomial graph tuple, row picks, and pivot assumptions. Its registered follow-up Local/ModelPivot constructs its own tuple/pivot. Primary Local/ProlongedElimination is a registered continuing module absent from the primary fixed tree. No claim to those modules.
* Own CanonicalModel 778ea268…, GraphGeometry 30182bc7…, ModelElimination c17b5892…. The unbundled coordinate expression used below is literally fun x a => CanonicalModel.canonicalGraph k x a. Work concerns actual pointwise primary rows.

Namespace GenericRigidity.Algebra.ModelSpecialization. The directly checkable first bridge has these signatures, implicit k and s:

    primaryRow : Var k ⊕ HessianRow k → GenericRigidity.Local.DerivativeRow (k+2)
    mapJet (s : ℕ) (x : GraphDomain k) : Jets.OrdinaryJet (k+2) (CanonicalModel.dimension k) s
    matrix_entry (hs : 2 ≤ s) (x : GraphDomain k) (r : Var k ⊕ HessianRow k) (a : Fin (CanonicalModel.dimension k)) :
      Local.derivativeMatrix hs (mapJet s x) (primaryRow r) a =
        (CanonicalModel.row x r) a

Next, index the pivot by the canonical target label followed by all horizontal and the ij, Bi, Ai rows; complement by the diagonals and AB. With the pivot determinant inferred from selected_injective on the torus, prove Local.rowResidual of the above derivativeMatrix on a packed scalar input, evaluated on each indexed complement row, equals ModelElimination.eliminated (x ∘ graphCoordinates k) on that data. No row-equality hypothesis is a permissible substitute. This identifies an actual pointwise operator. A prolonged identification needs a germwise calculation and alignment of the specific two external prolongation conventions.

The checked pointwise specialization uses the public generic rowResidual on the primary derivativeMatrix pulled back to packed row labels. Its full final signature is

    rowResidual_eq_eliminated (hs : 2 ≤ s) {x : GraphDomain k} (hx : x ∈ torus k)
      (t : Data k) (r : Rest k) :
      Local.rowResidual (orderedMatrix hs x) Function.Embedding.inl (packedInput t) (complementRow r)
        = ModelElimination.eliminated (x ∘ graphCoordinates k) t r

orderedMatrix is the literal primary matrix submatrix indexed by explicit orderedRow and the canonical target enumeration. The proof uses Local.selectedRows_fit after deriving invertibility of its actual minor. The source does not invoke 459's polynomial matrix.
