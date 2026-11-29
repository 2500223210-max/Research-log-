# The ordinary Gauss transition is confined to an O(n log n) window

Team 20261129-2050-6f8bf0bb. Research derivation, awaiting independent review. Write p₀=1−√(2/3). The generic algebraic Gauss pairing is injective whenever

    r ≤ (1−p₀) binom(n+1,2) − 10001 n (1+⌈log₂ n⌉).

In particular the largest generic injectivity codimension is n²/√6+O(n log n), with the opposite bound n²/√6+O(n) obtained directly from the dimension of the curvature space. The new assertion is *exact* injectivity below the stated lower bound. It sharpens the quantitative elementary bound in gauss-four-slots-elementary.md. The construction uses four tensor slots and generic subspaces in a balanced tree of coordinate groups.

## Four slots of nearly equal sizes with extra rank on one edge

Let the sizes N_i of four distinct slots be k or k+1. On each edge ij one may choose a local subspace in U_i⊗U_j and extend by the full other two slots. An ordinary budget is d_{ij}=⌊p₀N_iN_j⌋. On one distinguished edge allow an additional 10000 max(N_i,N_j) dimensions, capped at the full pair dimension. These six subspaces can span the entire four-slot space. Existence for fixed sizes and budgets implies a nonempty dense open condition on six independent subspaces of the indicated dimensions. A full distinguished edge gives the conclusion immediately; this includes k≤10000.

For k>10000 rotate the slot labels so that slot 4 is outside the distinguished edge. Use only 100 max(N_i,N_j) of its additional dimensions; this fits before the cap, or else the distinguished edge already covers everything. Split U₄ into three blocks W_i as equally as possible, with c_i=dim W_i differing from N₄/3 by at most one. Put s_i=⌊d_{i4}/c_i⌋ and use S_i⊗W_i on the edge i4, where dim S_i=s_i. This subspace fits its ordinary budget and any spare dimensions can be added after the argument. In the W_i sector, modulo this edge space, the remaining triangle has slots U_i/S_i,U_j,U_l. Write α_i=1−s_i/N_i and α=1−3p₀. Directly from the two floor bounds and |c_i−N₄/3|≤1,

    |α_i−α| ≤ 4/k,       0.44 < α_i < 0.46.

The three remaining pair spaces, chosen with general position, project with their unchanged dimensions onto this triangle. Indeed each relative rank in the projected pair space is <0.45, and arbitrary subspaces of that rank can be lifted. Label the three relative ranks x,y,z in any fixed triangle order. Before the extra rank on the distinguished edge, their sum is at least

    p₀−1/k² + 2(p₀−1/k²)/(α+4/k) ≥ 1−9/k,

using p₀+2p₀/α=1. The distinguished edge lies in this triangle in every sector; its extra relative dimension is at least 100/(k+1). Thus x+y+z≥1+80/k, every rank lies between 0.17 and 0.45, and all three slot sizes lie between 0.44k and k+1.

For clarity, these inequalities suffice for integer triangle coverage. Call the three slot sizes a,b,c and regard x as the rank on the ab edge. Split c into c₁,c₂ differing from c y/(y+z), c z/(y+z) by at most one. On the other two edges use subspaces of product form with first-factor dimensions h₁=⌈(1−x)a⌉ and h₂=⌈(1−x)b⌉, tensored respectively with the two c-blocks. For w=y or z, A=a or b, the used fraction of the corresponding local edge dimension is at most

    (1−x+1/A)(w/(y+z)+1/c)
    = w − (w/(y+z))(x+y+z−1) + w/((y+z)A) + (1−x+1/A)/c.

The favorable middle loss is at least (0.17/0.9)(80/k)>15/k, while the two rounding errors sum to less than 5/k. Thus these product subspaces fit both budgets. The remaining general ab subspace covers the two sector quotients, since their dimensions are at most xab by the ceilings on h_i. This constructs a full triangle for each of the original three sectors. The projections from the original triangle-edge Grassmannians to the sector-specific triangle Grassmannians are dominant on their rank-preserving opens, so a common choice works in all three sectors. Enlarging any specialized pair subspace to its exact budget preserves spanning.

## Quadratic spaces along a binary tree

Split an n-dimensional coordinate space V into two parts of sizes ⌊n/2⌋ and ⌈n/2⌉, and recurse inside each part down to singleton leaves. The sizes of nonterminal groups at a common level differ by at most one. For the children A,B of each internal node choose, independently, a general subspace of A⊗B of dimension

    D(A,B) = min(ab, ⌊p₀ab⌋+10000 max(a,b)).

Take J in Sym²V to be the direct sum of all these sibling-pair spaces and every coordinate square at the leaves. Each quadratic monomial with distinct variables belongs to the pair component of exactly one node, their lowest common ancestor. We claim that J S₂ fills S₄.

Here are the details ensuring that the same subspaces work for many different quartets. At a common level consider active disjoint groups with positive multiplicities totaling four. The parameters within each active group are its native tree spaces. In addition, between distinct active groups allow independent foreign pair spaces with budgets at least ⌊p₀ ab⌋. We need the following two assertions: a repeated-group pattern generically fills its whole multidegree component; a four-distinct-group pattern does so provided one of its pair spaces has the larger sibling budget D. Full rank on a fixed multidegree is an open condition in the finite product of all indicated Grassmannians.

For four distinct groups apply the preceding lemma. For repeated patterns descend by induction on the remaining height. At a small terminal scale all groups of size ≤10001 contain their entire internal Sym² in J: every sibling pair in their subtrees has its full budget, and every coordinate square is present. If the minimum size is ≤10000 then all active groups have size ≤10001, so a repeated group already fills the component by its internal quadrics.

Otherwise split every active group into its two children. For this one parent pattern, specialize each foreign pair space between distinct parents to contain the direct sum of ordinary-budget spaces on all four products of their children. These fit because the sum of floors of p₀ times the child-pair dimensions is at most the floor for the parent pair. All these ordinary child spaces may be chosen independently. The pair between the two children of a single parent is a native sibling space with larger budget D. Consider all child multidegrees consistent with the fixed parent pattern. If a child pattern has a repetition, invoke the induction hypothesis; if an available sibling budget exceeds the ordinary budget needed there, it can always be enlarged from an ordinary witness. If a child pattern has four distinct groups, some repeated parent has split across both its children (there are only two); hence the active set contains both children of that parent. Their dedicated sibling edge has the required excess. The four-slot lemma applies.

There are finitely many child patterns, each requiring a nonempty dense open among the common, independently choosable child parameters. Their finite intersection contains real points. This gives simultaneous filling of all the child multidegrees and therefore of the parent multidegree by a specialized choice of its foreign spaces. Enlarge them, if needed, to the prescribed dimensions. This witnesses the desired nonempty open on the original parent parameter space. At the root the sole pattern has multiplicity four and there are no foreign parameters. The induction proves the claim without asserting that arbitrary projections of one fixed tensor are independent.

The excess over the density p₀ at an internal node is at most 10000 max(a,b), and the sum of max(a,b) over one level is at most n. There are at most ⌈log₂ n⌉ levels of internal nodes. The excess cost at the singleton squares is at most n. Therefore dim J≤p₀ binom(n+1,2)+10001 n(1+⌈log₂ n⌉). The annihilator H=J^⊥ has the required dimension; enlarging J realizes smaller r. As in gauss-amplification.md, S₄=J S₂ is equivalent to injectivity of the Gauss pairing on normal Gram data. All steps use only finite-dimensional real linear algebra and nonzero rank minors.
