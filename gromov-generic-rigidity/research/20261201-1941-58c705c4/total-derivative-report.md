# Actual total derivative of finite jet polynomials

The root-owned Truncation and TotalDerivative modules implement the exact interface. Inclusion preserves ordinary derivative coordinates; differentiating a coordinate raises its multi-index by one. The formal total derivative is the finite sum of each polynomial partial derivative, lifted to the next jet order, multiplied by the corresponding raised coordinate.

The constant, coordinate, sum, and product laws are proved. The finite multivariate polynomial chain rule uses the actual Fréchet derivative, with only differentiability of the input scalar family at the point. Its smooth counterpart proves that polynomial functions of a smooth map's jet are smooth. Combining that chain rule with SmoothJet.jetAt_coordinate_shift proves totalDerivative_eq_fderiv_jetAt for arbitrary globally smooth Euclidean maps, with no immersion condition. Nonvanishing is consequently an open condition on the source.

Pinned builds passed: Truncation, 4557 jobs; TotalDerivative compiled successfully as a dependency of the successful PolynomialAvoidance build, 5357 jobs. The subsequent full project plus JetAlgebra and GlobalGluing build passed, 6140 jobs. The stage manifest gives the final source blobs and full combined build evidence. Pins remain Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

Actual failed elaborations: shiftJetVariable uses noncomputable Finsupp addition and therefore needed a noncomputable definition; differentiability closure required the lambda-form fun_add/fun_mul API to avoid incompatible elaboration of pointwise expressions; Function.uncurry_def, rather than unfolding the imported definition, gives a stable function equality under fderiv; the ContDiff scope and the position of an omit modifier needed correction. None changed the mathematical statement. Splitting Truncation from TotalDerivative lets the polynomial-relation work depend only on the algebraic coordinate inclusion.

Local chart-domain versions are the next separate bridge. No coordinate-invariant jet bundle or global genericity theorem is claimed here.
