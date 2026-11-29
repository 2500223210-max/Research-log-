# Double traces in the final Koszul row improve the cubic-root cutoff

In the graph scalar system $D^2u=b\cdot D^2F$, let $I=\ker h$ for the surjective normal Hessian $h=D^2F(0)$, and normalize the scalar jet through degree two so $b(0)=0$. In the maximum subcritical target $m=\dim I=n+1$, a generic first graph jet of order $D-1$ determines the three-jet projection of the scalar order-$D$ kernel up to affine coordinates for
$$
              D=\left\lceil(3^{1/4}+n^{-1/12})n^{1/4}\right\rceil+5
$$
when $n$ is sufficiently large. The improvement does not arise from adding independent triple commutator rows to the entire previous budget. It uses a smaller family of final rows in which one entire layer of nuisance variables disappears.

**Structure of the final row.** Write $a_j=\binom{n+j-1}{j}$ and $g_j=(IS^{j-2})^\perp$. Take the degree-$D$ Koszul difference on $(Q_i,Q_b)$ and use a multiplier $Q_a P$ for $P\in S^{D-6}$, with three distinct labels. These are ordinary necessary rows obtained by testing the projected differentiated Hessian equation; hence no operator-order convention for a nested bracket is needed. Fix the graph through degree $D-2$, fix a normalized scalar candidate through $D-2$, and suppose it has some compatible $(D-1)$-lift. This supposition is independent of the last graph layer $F^{(D-1)}$, since at the preceding stage its only possible coefficient is $b(0)=0$. Choose one such lift for each candidate by linear elimination on rank charts.

Two such lifts differ by a pure tensor $V\in g_{D-1}$ and a homogeneous variation of $b^{(D-3)}$ characterized by $\delta b^{(D-3)}h=V$. In the final Hessian equation the sole new contribution of this variation comes from its product with the third graph derivative $C$. When tracing on $(Q_i,Q_b)$, a derivative slot placed on $C(Q_i,\cdot)$ outside the $Q_b$ slots leaves a full $Q_b$ in $\delta b^{(D-3)}$, giving zero because $V\in g_{D-1}$. For placements within $Q_b$, the full multiplier $Q_a$ remains in the coefficient variation and also gives zero. The exchanged term is identical in this respect. Thus **the whole restricted final residual is independent of the $(D-1)$-lift**. This argument applies to the entire residual, not just its dependence on the variable graph layer.

In the part depending on the new graph layer the only term before skewing is $B=db(0)$ times $F^{(D-1)}$. Assignments of $B$ to indices of $Q_aP$ cancel under $i\leftrightarrow b$ since the two opposed quadratic traces now fall on the symmetric graph tensor. The remaining contributions pair $F^{(D-1)}(Q_i Q_a,\cdot)$ with $(BQ_b)P$, minus the pairing of $F^{(D-1)}(Q_b Q_a,\cdot)$ with $(BQ_i)P$. Constants from differentiating a quadratic are common to both terms. The number of candidates to pay for is bounded by $P_0=\binom{n+D-2}{D-2}$, counting only jets through $D-2$.

**Freedom of the new data.** Independently specify the symmetric pair slots
$$
   F^{(D-1)}(Q_iQ_a,\cdot)\ \in W_0\otimes (IS^{D-7})^\perp,
