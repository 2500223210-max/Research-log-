# Different-author review of the model prolongation comparison

Reviewed PrimaryModelComparison SHA256 7c814030dcd62fa399b1e40efebbcbf10aaecba238d1d1aefc7ff1477ea7cf0e, PrimaryEliminatedKernel e22e0c62d507af66ab88a57bfbe8aaaa75749dbbfd30a924277a5af53d728416, PrimaryScalarGerm a6269cd078d81685f09e071836436b6dd140defe8be025a60723f0db1ace8816. Local/ProlongedElimination has Git blob 35aab22e7f8dfb1f899488cf48d1669abf39cbd3, identical to primary revision 37fbd3ce7daf313caaaa9b0e2ea2764056ac598a. I inspected the declarations and proofs themselves and read the existing isolated build/axiom report. This review did not rerun the isolated build. PrimaryModelComparison was written by another author. I authored lower-level primary model kernel and span modules used by its dependencies.

| Export | What its proof establishes |
| --- | --- |
| packScalar | Reindexes any numerical scalar table b on exponents of order ≤2+(k+2) into the unique Fin 1 target component at order k+4. The exponent itself is identical. No realization, equation or consistency premise on b. |
| selectedDet_ne_zero | Throughout the coordinate torus, the actual selected submatrix of the second jet of canonicalGraph has nonzero determinant. Its numerical matrix acts on the same components as ModelElimination.selected, via the actual component equivalence. Injectivity gives a unit square matrix and a nonzero determinant. |
| matrix_kernel_iff | At the model center of ones, the evaluated polynomial prolongation kills an arbitrary b exactly when packScalar b is in the primary finite residual kernel. The selector is the fixed canonical enumeration of the graph's selected rows, with its complement identified by restEquiv; no pivot chosen separately for b. |
| matrix_kernel_iff_unique | The same matrix test is equivalent to unique coefficients for the scalar jet as the constant and actual graph-component jet combination, by the independently established range and injectivity of synthesis. |

The map jet is defined by jetAt of the actual components of canonicalGraph. For an arbitrary numerical b, Graph.scalarJet_at_center translates its degree-D Taylor polynomial to the center; its extraction equality covers every entry, including order zero and the diagonal/mixed directions. It constructs the representative used by matrix_kernel_iff. For n=k+2 the input is D=2+n=k+4 and the residual is prolonged through D−2=k+2. Each base determinant-cleared equation has jet order 2. The inductive derivative form has both product-rule terms and raises order once per direction. includeForm embeds lower rows in the common order, and evaluation is linear in the scalar input.

PrimaryScalarGerm.originalResidual_eqOn proves equality on the whole open intersection U ∩ torus. It identifies true derivatives of u with the original primary row entries; mixed directions use the word [j,i] and multiplicities match the symmetric row exponent. The result therefore yields germ equality at ones, sufficient to differentiate through arbitrary finite order. Independently, the determinant is nonzero on the full open torus around ones, so Local.evaluatedProlongation_kernel_iff_on may divide the cleared remainder by det on that neighborhood and cancel multiplication in the vanishing test. Equality of only the center values would not suffice for these steps. The proof constructs smoothness of the relabeled residual on the torus from undoWeight and the actual raw residual. restEquiv reindexes all complementary output components, and primaryIndexEquiv converts exactly the ordinary, unnormalized derivative coordinates.

At k=0, n=2, D=4 and residual order 2. The actual graph has horizontal components A and B and no vertical coordinates, giving 1,A,B as the three generators. No hypothesis requires k>0; the existing compiled isolated audit prints the k=0 specialization. I found no mismatch in the four public declarations. This result computes the exact kernel at the single model jet; the determinant alone is nonzero throughout the stated torus. A generic jet conclusion requires the additional rank-minor argument.

# Candidate chart-to-global source review

Inspected Git objects at 71d3ad5aa1f0e0d1bdb33f4e1895bdd11e53a7d0 only. This is an unbuilt-by-me source review of a candidate whose CI was reported failed. No candidate declaration is certified by this review.

* Global/LocalMotionFields uses ordinary real coordinate tuples for coordinate differentiation. The source and target of the statement are EuclideanSpace ℝ (Fin n/q) (PiLp 2). It converts the ordinary target value back via WithLp.toLp 2; the local linear map preserves the Euclidean inner product for all u,v. Finite-dimensional injectivity gives surjectivity and hence an actual orthogonal automorphism. The eventual equality is pulled through the same chart applied to the same source point y. No source reparametrization enters the final motion.
* GenericRigidityAssembly selects the open dense intersection before the comparison map. At line 59 it takes f in that intersection and then arbitrary smooth g subject only to pullback equality. The rank part supplies actual first/second coordinate span in some compatible chart through each point; the polynomial part supplies local motions at dense good points. The gluing signature assumes PreconnectedSpace M with no Nonempty requirement. No CompactSpace assumption is added. The terminal source proposes reduction from the maximal target to each permitted q.
* Concrete fixed-source defect: GenericRigidityAssembly.lean lines 34–35 open the hcover binder but omit its closing parenthesis before the next binder hlocal. Those two physical lines have nine opening and eight closing parentheses; the surplus belongs to the outer binder. Reproduce by reading those lines with git show. This source-level defect alone prevents accepting that declaration as printed. No claim here about the first CI failure or a subsequent revision. The individual interfaces' intended quantifiers and geometric conversions do not establish the candidate's final theorem.

Root's q=1 standard-entry assembly is a separate tracked development. Its actual final fixed code and targeted build/audit must be checked separately.

## Subsequent fixed-ref check

Revision 4b2e22a52b59afe77c7981680db37ac854abbcd5 fixes the binder imbalance documented above. Compared GenericRigidityAssembly.lean line 35 directly in the two Git objects:

* 71d3, blob cd654c9ba049d13ad07cb5f3451fe17763d99e9a, ends with the four closing parentheses in `d (criticalBadFiber (r j) (r (j + 1))))`.
* 4b2e22a, blob 436195c51b81701d8c91f3f68066ca2c5fc70ffe, ends with the five closing parentheses in `d (criticalBadFiber (r j) (r (j + 1)))))`.

The latest comparison is a source check of this specific repair. I did not verify a successful CI run for 4b2e22a.
