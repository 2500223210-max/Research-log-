# Complete finite metric adapter

Source `lean/GenericRigidity/Jets/MetricCompatibility.lean` SHA256 `a43bbe7b1b777abe9ab161fd9c0033afa5c09dadb91ca1dfec1c6d1f711535c4`. The frozen interface lists both public declaration types. The primary metric source is blob `1791c2a56c410770b4356f6760c0483c4acd5dc3` from commit `87df046f42e62460684752d3eba177b4ca66ab14`.

The primary Taylor realization has exactly the given jet at zero. Its ordinary coordinate derivatives evaluate the indicated differentiated polynomials. Summing products identifies both metric coefficients as functions, and evaluation of the derivative word at zero recovers the primary factorial-scaled coefficient. This proves equality of the metric maps on all finite jets. Real polynomial function extensionality upgrades this identity to equality after renaming the input variables. This identifies the polynomial map used in the local ordinary-jet argument across the two APIs. Symbol nonvanishing, genericity and the rank-transfer arguments are separate steps.

With pinned Lean 4.36.0 on PATH, run from `lean/`:

    lake build GenericRigidity.Jets.MetricCompatibility
    lake env lean -j1 ../research/20261201-1945-36fe445b/metric-compatibility/Audit.lean

The first target build passed (4689 jobs); both audited declarations use only propext, Classical.choice, Quot.sound. No source proof failures and no placeholders. build.log and Audit.txt record the results.
