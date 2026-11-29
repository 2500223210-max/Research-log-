# Four-jet compatibility and the visible cubic freedom

For a maximal-target frame put $p=\binom{n+1}{2}$ and $q=p-1$. Write its scalar row condition as $T_a u=0$, $1\le a\le n+1$, with the principal quadrics spanning $I\subset S^2V$ and with smooth coefficients in a full-frame chart. Fix $j^2u=0$. The third derivative $U$ is then subject precisely to the $n(n+1)$ order-three conditions dual to $I\otimes V\to S^3V$. The order-four conditions have the form
$$
M W+L U=0,\qquad M:S^4V^*\longrightarrow I^*\otimes S^2V^*.
$$
Here $W$ is the fully symmetric fourth derivative, and $M^*$ multiplies quadrics. $L$ includes derivatives of the operator coefficients. Derivatives of the basis used to define the equations can change $L$ without affecting the following bound. For each allowed $U$, the sole obstruction is its image under $L$ in the cokernel of $M$. Thus, for every choice of the higher coefficients, the space of cubic derivatives of actual solution four-jets with zero two-jet has dimension at least
$$
\dim S^3V-\operatorname{rank}(I\otimes V\to S^3V)
-\dim\ker(I\otimes S^2V\to S^4V).
$$
Here “solution four-jet” means the PDE and its first two derivatives hold at the marked point, without a local solution assumption.

## The budget on a generic symbol

For $n\ge6$, a generic $I$ of dimension $n+1$ has precisely $p$ independent degree-four relations, the elementary skew (Koszul) relations, and has no degree-three relations. To verify both assertions choose the squares $x_i^2$ and $L^2=(\sum x_i)^2$. Among the coordinate squares the only degree-four duplications are $x_i^2x_j^2$, yielding $\binom n2$ skew relations, and there are no degree-three duplications. Modulo these squares it remains to multiply by $L^2$ from degrees one and two. In degree two the resulting matrix, up to a common factor, takes an edge weighting to its total on each four-set. If these sums vanish, exchanging $i$ for $j$ gives zero for the sum of $w_{ia}-w_{ja}$ over every three-set of the remaining vertices. There are at least four remaining vertices, so all differences coincide and are zero. Hence all edge weights coincide, and the original four-set equation kills the constant. In degree one the corresponding three-set sums of singleton weights likewise imply zero. In adding $L^2$, a degree-four relation therefore has its coefficient of $L^2$ in the span of the $n$ coordinate squares. Subtract the $n$ new skew relations. The old count gives $\binom n2+n=p$. All assertions transfer by nonzero minors, since the skew relations exist for every independent list.

Consequently the displayed lower bound for $n\ge6$ is
$$
\binom{n+2}{3}-n(n+1)-p=\frac{n(n+1)(n-7)}6 .
$$
For $n\ge8$ every ordinary jet over this generic two-symbol admits a four-jet with zero two-jet and nonzero cubic derivative, regardless of the actual higher derivatives of the first end. No nonzero affine coordinate combination can provide that jet, by independence of the ordinary two-frame. Such generic symbols are realized by graphs with arbitrary independent normal Hessians forming a basis of $I^\perp$. For $n=7$ the dimensions balance. This argument gives neither generic elimination nor failure at equality. It concerns the scalar row PDE and does not provide an isometric partner.

## Why the special symbol can eliminate cubics

Take $I$ to contain all $x_1x_i$ and the Euclidean Laplacian symbol, and choose the normal quadratic components of $f$ with constant Hessians spanning $I^\perp$. The horizontal components are $F_i=x_i+c_ix_1x_i$ for $i>1$ and $F_1=x_1+c_1x_1^2/2$, with distinct $c_i$. For a scalar jet satisfying row inclusion through the required orders, let $a$ be the row coefficients, obtained from the full-frame minor, and write $a_H$ for the horizontal entries. For any quadratic component $f^\alpha$, its gradient equals its constant gradient plus $(\mathrm{Hess}\, f^\alpha)x$. Subtracting the common Hessian combination contracted with $x$ from the gradient combination gives $a_H=\nabla u-(\mathrm{Hess}\,u)x$ to the orders used below: for jet cutoff $D$, the gradient residual through degree $D-2$ vanishes, as does the Hessian residual through degree $D-2$. In particular if a first nonzero homogeneous term $U_l$ has $l+1\le D$, the degree $l-1$ coefficient of $a_H$ is $(2-l)\nabla U_l$ and all its lower coefficients vanish. Applying the mixed Hessian rows and the Laplacian first gives $\partial_{1i}U_l=0$ and $\Delta U_l=0$. At the next degree one gets
$$
\partial_{1i}U_{l+1}=(2-l)c_i\partial_i U_l.
$$
Exchanging the outer derivative indices then kills every mixed derivative of $U_l$. For $l\ge3$ its surviving pure powers have linearly independent Laplacians, hence $U_l=0$. This proves the observation for $D=4,l=3$ and all targets with the stated full graph frame. Subtargets with fewer horizontal variables can instead be obtained by discarding components while keeping independent ordinary rows: any solution also satisfies the larger system and its two-jet determines its retained affine combination. Generic transfer from a witness with minimal full kernel follows by an open minor test. Transfer of projected minimality also works on a chart of constant nuisance rank; projected minimality at this special pencil alone supplies no such chart, and the positive cubic lower bound above rules it out on the generic maximal-target chart when $n\ge8$.
