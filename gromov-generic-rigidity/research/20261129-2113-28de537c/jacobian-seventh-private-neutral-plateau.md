# Large-dimensional seventh-order cubic plateau by two successive multigradings

For $m=n+1$ and sufficiently large $n$, there is a nonempty open of ordinary graph four-jets on which the normalized scalar cubic projection at order seven equals the projection at order four, independently of all higher graph layers. Its dimension is $\binom{n+2}3-nm-\binom m2$. This uses the exact raw row tally of jacobian-seventh-commutator-budget.md; in particular the true fifth-order bracket of two cubic commutators occurs already at raw cost seven. The construction below certifies the previously missing joint symbol ranks. Every parameter specialization only has to work on one stated support before taking a finite intersection of open sets.

## Parameter family with shared neutral directions

Give the source symbol variables marker blocks $X_g$ of fixed dimension $B=24$, with approximately $n/(4B)$ such blocks, and four disjoint neutral variable spaces $U,Y,Z,W$ of dimensions growing linearly with $n$. Distribute all $m$ labels among the blocks in balanced groups of bounded cardinality (for large $n$, at most $5B$ suffices). Work first in a polynomial parameter space. Choose $Q_i\in X_{g(i)} U$ independently. Prescribe coefficient first derivatives $E_{j,u}\in X_{g(j)}Y$ for every neutral $U$ direction, zero on other directions. In the fourth graph layer prescribe the varying part of each row's second spatial derivatives on two $U$ directions to be in $X_{g(j)}Z$, symmetric in these directions, and on one $U$ and one $Y$ direction to be in $X_{g(j)}W$. Set all other varying parts to zero. Later these assignments will be realized by common symmetric graph arrays; for now all the tag parameters are independent subject to the indicated symmetries.

Use the moving quadratic symbol expressions to calculate the cubic $T_\alpha$, the fourth-layer-linear part of the three-bracket symbol $Z_b$, and the fourth-layer-linear part of the symbol $E_{\alpha\beta}$ of $[C_\alpha,C_\beta]$. Here $\alpha=(i,j)$ labels an oriented pair, and $b$ runs through a Jacobi-reduced basis of three-brackets, including repeated labels and chosen separately by label multiset. The letter $Z_b$ denotes a polynomial, while $Z$ alone denotes the neutral space. These polynomials are homogeneous in the marker block degrees. The marker weights are the sums of the unit group weights of all their constituent labels, counting multiplicities. Indeed $T_{ij}$ is a sum of products of a $U$-frequency derivative of $Q_i$ and a spatial $U$ derivative of $Q_j$, followed by subtraction of its exchange. The three-bracket part uses two such $U$-frequency derivatives of quadratic symbols against the second spatial derivative of the remaining symbol. For $E_{\alpha\beta}$ the varying part of the Poisson bracket is $\partial_{\xi}T_\alpha\,\delta(\partial_xT_\beta)$ minus the exchange. Only a $Y$ frequency derivative contributes: $T$ has no $U$ frequency slot, while the varying data allow only $U,U$ and $U,Y$ spatial slots. In particular $U,U$ tags do not enter this last family, and $U,Y$ tags do not enter the three-bracket principal variation.

## First restriction, by marker block support

Fix any marker multidegree of ordinary size at most seven. It sees at most seven marker blocks, and only labels entirely in these blocks occur in any relevant symbol column. A column with polynomial multiplier is counted only when its generator weight is bounded by the fixed multidegree. The symbols needed on these blocks depend solely on their labels' coefficients and the shared neutral spaces, and their parameter assignments pull back from the global affine parameter space by surjective coordinate projections. Thus a witness for each such case suffices. The active label count is bounded independently of $n$. For large $n$ there are enough neutral directions to allocate the following local private axes.

