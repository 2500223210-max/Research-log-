# Explicit scalar equations on real polynomials

Source is section 2, “The scalar equations on the graph” and the polynomial portion of “How many derivatives suffice”, in the 216-line manuscript at publication 98f2a08c, TeX blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Code base b52eb4c8, session integration branch lean-jet-algebra-20261201-1941-58c705c4. Final module source blob 645f03b60645b022349460a841a194d347940329.

## Paper correspondence

All results hold for every natural k, n=k+2, on the real polynomial ring in k+2 variables. No manifold, locality, metric, genericity, connectivity, topology or compactness assumptions enter the algebraic calculation. For the paper's application the graph target is N=n(n+1)/2−1. The diagonal pure second derivative equations and the mixed scalar relation are the inputs. Their equivalence to the ordinary derivative matching equations on a graph neighborhood is a separate geometric statement.

- The definition of operator sums ordered ordinary pairs with the diagonal erased and adds the two terms involving the distinguished variables. euler_euler_of_ne identifies every distinct-coordinate composition with a coordinate product times the actual formal mixed partial.
- coeff_operator computes the real coefficient at any squarefree exponent of any polynomial. operator_monomial specializes to the eigenvector calculation. weight_eq_zero_iff gives the three branches for A,B, with the ordinary degree the sum of ordinary exponents. A squarefree exponent with ordinary sum two selects two distinct ordinary variables. The branches describe exactly 1, xᵢ, B, Bxᵢ, A, Axᵢxⱼ (i<j), ABxᵢ. graphMode_zero separately specializes to k=0.
- pure_second_eq_zero_iff proves that all second formal derivatives in repeated coordinates vanish exactly on the polynomials with squarefree support. Its proof uses the coefficient at two shifts back and cancellation of two positive real factors.
- scalar_equations_iff combines these results into a single equivalence for arbitrary real polynomials. It characterizes the kernel by its allowed coefficients. The extension below translates this coefficient description into an explicitly generated subspace and gives its exact dimension.

## Compiler evidence

With Lean v4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842, lake env lean GenericRigidity/ScalarModel.lean exited 0 without diagnostics. lake build GenericRigidity.ScalarModel succeeded (2899 jobs). A fresh import and four print-axioms queries for operator_monomial, pure_second_eq_zero_iff, scalar_equations_iff and graphMode_zero returned exactly propext, Classical.choice and Quot.sound. These checks do not constitute independent statement review.

## Failed attempts and next bridge

Expanding the erase-sum identity before extracting common coefficients left an equality of unevaluated finite sums that ring normalization could not close. Factoring the coefficient and each common coordinate weight before expanding the erase sum fixed it. The polynomial result does not assume or prove that a smooth solution on a box equals a polynomial. To obtain the paper's finite jet claim, realize a D-jet at the all-ones point, prove polynomial uniqueness from derivatives through the degree bound for the second derivatives and the mixed scalar equation, and transfer the resulting kernel rank on the model to the general prolonged system. No claim about the full main theorem is made here.

## Declaration inventory

In GenericRigidity.ScalarModel the public abbreviations are Var, Poly, Exp. The public definitions are euler, operator, ordinaryDegree, Squarefree, Multiaffine, GraphMode, weight. The public theorems are euler_euler_of_ne, coeff_euler, coeff_operator, operator_monomial, weight_eq_zero_iff, operator_eq_zero_iff, graphMode_zero, pure_second_eq_zero_iff and scalar_equations_iff. The internal coefficient formula coeff_operator_raw applies to arbitrary exponents.

## Cross-check of dimension-threshold statement

The scalar-module worker separately read GenericRigidity/Jets/Dimension.lean and compared its two theorems with “A relation of least order.” Taking p=N+1, the left side of metric_dimension_gap_iff is exactly a<b with a=N binom(n+j+1,n), b=p binom(n+j,n). Its right side is exactly j+1>nN. The proof cancels the strictly positive binomial coefficient binom(n+j,n) and the positive factor j+1, so the equivalence even covers n=0 or N=0 as an arithmetic fact. metric_dimension_gap specializes to j=nN. The file does not identify the dimensions of the actual jet vector spaces, construct the metric jet map, or produce its relation. This is a statement-correspondence review by another worker of this session, not a separate external project verification.


## Explicit spanning family and dimension

The final extension defines Selection, GraphIndex, expOf, graphExponent and graphSpace. Selection k d is the type of d-element subsets of Fin k. The two sum types and the Boolean in GraphIndex enumerate the no-A, A-only and AB branches with exactly their allowed ordinary degrees. The resulting monomials have coefficient 1. graphExponent_modes proves the range is precisely the squarefree graph modes. graphExponent_injective proves distinct labels have distinct exponents, including when k=0 or 1. scalar_equations_iff_mem_graphSpace identifies the joint differential kernel with the submodule; graphSpace_eq_span gives the span of those indexed monomials. Reindexing mathlib’s monomial basis gives graphSpace_finrank, equal to binom(k,2)+3k+3, and graphSpace_finrank_eq_metric_count gives (k+2)(k+3)/2. This is exactly N+1 for n=k+2. The proof counts contributions of pairs as unordered two-element subsets. The dimension is that of the polynomial solution space on the model graph. Transfer to general jets and the finite-D model comparison both remain open.

The first version of this extension compiled in a scratch file. Under the real public module, the exposed graphExponent initially referred to a private expOf. Making expOf public fixed that genuine integration error. The final lake build GenericRigidity.ScalarModel completed successfully (3285 jobs), and fresh #print axioms queries for scalar_equations_iff_mem_graphSpace, graphSpace_eq_span and graphSpace_finrank_eq_metric_count each returned exactly propext, Classical.choice and Quot.sound. The previous 2899-job result above was the coefficient-kernel checkpoint before the extension.
