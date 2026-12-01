# Actual symbol as a nonzero covector polynomial

Fixed source blob6b7b50b326b21002de45f36a603cafbef72f2185. All13 exports passed the root49-name standard axiom/signature audit; the pinned target build passed6239 jobs. Sources and logs are recorded in checks5/root-validation.json.

For each independent symmetric-entry coordinate, the homogeneous polynomial has exactly the order-K partial derivatives of the relation as its coefficients. Their linear combination in a test form evaluates to the previously proved actual metricPrincipalSymbol. The coefficient polynomial on ordinary map jets is the actual pullback under metricJetFamily, and evaluation of the substitution is proved.

A surviving top coefficient makes the covector polynomial nonzero and its nonvanishing locus dense. The positive least-order relation theorem supplies a genuinely nonzero ordinary-jet coefficient polynomial in the maximal target dimension. No assertion is made that its witness is the explicit model jet. Later polynomial products combine independent witnesses.

First compilation used a nonexistent eval_smul lemma. Rewriting scalar multiplication as C a multiplication supplied the exact existing ring-hom proof. No mathematical hypothesis or conclusion changed. This bridges the actual symbol to algebraic nonvanishing, but does not itself supply the determinant kernel, bad-set dimension or generic rigidity.
