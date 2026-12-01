# Scalar first/second coordinate defect

Jet source SHA256 faffe1ff6db347f049739425615693d26921fec415bb4673ba3182b930a802f0. Target lake build GenericRigidity.Jets.ScalarCriticalJet completed cleanly (3827 jobs). Audit.lean checked all 17 public declarations and verified codimension 5 for n=2 at both s=2 and s=3. This is the author's audit.

The matrix is literally J a j.val with one target index a and the bounded primary multiindices j of order one or two as rows. Its rank is less than one exactly on the kernel of coordinate restriction; equivalently the span of actual scalar row values is proper. Extending a table on the complementary slots by zero is an injective linear map into the primary jet, with range equal to that kernel. The complementary slots have order zero or at least three. The quotient is linearly equivalent to the real-valued tables on the selected slots.

When s≥2 those slots are equivalent to Fin n ⊕ Sym2 (Fin n). Each symmetric pair uses its actual multiplicity via Sym.equivNatSum, including exponent two on a repeated axis. The exact quotient finrank is n + (n+1).choose 2, strictly greater than n for n≥2. This independently useful scalar coordinate splitting does not require or replace the earlier RankJet selector or its Hausdorff estimate, or the RankFrameBridge chart theorem.
