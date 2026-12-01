# CriticalSymbol — compiled highest-coordinate bridge

Status: target build passed, aggregate public import and axiom audit pending stage4.

Source blob: 3e2c5cdd451a4d9a0015646b0b0b646abb609a15

Command actually executed with Lean4.36.0/mathlibfc4f59e577feb1a4956671bc04ac18aaaf8cd842:
`LEAN_NUM_THREADS=1 PATH=/workspace/scratch/671119e70aa9/lean-4.36.0-linux/bin:$PATH lake build GenericRigidity.Jets.CriticalSymbol`
Exit0: Built GenericRigidity.Jets.CriticalSymbol (16s); Build completed successfully (4671 jobs).

The module proves naturality of the ordinary total derivative under inclusion, the exact highest-order homogeneous coefficient polynomial, its nonzero-coefficient criterion, and surjectivity on symmetric coordinates of the next order. It then identifies the concrete coefficient pairing with the actual affine change of all total derivatives when only one target component's next-order coordinates vary. `exists_fresh_variation_totalDerivative` fixes all coordinates through s and allows arbitrary changes of the n total derivatives. This is the highest-coordinate rank step of Section4. It does not establish codimension of the closed exceptional set.

The original attempt to identify the imported Exceptional.symbolContraction failed because its body is not exposed and it has no public computation theorem. Interface v2 preserves that source and proves the concrete pairing API here by the same polynomial dual argument, with attribution. No equality to the opaque imported expression is assumed. Other failed elaborations: a dependent decidable-equality term after unfolding shiftJetVariable was resolved by an explicit clean `change`; beta reduction before rewriting the pairing formula was made explicit. These were elaborator failures, not admitted proofs.

Under severe shared-host resource contention, the direct elaboration ran slowly; the subsequent serialized pinned target build completed. The remaining exact-order versus ambient-order gap is addressed in a separate PolynomialTruncation module. Joint dR and d(DR) rank, semialgebraic closure dimension and generic avoidance remain separate obligations.
