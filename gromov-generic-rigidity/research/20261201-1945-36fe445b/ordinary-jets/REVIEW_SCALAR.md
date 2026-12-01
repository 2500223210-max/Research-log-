# Independent in-session review of the scalar polynomial model

Reviewer: ordinary_jets agent; author: scalar_kernel agent. Reviewed the entire file `lean/GenericRigidity/Algebra/ScalarModel.lean`, SHA256 `57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5`, against the paper at publication 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, paragraphs “The normal Hessians” through “How many derivatives suffice”. This is a statement and proof review of the polynomial model alone. It is not independent verification of the entire paper, a new Danus fact, or a review by another session.

## Operator and coefficient proof

The coordinate set Fin k ⊕ Bool has the k ordinary horizontal variables and two distinct extra coordinates A,B, so n=k+2. All polynomials are real. The term mixed(i,j,p) is the actual standard polynomial XᵢXⱼ ∂ᵢ∂ⱼp, and L sums distinct ordered horizontal pairs, subtracts the A,i terms, and adds the A,B term. The proof of L_eq_unordered uses pderiv_comm, commutativity of the X's, and a partition into the two strict orderings to recover exactly the factor 2 on i<j. There is no implied extension of the simplified weight formula to repeated exponents.

For distinct i,j, coeff_mixed obtains the product of exponents by two Euler identities. The proof of horizontal_sum uses squarefreeness exactly where replacing the sum of squares by d requires it. The identity on squarefree coefficients therefore has weight d(d−1)−ad+ab, with a,b the exponents at A,B. The support preservation proof separately treats unsupported exponents without a squarefree hypothesis. Thus L_monomial is an equality of polynomials even when tested at arbitrary exponents. The classification gives d=0 or 1 for a=0, d=0 or 2 for a=1,b=0, and d=1 for a=b=1. The active horizontal variables are distinct by squarefreeness. These give precisely 1,xᵢ,B,Bxᵢ; A,Axᵢxⱼ for i<j; ABxᵢ.

The unrestricted diagonal_iff is in characteristic zero. At exponent s, ∂ᵥ²p reads the unique coefficient at s+2eᵥ multiplied by two nonzero factors (sᵥ+1)(sᵥ+2). The proof covers each monomial of exponent at least two by subtracting 2eᵥ and excludes any such support in the converse. graph_system_iff combines this with the squarefree kernel statement in both directions. There is no hypothesis requiring input p to have squarefree support or the degree bound D.

## Span, finite dimension and small n

The definition solutionSpace is a support-restricted submodule. mem_solutionSpace independently identifies it with the actual two-equation system and avoids a circular declaration of the kernel. solutionSpace_eq_span is the standard restrictSupport basis result. Its spanning family is exactly the normalized monomials satisfying the classified exponent predicate. Finite-dimensionality follows by the injection from squarefree exponent vectors into finite subsets of the finite variable type. The file does not construct the number N or state finrank=N+1. Counting the above separate families by hand gives 3+3k+choose(k,2), which equals N+1 for N=(k+2)(k+3)/2−1. This arithmetic interpretation is part of this review, not a compiled dimension theorem in the reviewed file.

For k=0, L consists of AB∂A∂B alone, d=0, and allowed monomials are 1,A,B. For k=1 no horizontal pair exists, d≤1, and the list is 1,x₀,B,Bx₀,A,ABx₀. No term Axᵢxⱼ survives. These cardinalities are 3 and 6, respectively, as expected.

## Remaining finite-order and rank bridges

1. Relate coordinate polynomials and evaluated polynomial derivatives on Fin k ⊕ Bool to the existing Fin n ordinary jet coordinates. At the point of all ones an ordinary jet is a polynomial in displacement, whereas L uses unshifted coordinates. Substitution or a proved translation identity is required; merely reading the unshifted monomial coefficients as Taylor data at ones would be wrong.
2. Show that every polynomial of degree at most t with all derivatives through t zero at ones is zero. For a degree ≤D Taylor representative, prove ∂ᵥ² lowers the total degree by two (including the zero polynomial convention, D≥2), and that the available derivatives of the graph equations agree for representatives with the same D-jet. This uses the product rule for the actual variable coefficients of L.
3. Deduce multiaffinity from the diagonal identities, total degree ≤n for that support, and total degree ≤n for LU by support preservation. The finite data of orders ≤D−2=n then give LU=0 globally as a polynomial. This produces the graph model finite-jet kernel when transferred to the coordinate jet linear space. A cardinality/basis identification supplies the dimension N+1.
4. Prove the model first-and-second derivative matrix J_F has N independent rows near ones and identify its column-membership equations with this graph PDE. Construct E_f on a minor chart. Prove equality of the two prolonged kernels under the smooth invertible change of equation rows and its inverse, by a product-rule argument.
5. Prove rational dependence of the general prolonged finite linear map on jᴰf on the chosen chart; exhibit a nonzero rank minor at the model and preserve it on a polynomial nonvanishing set after clearing denominators. Show in all retained jets that 1 and the actual f-components give N+1 independent kernel vectors. Only then does rank comparison give the manuscript's generic kernel equality.

No mathematical discrepancy was found in the polynomial model scope. The formal finite-jet kernel and its transfer to generic maps are materially stronger statements and are not declared proved here.

## Reviewer-run checks

Pinned `lake build GenericRigidity.Algebra.ScalarModel` passed (3155 jobs). In a separate `lake env lean --stdin` invocation, the reviewer printed axioms for L_eq_unordered, L_monomial, graph_system_iff, solutionSpace_eq_span and finiteSolutionSpace. All five used only propext, Classical.choice and Quot.sound. The same invocation typechecked these additional specializations using `simp [L]`:
```lean
example (p : Poly 0) : L p = mixed A B p := by simp [L]
example (p : Poly 1) : L p = -(mixed A (x 0) p) + mixed A B p := by simp [L]
```
