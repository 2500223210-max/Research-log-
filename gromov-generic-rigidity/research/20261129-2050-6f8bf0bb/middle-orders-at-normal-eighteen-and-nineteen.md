# Third- and fourth-order ordinary metric images at normal codimension 18 and 19

The following are full-image computations, with q the Euclidean target dimension and r=q−n. At order K−1 the complete ordinary metric differential is onto on a nonempty Zariski open. At order K its generic image codimension has the exact value below, and all attainable top stress coefficients span the annihilator J of the normal Hessians. In particular K₀=K, and the ordinary marked order satisfies A≤K for *every* same-metric partner of every smooth realization of a generic first K-jet. For A≥K use the distinct lower-side arguments in this session (the nine-variable cubic Vandermonde partner certificate and the ten-variable quadratic lower bounds); lower-order surjectivity alone proves only K₀≥K.

| n | r | q | K | Full adjoint block dimensions at K | image codimension | blockwise coefficient spanning ranks on W₀ |
|---:|---:|---:|---:|---|---:|---|
| 9 | 18 | 27 | 4 | 555, 555, 555 | 1665 | 9, 9, 9 |
| 9 | 19 | 28 | 4 | 327, 327, 324 | 978 | 9, 9, 8 |
| 10 | 18 | 28 | 3 | 196, 196, 196, 195, 195 | 978 | 8, 8, 7, 7, 7 |
| 10 | 19 | 29 | 3 | 145, 144, 144, 144, 144 | 721 | 8, 7, 7, 7, 7 |

**Small integer graph.** Use cyclic grading by Z/3 for n=9 and Z/5 for n=10; weight of variable x_i is i mod the modulus, numbered from zero. For a slot s=(i,j) put h=i+j in this group. At class h take t_h independent anchors, the first t_h slots in lexicographic order, where t_h is exactly the last-column entry in the table. Their sum is dim J=n(n+1)/2−r. Use an identity matrix on the anchor slots and independent coefficients β_sa (seed 8911, residues 1,…,96) on the other slots, forming a block B_h with t_h columns. Let G_ii=x_i²/2+R_ii and G_ij=x_ix_j/2+R_ij for i<j. Each R_s has only monomials of weight h. For each nonanchor s the actual scalar normal graph coordinate is G_s−Σ_a β_sa G_a with the sum over its anchors. The n horizontal coordinates and r nonanchor components give the stated q. Polynomial degrees and coefficients are generated from the fixed source. The two order windows may use different graphs. The largest graph term in the full K-window is of degree K+2 and affects only a constant normal speed; that column correction is a top symmetric gradient and leaves the raw order-K metric differential image unchanged.

**Finite calculation.** Pair ordinary homogeneous symmetric polynomial stresses T_d with metric coefficients using the factorial pairing, so multiplication by x^α is transposed to differentiation in the dual variables. For known higher stresses write C_s for the negative contraction with Hess R_s. Then the full normal equations have exactly the solutions T_s=C_s+Σ_a β_sa y_{h,a} because of the identity anchor block. The opposite convention of sign on both normal variations has the same kernel. The quadratic normalization gives unit T_s also for off-diagonal slots. At each descending layer impose the complete remaining tangential equations T_d(ξ)ξ=0 in each weight, retain the full ordinary nullspace (all free columns), and apply its basis change simultaneously to the old and new stress coefficients. The zero-degree endpoint is the actual full adjoint kernel W. No rank truncation or chosen lift of a purely homogeneous symbol is used.

Let B_k=binom(n+k,n), D_k=binom(n+k−1,n−1), p=n(n+1)/2. The universal complete-image codimension bound is
[
 L_0=pB_K-qB_{K+1}+rD_{K+1}+q(q+1)/2.
]
At a full ordinary two-frame, free top normal derivatives and Euclidean motions form independent kernel directions. Direct substitution yields exactly the four codimensions in the table. The observed finite-field sums equal this characteristic-zero lower bound. Thus the ordinary matrix at a rational lift and the generic characteristic-zero matrix both have this minimal conormal dimension. Every mod-97 null vector lifts by choosing its free coordinates in an invertible original matrix pivot chart. In particular no inference from positivity of a special extra kernel is involved.

**Top coefficients in weight blocks with multiple anchors.** Work first on the single space W₀ of weight-zero stresses in the full kernel. At top degree the higher remainder vanishes, so the t_h anchor-slot polynomials give precisely the coefficient functions y_{h,a}. For each h the script stacks t_h rows, indexed by a, against the columns indexed by (monomial of weight −h, chosen basis vector of W₀). The rank of this matrix is t_h in every case, as reported. Components associated with distinct h have different output weights even though the same input source-stress subspace W₀ is used. Consequently every nonzero constant λ∈J* contracts nontrivially with some coefficient of a stress in W₀, over the algebraic closure as well as the computed field. Equivalently the entire coefficient matrix is block diagonal after arranging its columns by their polynomial weight, and its rows have full combined rank Σ_h t_h. Lifting the full matrix pivot chart and these spanning minors gives full coefficient spanning on an ordinary characteristic-zero open. Apply the fixed top symgrad quotient, the tangent-image inclusion at an arbitrary competing endpoint, and the ordinary marked rigidity proof specified in eight-twenty-six-exact.md. No second-end maximum-rank assumption is needed.

**Reproduction.** fixed_normal_middle_rank.py is a generalization of the actual-graph 8-dimensional code with the within-weight B_h blocks above. Its only repository dependency is sixfold/field.py, Git blob 14218f53fae08ab00944d62938b871d8411f10de. Python and NumPy suffice. From a repository worktree use

    mkdir -p /tmp/middle-ordinary-field
    git cat-file blob 14218f53fae08ab00944d62938b871d8411f10de > /tmp/middle-ordinary-field/field.py
    export SIXFOLD_PATH=/tmp/middle-ordinary-field OPENBLAS_NUM_THREADS=1

From this session's research directory run

    for n in 9 10; do
      for r in 18 19; do
        python fixed_normal_middle_rank.py "$n" "$r" "$((12-n))" 0 8911
        python fixed_normal_middle_rank.py "$n" "$r" "$((13-n))" 0 8911
      done
    done

The four lower runs gave zero in every block. At the higher orders the W₀ ranks already suffice; the executable also prints the analogous ranks on each remaining weight. The exact finite arithmetic and kernel multiplication checks are inherited from the cited code: float32 dense products are reduced every 512 terms, within the exact-integer range at prime 97. No large matrix cache is required.
