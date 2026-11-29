# The eighth scalar prolongation still retains the whole fourth-order cubic projection

For $m=n+1$ and sufficiently large $n$, a general ordinary graph five-jet leaves exactly $\binom{n+2}{3}-nm-\binom m2$ normalized cubic degrees of freedom in its order-eight scalar solution jets, independently of the unused higher graph coefficients. The one-sided private symbols used at order seven have a genuine extra syzygy at order eight. Keeping both orientations resolves it through the required degree.

## Eighth layer tally

Use $a_i=\dim S^iV$, $c_i=\binom mi$, $c=c_2$, $e=mc-c_3$, $j=\binom c2$, and $A=S(V)/(Q_1,\ldots,Q_m)$. Denote pair-bracket cubic symbols by $T$, Jacobi-reduced three-bracket quartics by $Z$, and fifth-degree symbols of $[C_\alpha,C_\beta]$ by $E$. The preceding seventh-order basis has the ranks of jacobian-seventh-commutator-budget.md. Adding raw cost eight gives $ma_6$ new differentiated equations. Its degree-eight principal rank is $ma_6-ca_4+c_3a_2-c_4$, by the degree-eight ordinary Koszul presentation. The remaining selected rows are:

| Actual degree | New rows | Additional rank |
|---:|---|---:|
| 7 | Fourth-degree multiples of $T$ | $(a_4-ma_2+c)c-nj$ |
| 6 | Quadratic multiples of $Z$ and linear multiples of $E$ | $(a_2-m)e+nj$ |
| 5 | Four-letter combs with a new fifth graph derivative | $me-c^2+c_4$ |

At degree seven the $nj$ obligatory relations are the linear multiples of the two-cubic Koszul exchanges. At degree six the quadratic multipliers of $Z$ are taken modulo $I$; its columns are appended modulo the already present quadratic and cubic ideals. The degree-five count equals
$$
m\binom{m+2}{3}-\binom{m+3}{4}.
$$
Adding all four ranks gives exactly $ma_6$. Full independence modulo the earlier rows therefore exhausts the original row space, leaving the same cubic projection. Every listed row has the claimed cost: $T$ is a consequence at cost four, $Z$ at six, $E$ at seven, and $[P,[P,[P,P]]]$ at eight.

## Why two orientations are needed for the $E$ symbols

Retain the two-stage marker construction in jacobian-seventh-private-neutral-plateau.md, enlarging the fixed marker block dimension to $B=32$ and covering supports through degree eight. Use the same global grading by marker groups and then private neutral specializations on each finite support. At the degenerate limit of these local specializations the independent quadratic, cubic and quartic generators have the forms
$$
Q_i=l_i v_i,\qquad T_\alpha=M_\alpha y_\alpha,\qquad Z_b=N_b z_b
$$
where $M_\alpha$ is the product of two marker linear forms and $N_b$ the product of three. All the individual linear factors are independently assignable in their prescribed marker groups. Generic choices make all these factors pairwise nonproportional, including across occurrences in the same group. Their joint ideal $J$ has the ordinary Koszul presentation through degree eight, by the same restriction to private neutral multidegree and disjoint-marker specialization (at most $3\cdot8$ required marker variables at a time). The same is true for the sublists used in interpreting the table.

In the old one-sided specialization $E_{\alpha\beta}=M_\alpha A_{\alpha\beta}w_{\alpha\beta}$ there is a degree-six relation $y_\alpha E_{\alpha\beta}=T_\alpha A_{\alpha\beta}w_{\alpha\beta}$. It prevents that witness from certifying the new $V E$ rows. Use the two free fourth-layer slices from the two orientations instead, obtaining
$$
E_{\alpha\beta}=
M_\alpha A_{\alpha\beta}w_{\alpha\beta}
-M_\beta A_{\beta\alpha}w_{\beta\alpha}.
$$
Here both $w$ variables are private to this pair of pair labels, the $A$ are fresh products of two independently chosen marker forms in the opposite pair's groups, and all factors other than the required $M_\alpha,M_\beta$ are chosen pairwise nonproportional. In particular the two displayed four-marker polynomials are nonproportional and coprime. This remains possible if the original pairs share a label, since $M_\alpha$ and $M_\beta$ were themselves independently prescribed.

