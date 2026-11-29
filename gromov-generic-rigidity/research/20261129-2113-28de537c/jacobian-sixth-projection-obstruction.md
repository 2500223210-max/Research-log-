# A finite three-bracket criterion for plateau of the cubic projection at order six

Consider the ordinary graph scalar system $P_i u=0$, where $P_i$ are a smooth local basis of second-order Hessian row operators at the first end, and fix $j^2u=0$. Put $Q_i=\sigma_2(P_i)$, $I=\operatorname{span}(Q_i)$ of dimension $m$, $A=S(V)/(I)$, and $a_j=\dim S^jV$. Write $c_j=\binom mj$. All symbols below are at the same ordinary point. Write $C_{ij}=[P_i,P_j]$ and $D_{k;ij}=[P_k,C_{ij}]$, of differential orders at most three and four. They have costs four and six in the prolonged system. Denote their degree-three and degree-four symbols, allowing zero, by $T_{ij}$ and $Z_{k;ij}$. These are symbols of the actual variable-coefficient operators. A constant symbol pencil by itself does not specify them.

## Relations that pure fifth variations cannot remove

Suppose the quadratic symbol has only Koszul relations through degree six, including the usual Jacobi-shaped second syzygies between the degree-six presentations. This is true on an ordinary nonempty open for $m=n+1,\ n\ge10$. Indeed for the squares and the square of the sum, multiplication by the latter on the square-zero ring is injective through input degree four by the subset-sum induction in jacobian-fifth-projection-data.md ($n\ge2\cdot4+2$). Hence a relation with that last generator reduces to one on the squares by subtracting Koszul pairs. For the squares alone these relations and their dependencies are the Koszul complex (alternatively each monomial gives the augmented simplex on the distinct squares dividing it). In degree six the only dependency among the pair relations is an alternating triple: writing a putative relation in each component gives a quartic syzygy and its elementary skew list is independent. Equating its coefficients for different components makes the scalars alternate in all three slots. The open transfer follows from these universal relations and the resulting sharp multiplication ranks.

In particular the six-symbol syzygy space is
$$
\big(S^2V\otimes\Lambda^2 I\big)\big/\Lambda^3 I .
$$
The subspace $(I\otimes\Lambda^2 I)/\Lambda^3 I$ has dimension $(m^3-m)/3$. Pure fifth-order variations annihilating the original principal quadrics can never control these directions: $Q_kT_{ij}=0$ in $A_5$. Commuting $P_k$ across $C_{ij}$ removes the apparent order-five term and gives $D_{k;ij}$. Its three-term alternating sum vanishes by Jacobi. Thus even perfect independence of $A_2$ multiples of $T$ does not, on its own, fill the original sixth compatibility space. Roughly $n^3/3$ conditions drop further when $m=n+1$.

## A sufficient finite symbol test, with an exact row tally

Take representatives of a basis of $A_2$. The following substantial sufficient conditions are finite rank tests on real graph data.

1. The $c_2$ cubic classes of $T_{ij}$ are independent in $A_3$.
2. In $A_4$, the $n c_2$ classes $\xi_sT_{ij}$ together with the $mc_2-c_3$ classes of $Z_{k;ij}$ indexed by a basis modulo Jacobi are jointly independent.
3. The $(a_2-m)c_2$ classes of $aT_{ij}$, $a$ ranging over the chosen $A_2$ basis, are independent in $A_5$.

Under these conditions **the projected scalar cubic kernel at order six is equal to the one at order four**, of dimension $a_3-mn-c_2$. In particular no full Lie algebra calculation or analytic integration is required. Here is a proof that there are no uncounted lower-order equations. The raw scalar row count after setting $j^2u=0$ is at most $m(a_1+a_2+a_3+a_4)$: evaluate derivatives of orders one through four of each $P_i u$ at the point. From these rows select ordinary principal rows, with leading degree $j$ spanning $(I)_{j}$ for $3\le j\le6$. Their ranks by the Koszul assumption are respectively
$$
ma_1,\quad ma_2-c_2,\quad ma_3-nc_2,\quad ma_4-a_2c_2+c_3 .
$$
Select further rows by evaluating the commutators above, their single derivatives and the indicated constant second derivatives of $C$. All are linear combinations of original rows, since every composition in their expansions ends with a $P_i$, has cost at most six, and differentiation of its coefficient functions only lowers the order. At differential degrees 3,4,5 these selected extra rows have ranks modulo the principal rows respectively
$$
c_2,\quad nc_2+mc_2-c_3,\quad (a_2-m)c_2 .
$$
Their sum exactly accounts for the raw row deficit. Descending through differential degree proves independence of the whole selection (the normalization of $j^2u$ leaves the leading degrees intact). They exhaust the complete row space at the point. Only the selected rows of order three can constrain the cubic projection, because the pivot rows at each higher degree have independent highest linear functionals, and their inhomogeneous right-hand sides can therefore be solved successively. The order-three rows are precisely the principal rows and the ordinary pair commutators, which already belong to the order-four test. This proves the statement. Conditions 2 and 3 remain unproved in general at $m=n+1$ in this note.

## An unconditional finite decision test when the independence conditions fail

Use the actual Taylor matrix $\mathcal R$ of the derivatives of $P_i u$ through degree four, with columns $u_3,u_4,u_5,u_6$. Let $R_d$ be its restriction to columns of orders at least $d$. Then the exact dimension of the cubic projection is $a_3-\operatorname{rank}R_3+\operatorname{rank}R_4$. There is a smaller equivalent implementation. In each degree $j=6,5,4$ eliminate independent pure order-$j$ columns and principal pivot rows by a Schur complement, retaining free symbol columns for that degree until all its remaining row interactions have been eliminated. Projecting the final row space to the equations involving only the cubic gives the same formula. Rank differences at a single prime require independent upper bounds on nuisance rank for any inference concerning a generic real projection. With zero higher coefficients the system is constant and every symbol cubic extends by zero to every order; this example illustrates why counting the three-bracket family alone cannot prove a decrease. It does not demonstrate a generic plateau.

For $m=n+1$, fixed source dimension growing, the three cost-efficient symbol tests are dimensionally possible: the extra ranks in degrees four and five have growth $O(n^3)$ and $O(n^4)$ against ambient dimensions of orders $n^4$ and $n^5$. This leaves open the problem of realizing the joint ranks by the symmetric graph derivatives. In particular the fourth graph coefficients entering the three-brackets must satisfy holonomicity.
