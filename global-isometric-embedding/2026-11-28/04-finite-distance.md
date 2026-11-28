# What finite distance-matrix obstructions actually detect

Let $(M,g)$ be a closed connected smooth Riemannian manifold with distance $d$. Fix an integer $D$ and $K\ge0$. The following are equivalent.

1. There is a $C^{1,1}$ isometric immersion $F:M\to\mathbb R^D$ such that the image of every unit-speed geodesic has a $K$-Lipschitz unit tangent (on each geodesic segment).
2. For every finite labeled set of points $p_i\in M$ there exist $z_i\in\mathbb R^D$ satisfying, for $d_{ij}=d(p_i,p_j)$,
$$
 d_{ij}^2-\frac{K^2}{12}d_{ij}^4\ \le |z_i-z_j|^2\ \le d_{ij}^2 .
$$
Adding $|z_i-z_j|\ge c\,d_{ij}$ for fixed $c>0$ gives the corresponding characterization of embeddings with this global lower Lipschitz constant. Every smooth isometric embedding of a closed connected manifold admits some $K<\infty$ and $c>0$.

**Necessity and the constant.** Along a minimizing unit-speed geodesic write $v=(F\circ\gamma)'$. For an interval $I$ of length $r$,
$$
 r^2-\Big|\int_I v\Big|^2
 =\frac12\int_I\int_I|v(u)-v(w)|^2\,du\,dw
 \le \frac{K^2r^4}{12}.
$$
This calculation uses $|v|=1$. The upper bound on the chord follows from arc length. Compactness, injectivity and the uniform local lower chord estimate give a positive global $c$ for embeddings.

**Finite consistency.** Include a fixed basepoint, translate its image to zero, and constrain each remaining image to the compact closed Euclidean ball of radius $\operatorname{diam}M$. Constraints for each pair are closed. The finite intersection property gives a simultaneous map. Alternatively pass along nested finite subsets of a countable dense set by a diagonal subsequence, then use the upper Lipschitz bound to extend uniquely to $M$.

**Converse regularity.** The resulting map is 1-Lipschitz. On each short unit-speed minimizing geodesic the lower chord estimate implies that $v=(F\circ\gamma)'$ has norm one almost everywhere. For subintervals of length $r$ the identity above and the lower bound give
$$
 \int_I |v-v_I|^2\le K^2r^3/12,\qquad v_I=r^{-1}\int_I v.
$$
A comparison of averages of nested halves, using Cauchy–Schwarz and summing the geometric series, shows that $v$ has a Lipschitz representative, with a uniform constant $C K$. For clarity, intervals of length $r$ sharing an endpoint have average discrepancy at most a constant times $Kr$ if both sit in an interval of length $2r$; dyadic averages approaching any two Lebesgue points at distance $r$ then differ by $O(Kr)$. At almost every point of differentiability of this representative, $v(t+s)=v(t)+s v'(t)+o(|s|)$. The double-integral identity on $[t,t+r]$ gives the limit $|v'(t)|^2/12$ after division by $r^4$. Hence $|v'|\le K$ almost everywhere, which upgrades the Lipschitz bound to exactly $K$. Nonminimizing geodesic segments are covered by short ones.

In a relatively compact coordinate neighborhood, the geodesic with initial coordinate velocity $u$, $|u|=1$, differs at times $\pm t$ from the coordinate points $x\pm tu$ by $O(t^2)$ uniformly. The 1-Lipschitz property and the geodesic result therefore bound every centered coordinate second difference of $F$ by $C t^2$. Testing these differences against a compactly supported smooth function, passing to the limit, and using coordinate directions and their sums proves that every distributional second partial derivative is in $L^\infty$. Thus $F$ is $C^{1,1}$ locally. The infinitesimal lower and upper chord bounds give $|dF(v)|=|v|_g$ pointwise by this regularity, so $F$ is an immersion. The additional global lower bound enforces injectivity.

**Research implication.** With the constants quantified independently of the finite set, failure of these tests for all integer $K$ at one fixed metric would exclude even $C^{1,1}$ isometric immersions. Conversely, if a $C^{1,1}$ realization exists for that metric, the tests above cannot distinguish it from a smooth realization. For embeddings alone the pair of quantifiers may be taken as all positive integers $j$ with $K=j,c=1/j$. For fixed $j$, failing compact feasibility on the countable dense set already gives one finite obstruction. Formulating the finite problem as a positive semidefinite Gram matrix with rank at most $D$ is equivalent by the Euclidean Gram factorization.