$$
where the dual is in degree $D-5$ and an ideal component of negative degree means zero. Here $W_0$ is any chosen normal subspace. To justify this assertion generically, consider in degree $e=D-1$ the map $\phi:\mathrm{Sym}^2\mathbb R^m\otimes S^{e-4}\to S^e$ sending $e_ie_j$ to $Q_iQ_j$. Its universal relations include the single exchanges $(e_i e_j)\otimes Q_k R-(e_i e_k)\otimes Q_j R$. At general $I$ these generate its entire kernel whenever $m\le\binom{\lfloor n/(D-2)\rfloor}2$. Use source blocks of $D-2$ variables with one generator on each chosen pair of blocks. In a fixed multidegree of total $e$ only $D-1$ blocks can occur. Specialize the active incident edges in a block to different coordinate variables. The edge monomials are then pairwise disjoint. All representations of a fixed output monomial amount to selecting two objects from its multiset of available edge divisors; any two selections are connected by one-at-a-time exchanges. Hence the universal exchanges generate every dependence in this multidegree, including those involving repeated labels. Exactness of the fixed-dimensional two-map complex is open by the rank inequalities, so all multidegrees can be made exact simultaneously, then the same ordinary rank minors give exactness for general quadrics. The prescribed dual values kill all exchanges and therefore extend. Test only the slots with three distinct labels below.

**Uniform rank cost.** Assume $m\ge n+1$, $m=o(n^2)$, $D\ge6$, $D=O(1+n/m^{3/4})$. These ensure the block capacity above and the independent sparse cubic multiplication test. The low-essential-cubic exclusion of curvature-review-growing-projection-order.md uses only $h$ and $C$: every nonzero candidate then has $B$ of rank at least $k=\lfloor2\sqrt m\rfloor$. Set $l=\lceil2\sqrt m\rceil$. As proved there choose $W_0$ of dimension $k$ and $l$ probe covectors such that the $BQ_i$ restricted to $W_0$ and to these probes are linearly independent. Let $X$ annihilate the probe span. This choice can be made for each candidate.

Use rows indexed by $i<a,b$, $a\ne b$. Group the variable pair blocks $(i,a)$ by their smaller label $i$. In a row the variable with pair $(a,b)$ has smaller label strictly greater than $i$; thus the rank is at least the sum of diagonal block ranks. For fixed $(i,a)$ the other label $b$ ranges over all $b>i$ except $a$. Choose $P\in S^{D-6}X$. Before reduction by $IS^{D-7}$, the products $(B Q_b)P$ are linearly independent jointly by their component with exactly one symbol factor outside $X$, as in the preceding two-probe proof. Reduction loses at most $km a_{D-7}$ per pair block. With $a_{-1}=0$, the total cost is at least
$$
  L=2\binom m3\binom{n-l+D-7}{D-6}
          -\binom m2 km a_{D-7}.
$$
The factor two counts exactly the two rows per triple having a least index. It already accounts for the cyclic Jacobi relation: there are three candidate differences on three edge pairings and their cyclic sum is zero. The lower bound thus does not count three independent commutators.

If $L>P_0$, variation of the highest graph layer excludes every nonzero cubic candidate by affine incidence. Here
$$
 \frac L{P_0}=
 \frac{m^3(D-2)(D-3)(D-4)(D-5)}{3n^4}
 \left(1+O\!\left(m^{-1}+D/n+(k+l)D/n\right)\right).
$$
This follows from restricting the $D-6$ power to $n-l$ variables, the ratio $a_{D-7}/a_{D-6}=O(D/n)$, and the exact binomial ratio. The relative error is $o(1)$ under the stated scaling. Taking $D=5+\lceil Cn/m^{3/4}\rceil$ with any $C>3^{1/4}$ suffices. At $m=n+1$ the relative error is $O(n^{-1/4})$, dominated by the explicit margin in the first display.

**The limitation of raw row counts.** For general sparse $I$, if $m\le\binom{\lfloor n/(D-1)\rfloor}2$, the full top residual is generated by degree-$D$ Koszul rows, by the same disjoint-edge proof with one formal generator. Consequently every triple row still belongs to a space of dimension at most $\binom m2 a_{D-4}$. Merely adding cubic-in-$m$ counts to that term gives no improved estimate. The quartic-root conclusion comes from charging one fewer free candidate level by annihilation on $g_{D-1}$ in the restricted rows. It improves scalar three-jet readout after nesting and makes no stand-alone assertion about the order of metric determination.