For each active label let $v_i$ and $v_{ia}$, for all $a=1,\dots,B$, be different private directions in $U$. With a parameter $t$ put
$$
Q_i=l_i v_i+t\sum_{a=1}^B x_{g(i),a}v_{ia}.
$$
Here $l_i$ is a marker linear form in its own block. Give every active pair $\alpha$ a private $y_\alpha\in Y$, each active Jacobi-reduced triple basis element $b$ a private $z_b\in Z$, and each unordered pair of distinct active pair labels $\alpha,\beta$ a private $w_{\alpha\beta}\in W$.

Prescribe old tags along $v_{ia}$ so that, for each ordered orientation $\alpha=(i,j)$,
$$
T_\alpha/t = L_{\alpha,i}L_{\alpha,j} y_\alpha .
$$
The marker forms on the right are independently choosable in each indicated block for each occurrence. For instance put the coordinates of $L_{\alpha,i}$ into the separate $E_{j,v_{ia}}$ times $L_{\alpha,j}y_\alpha$, with the reverse orientation zero. No $v_i$ slice is used. Distinct pairs are independently specifiable even if their group weights are equal.

For the triple list, a $U,U$ tag with terminal row $k$ and axes $v_{ia},v_{jb}$ contributes $t^2x_{g(i),a}x_{g(j),b}$ times the assigned marker in $X_{g(k)}$ and chosen $Z$ factor. These data therefore specify arbitrary marker polynomials of the corresponding multidegree (total marker degree three) on each raw label $ij\otimes k$, symmetric in $i,j$. Even if $i=j$, the symmetric axis coefficients give every quadratic in that block. The top three-bracket rows are the images of $ij\otimes k-ik\otimes j$; their only abstract dependencies are Jacobi, as proved by first-pair symmetrization. By dual surjectivity, separately on each label multiset, prescribe the Jacobi-reduced basis rows to have precisely the outputs
$$
Z_b/t^2=L_{b,1}L_{b,2}L_{b,3}z_b .
$$
All marker factors for each row are now independently choosable according to its three group slots. The use of a Jacobi basis instead of all ordered triples is essential to this prescription.

For each $\alpha<\beta$, $\beta=(k,l)$, use new $U,Y$ tags on $(v_{ka},y_\alpha)$ for row $l$ to prescribe
$$
\delta(\partial_{x_{y_\alpha}}T_\beta)/t
       =M_{\alpha\beta,k}M_{\alpha\beta,l}w_{\alpha\beta};
$$
the derivative is in source space dual to the symbol variable $y_\alpha$. Only one orientation of the inner pair is needed for the prescription. This allows independent values for every ordered $(\alpha,\beta)$, since $\alpha$ is identified by its own axis, the first label of $\beta$ by its private axes, and the second by its row. Set all entries with $\alpha\ge\beta$ to zero. Consequently
$$
E_{\alpha\beta}/t^2 =
 L_{\alpha,i}L_{\alpha,j}M_{\alpha\beta,k}M_{\alpha\beta,l}
 w_{\alpha\beta},\qquad \alpha=(i,j).
$$
A common nonzero symbol normalization or sign can be absorbed in each tag. The formula includes $\alpha,\beta$ sharing an original label. All other contributions to an actual bracket involving products of the old data are fixed while its fourth graph layer is varied.

## Second restriction, by private neutral variables

The quotient and independence tests can first be made at $t=0$ with the displayed rescaled representatives. Each $Q$, $T$, and reduced $Z_b$ then has exactly one private neutral factor and respectively one, two, or three freely chosen marker factors. Their ordinary generator degrees are 2, 3, 4. Consider their joint polynomial ideal in any total degree through seven. Further grade only by the individual neutral variables. At most seven neutral factors occur in a test column, so only generators whose private neutral variables occur can contribute. For a fixed such neutral multidegree, one can specialize all marker factors of its active generators to mutually distinct coordinate variables in their prescribed blocks. More precisely only subsets whose **combined required marker counts** fit may be used in a single monomial, but it is enough to allocate at most three distinct variables per each of at most seven active generators. Since $B=24>3\cdot7$, the selected generators become disjoint-variable monomials, a regular sequence. Thus the Koszul complex in this multidegree is exact in positive homological degrees. This is a rank-open condition on the marker linear forms (one can use the sum of adjacent differential ranks). Finite intersection over neutral multidegrees and over ordinary degrees at most seven gives a single choice on this local marker support. This proves all required joint ideal ranks for $Q,T,Z_b$, with no assumption that their special rows across other marker supports use the same private axes.

