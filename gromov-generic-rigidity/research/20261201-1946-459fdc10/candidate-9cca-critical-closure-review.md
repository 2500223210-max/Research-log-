# Critical closure elaboration in candidate 9cca913

Fixed input `9cca913d9dd1c596c95d94d8c0974304c0f55bcf`, CI run `46663908442`, job `142700524660`. The previous failing proof of the highest homogeneous block now compiled. The remaining first closure-module failure occurs in the application of `exists_countable_cover_criticalBadFiber_of_localized_prime_bounds`. Its hypothesis starts with two local definitions followed by a prime ideal binder and its primality hypothesis. `intro P hP` at line 75 names the two local definitions. The diagnostics at lines 82–83 show exactly their declared types, a polynomial and a type, as the objects supplied where the proof wanted an ideal and a primality proof.

A source-level patch for that portion follows. The `change` explicitly computes the two definitional lets in the helper hypothesis and preserves its prime quantifier and original right side.

```diff
   apply exists_countable_cover_criticalBadFiber_of_localized_prime_bounds
-  intro P hP
   classical
   let V := Fin q × JetIndex n (s + 1)
   let M : MvPolynomial V ℝ := rename liftJetVariable (pderiv z₀ R)
   let L := Localization.Away M
   let I : Ideal L := (criticalJetIdeal R).map (algebraMap (MvPolynomial V ℝ) L)
   let A := L ⧸ I
-  let P' : Ideal A := P
+  change ∀ P' : Ideal A, P'.IsPrime → Algebra.trdeg ℝ (A ⧸ P') ≤
+    ((Fintype.card V - (n + 1) : ℕ) : Cardinal)
+  intro P' hP
   letI : P'.IsPrime := hP
   let ψ : L →ₐ[ℝ] (A ⧸ P') := (Ideal.Quotient.mkₐ ℝ P').comp (Ideal.Quotient.mkₐ ℝ I)
-  let u := localizedCoordinates M ψ
+  let u : V → (A ⧸ P') := localizedCoordinates (A := A ⧸ P') M ψ
```

The first two diagnostics establish the binder error independently of the third. The third diagnostic reports target ring and algebra instance metavariables in `localizedCoordinates M ψ`, alongside the actual double quotient of ψ. Specifying the double quotient supplies the expected type to typeclass search before unifying the structured algebra homomorphism. If the later applications still need help, give the same named codomain to `adjoin_localizedCoordinates_eq_top` and `localizedCoordinates_mul_invSelf`. The local coordinate semantics and the established trdeg argument remain the ones reviewed at 71d3ad5. This proposal was checked against the source and full captured diagnostic, without compiling or modifying any foreign source. The complete 9cca run still failed, including `PolynomialJetGenericity` outside this specific patch.

`candidate-9cca-critical-closure.patch` is the standalone unified diff, Git blob `bfd7ccd475b949ebf0a79f1f0dea48178ff3770d`. `git apply --check` exited zero against the isolated copy of `CriticalJetClosure.lean` taken directly from 9cca913, blob `63b11ef45cbb83ed31d1a88d8b515368d4792901`. The isolated source still matched its original blob after checking. This verifies that the patch applies to the intended text. Lean elaboration of the patch has not been tested here.
