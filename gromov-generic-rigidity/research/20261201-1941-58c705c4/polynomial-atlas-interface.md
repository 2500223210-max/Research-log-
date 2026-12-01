# Fixed rigidity polynomial for atlas gluing

Own module Local/PolynomialAtlas.lean imports Local.PolynomialMotion and Gluing.FromOrdinaryJets. At fixed f4f8aeeda605291de79a59c6664b1d59e189883a neither the source path FromCombinedAvoidance nor a caller of exists_maximalTarget_localMotionPolynomial is present. An abstract chart avoidance gluer can require germs; the declaration below produces each germ by this group's constructed polynomial.

Exact public declaration exists_maximalTarget_atlasMotionPolynomial (n : ℕ) (hn : 2 ≤ n), with N=n*(n+1)/2−1, H=EuclideanSpace ℝ (Fin N), and t=PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin N => ℝ). Return ∃ (s : ℕ) (R : MvPolynomial (JetVariable n N s) ℝ) (hs : 2 ≤ s+1), 2+(n-2+2) ≤ s ∧ R ≠ 0 ∧ the following implication, universally quantified after R is chosen. For any real normed E, topological M charted over E, [IsManifold 𝓘(ℝ,E) ∞ M], [PreconnectedSpace M], arbitrary ι and compatible chart tests c : ι → Whitney.ChartTest E M with covering carriers, ambient coordinates A : E ≃L[ℝ] (Fin n → ℝ), and map f smooth to H, assume:

* for each carrier point x of c i, ¬rank(firstSecondSelector n hs rows of jetAt (s+1) of f in chart c i at x)<N;
* Dense (⋃ i, (c i).carrier ∩ {x | eval (Function.uncurry (jetAt s (fun y => t(f((c i).chart.symm(A.symm y)))) (A ((c i).chart x)))) R ≠ 0}).

Then ∀ smooth g into H, pullbackMetric g = pullbackMetric f → ∃ Q : H ≃ₗᵢ[ℝ] H, ∃ b : H, ∀ x, g x = Q(f x)+b. The carrier union may be denser than the union with interior carriers from chart avoidance; Dense.mono transports density directly. No chart finiteness assumption enters the gluing proof.