In degree five the separate constant columns $E_{\alpha\beta}$ supplement $Q,T,Z_b$ multiples. At $t=0$ all such ideal multiples contain at least one of the private axes $v_i,y_\alpha,z_b$; on setting all these variables to zero, the $E_{\alpha\beta}$ remain nonzero polynomials with distinct private $w_{\alpha\beta}$. Hence they are independent modulo the whole ideal in this degree, also with shared original labels. Here no bound on higher syzygies of the $E$ generators is needed. Include nonvanishing of all the finitely many marker factors in the open choices made above.

By the usual adjacent-rank argument, the local graded Koszul exactness survives to general $t$ after using the rescaled polynomial columns, and the augmented degree-five ranks do as well, since the ideal's own rank is fixed there. Fix one such nonzero $t$, then remove the rescalings. Each local marker multidegree has thus supplied nonempty open rank conditions in the original symbolic parameter space. Intersect over the finitely many local marker multidegrees for the given $n$. Degrees with no marker slot contribute no new generators. The resulting global pencil has ordinary degree-three multiplication injective and only Koszul pair syzygies in degree four for its quadratic part.

## Realization by actual graph tensors and the seventh-row calculation

Choose a full normal graph Hessian with kernel $I=(Q_i)$ in degree two, and normalize the annihilator rows on a fixed pivot minor chosen solely from the $X_gU$ slots. The prescribed $X_gY$, $X_gZ$, $X_gW$ output coefficients all belong to free slots. The $Q_i$ can be kept as the values of this moving row basis at the marked point by fixing their actual pivot entries. The unrestricted graph third tensor realizes all first coefficient derivative prescriptions: dual to $I\otimes V\to S^3V$ there are no slice constraints. For the fourth graph layer, the varying parts require joint prescriptions on $(Q_j,U,U)$ and $(Q_j,U,Y)$, vanishing on every other pair. Every $Q_i$ has only $X_gU$ slots, so all pairwise tests on $(Q_j,Q_i)$ vanish. The only degree-four syzygies are the Koszul pairs already certified, giving symmetric extension to the whole graph fourth derivative. Multiplying this chosen fourth-layer variation by one common parameter makes the principal variation of all $Z_b,E_{\alpha\beta}$ occur together. Both families are affine in that parameter. In each selected joint minor the coefficient of its highest power is the verified minor using pure varying terms, so the ranks persist for a common graph layer. For claims about regularity of the actual $Q,T,Z_b$ Koszul matrices, one can equivalently replace every $Z_b$ by its varying part plus $\epsilon$ times its fixed old part and use exactness openness at $\epsilon=0$, before removing the column scalings at nonzero $\epsilon$.

In particular we obtain all of the following simultaneously:
* the ordinary quadratic symbol ideal has the Koszul ranks through degree seven;
* all $T_\alpha$ modulo it have no extra multiplier relations through degree six, the obligatory two-cubic relations at degree six being the Koszul exchanges;
* the $Z_b$ modulo those earlier rows and all their linear multiples give the full independent ranks at degrees four and five;
* the $E_{\alpha\beta}$ are independent supplementary constant columns at degree five.

These open tests transfer to unrestricted graph data by applying the same Koszul exactness and supplemented-rank minors at the constructed real witness. The seventh-order row tally, combined with the sixth- and fourth-order tallies, now fills the full original row count with independent descending actual-order pivots. The only degree-three conditions are still the original $I V$ rows and the cubic symbols $T_\alpha$. Thus all previously compatible cubics extend through seven, giving the asserted positive dimension. This does not yet settle every fixed truncation order.
