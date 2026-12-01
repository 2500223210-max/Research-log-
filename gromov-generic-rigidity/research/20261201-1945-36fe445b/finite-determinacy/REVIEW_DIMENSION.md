# Independent in-session review of the graph dimension

Reviewer ordinary_jets, author scalar_kernel. Reviewed the entire source `lean/GenericRigidity/Algebra/ScalarDimension.lean` at SHA256 `aae91997b4d4ea0b2db7e7256fff4b80af85863326d161607a136390acde0888`, and its use of the previously reviewed `ScalarModel.lean` (SHA256 57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5). Manuscript publication 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, coordinates of the model graph and the first paragraph of “How many derivatives suffice”. Review concerns the global polynomial solution submodule in fixed coordinates over ℝ, for all natural k=n−2. It does not review a generic finite jet statement.

## Bijection and family counts

The actual seven tags map to distinct triples (exponent A, exponent B, number of active horizontal variables). Their fibers are the Finsets of horizontal indices of the prescribed size.

| tag | triple | monomial | fiber cardinality |
|---|---|---|---|
| 0 | (0,0,0) | 1 | 1 |
| 1 | (0,1,0) | B | 1 |
| 2 | (0,0,1) | xᵢ | k |
| 3 | (0,1,1) | Bxᵢ | k |
| 4 | (1,0,0) | A | 1 |
| 5 | (1,0,2) | Axᵢxⱼ, i<j | choose(k,2) |
| 6 | (1,1,1) | ABxᵢ | k |

The packing map uses the indicator of a finite set for xᵢ and the two specified exponents for A and B. Its construction proves squarefreeness and the disjunctive graphIndex predicate. To see injectivity, the code recovers the tag from (A,B,d), then sets agree because the horizontal indicators agree pointwise. For surjectivity it takes the set of indices carrying exponent 1; squarefreeness forces every other horizontal exponent to be zero. The set's cardinal is degreeX, graphIndex supplies the allowed alternatives, and squarefreeness supplies the two possibilities for exponent B in the a=0 case. This resolves all allowed and no extra profiles. Finsets enforce distinct unordered pairs and prevent double counting i,j and j,i.

The actual definition solutionSpace is the support-restricted real polynomial submodule and mem_solutionSpace, reviewed at its fixed input hash, identifies this with the full polynomial graph PDE. The dimension proof uses Mathlib's actual monomial basis `basisRestrictSupport`, so linear independence as well as spanning enters the count. `card_graphExponents` and `finrank_solutionSpace` give 3+3k+choose(k,2). For k=0 this gives 1,A,B, dimension 3. For k=1 it gives 1,A,B,x₀,Bx₀,ABx₀, dimension 6. No unordered horizontal pair is introduced in either case.

The identity in `finrank_solutionSpace_eq_target_succ` is (k+2)(k+3)/2, equal to p=n(n+1)/2. The paper uses N=p−1 for the model target, so p=N+1 (p≥3). This includes exactly one additional scalar constant beyond the N graph coordinate functions, not an extra ambient dimension or the unrestricted theorem's arbitrary q. No statement about the dimension of a generic PDE kernel follows by changing q in this formula.

No statement or proof discrepancy found within this scope. Connecting this number to an actual jet-linear submodule and transferring it by a prolonged-equation rank minor are separate obligations.

## Reviewer-run checks

Pinned `lake build GenericRigidity.Algebra.ScalarDimension` succeeded (3289 jobs). A separate reviewer-run `lake env lean --stdin` verified all three public theorem axiom sets contain only propext, Classical.choice and Quot.sound; independently checked real finrank = 3 and 6 for k=0 and 1; and proved for all k the explicit manuscript variant
```lean
Module.finrank ℝ (solutionSpace k) = ((k+2)*(k+3)/2 - 1) + 1
```
by applying the reviewed theorem, establishing 2≤(k+2)(k+3), and natural arithmetic. No source files were modified by this reviewer.