The columns $L E_{\alpha\beta}$ for independent linear multipliers $L\in V$ are independent modulo $J$ in degree six. Grade the two $w$ variables for each pair as one private weight, keeping every previous neutral variable private as before. For a single such weight and a marker multiplier no generator of $J$ is available, giving injection in the ordinary polynomial ring. For a single such weight and the private neutral variable of an earlier generator, say $y_\gamma$, the only available generator of $J$ is $M_\gamma y_\gamma$. Divisibility in both $w$ coefficients would force $M_\gamma$ to divide both nonzero coprime marker products. The same argument applies to $v_i,z_b$, or an unrelated neutral direction with no generator attached. For a quadratic private weight on one $w$-pair only one $E$ occurs and polynomial multiplication is injective. Finally for two distinct $w$-pair weights only the two corresponding $E$ rows occur, and there is no $J$. Over the field of rational marker functions their only possible relation with multipliers linear in the opposite pair is the Koszul one. But the allowed scalar coefficients of those linear multipliers are constants, whereas the ratios of the two marker coefficients on either $E$ are nonconstant. Thus the only relation is zero. This proves the required joint injection in every degree-six piece, also modulo any subset of the earlier generators. The same formulas immediately give the required independence in degree five.

## The new five-symbol comb family

Reserve a further linearly large neutral pool. Its variation is in the fifth graph derivative. Prescribe the third spatial derivatives of the quadratic coefficients, at their top linear graph layer, on triples of the private $U$ axes to have values in the target's marker block times this new neutral pool; set all other varying slots to zero. They can be obtained from one symmetric graph derivative: all relations on $I\otimes S^3V$ are the first-degree multiples of Koszul pairs, and all proposed multiplier functionals vanish on $I V$, since the quadratic rows have no pure $U$ slots. This construction uses the same full normal chart as in the seventh-order proof.

For a comb with ordered labels $i,j,k,l$, the component of its fifth-degree principal symbol linear in the graph fifth layer is obtained by taking three spatial derivatives on the terminal coefficient. The Poisson formula gives the map on raw labels
$$
ijk\otimes l-ijl\otimes k\ \in\ S^3(\mathbb R^m)\otimes\mathbb R^m.
$$
Each of the three frequency derivatives of the other rows contributes the corresponding marker variable. All remaining terms depend on previously fixed graph layers. These label differences span precisely the kernel of multiplication to $S^4(\mathbb R^m)$: in a fixed label multiset, moving the last distinguished label to another position connects all distinct choices, and their sum map has one-dimensional image. Select a basis of those differences in each multiset. Its total size is the degree-five rank in the table. As in the seventh-order construction, the private $U$ axes of each original row label allow arbitrary symmetric three-axis prescriptions on the active support. They realize, for each raw $ijk\otimes l$, every marker polynomial of the indicated multidegree in four marker slots. This remains true for coincidences, using symmetric powers on the repeated group's axes. By duality on the finite label space one can prescribe, independently for each basis comb, a nonzero marker product times a new private neutral variable. The lower $Q,T,Z,E$ columns of degree five contain at least one earlier private neutral variable, and are therefore independent of these columns on setting all old neutral degrees to zero. No claim of independence on the entire free Lie degree-four space is used; the earlier $E$ rows account for the other independent five-symbol directions.

All local tests are finite open conditions in the marker-graded parameter family. For clarity, one may use the common deformation $Q_i=l_iv_i+t\sum x_{g(i),a}v_{ia}$ from the seventh-order proof; the rescaled symbolic representatives have finite limits there. First transfer at nonzero $t$ using the already attained ideal ranks and the enlarged-rank minors. Then choose a common fourth-layer scale to recover the actual $Z,E$ symbols from their leading variations. Finally choose a fifth-layer scale so that the pure varying terms of the newly selected combs retain their independent minor modulo the old rows. Fifth graph derivatives do not change the lower-layer symbols in the table. Within every given $n$ the marker-support opens intersect, and the ordinary Koszul and joint-rank minors at the resulting actual graph jet transfer to an unrestricted generic real graph chart. No numerical rank assumption or formal integration is needed.

The next degree supplies a genuine warning for continuing the same specialization. Even the two-sided family satisfies $y_\alpha y_\beta E_{\alpha\beta}=0$ modulo $(T)$, by its two displayed marker factors. This has actual degree seven and would affect the quadratic multiples of the cost-seven $E$ rows at raw cost nine. It is a property of the sparse witness, not a proved universal differential consequence.
