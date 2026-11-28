# Smooth realizations built from functions of at most two projective coordinates

For $n\ge3$, an isometric immersion of the unit round $\mathbb{RP}^{n}$ whose Euclidean coordinate functions each depend on at most two of the $n+1$ standard homogeneous coordinates on the unit sphere needs at least
$$
\binom{n+1}{2}+\lceil n/2\rceil
$$
Euclidean dimensions. This allows arbitrary smooth nonlinear functions in each pair and any fixed orthogonal change of ambient axes before the coordinate condition is imposed. It uses the unit sphere representatives $x\sim -x$. The assertion does not bound general smooth maps involving three or more homogeneous coordinates per scalar component.

Group the target into mutually orthogonal blocks $\Phi_{ij}(x_i,x_j)$ of dimension $r_{ij}$ and singleton functions of $x_i$. Constant functions may be dropped. Each pair block is even under joint sign reversal. At the coordinate point $e_j$, the derivative in the unit tangent direction $e_i$ is entirely contributed by the $(i,j)$ block: all other contributing terms are evaluated at their simultaneous zero and have zero first derivative by parity. Thus $r_{ij}\ge1$ for every pair.

Fix $i$. On the equatorial sphere $x_i=0$, the vector $e_i$ is tangent and orthogonal to the equatorial tangent space. Write $A_j(t)=\partial_i\Phi_{ij}(0,t)$ using the evident ordering of the two slots. These are odd vector functions and
$$
\sum_{j\ne i}|A_j(x_j)|^2=1,\qquad \sum_{j\ne i}x_j^2=1 .
$$
Since at least three variables remain, this forces $|A_j(t)|^2=t^2$. Indeed put $H_j(z)=|A_j(\sqrt z)|^2$. All $H_j(0)=0$, all $H_j(1)=1$. On the interior simplex, perturb two entries with opposite increments: the two derivatives agree. With a third entry taking up the remainder, the derivatives are constant throughout $(0,1)$, and the endpoints fix the constant to one.

For a vector $v$ tangent to this equator, isometry gives
$$
\sum_{j\ne i}\langle A_j(x_j),\partial_j\Phi_{ij}(0,x_j)\rangle v_j=0 .
$$
Hence the vector of coefficients is a multiple of $(x_j)_{j\ne i}$. Each coefficient is even in $x_j$, being a product of two odd functions. Reversing exactly one of at least two nonzero coordinates forces its coefficient to vanish. This applies to every argument $0<|t|<1$, and extends by continuity to the endpoints. If $r_{ij}=1$, the nonvanishing of $A_j(t)$ now implies that $\Phi_{ij}(0,t)$ is constant. Interchanging the two coordinates also shows that $\Phi_{ij}(t,0)$ is constant.

Call an index covered if it supports a singleton, or is an endpoint of a block with $r_{ij}\ge2$. If $i,j$ are both uncovered, the coordinate projective line supported on $\{i,j\}$ maps into an affine line: every other block is constant on this circle by the last paragraph, and the $(i,j)$ block is scalar. A smooth real-valued function on the circle has a critical point, contradicting immersion. Thus at least $n$ of the $n+1$ indices are covered. Beyond the compulsory one coordinate for each pair, any one additional target coordinate covers at most two indices, proving the bound.

## A related equivariant test

Even without the pair-function hypothesis, if the entire realization were equivariant under all coordinate sign changes (acting orthogonally in the target after translating the fixed center of this finite group), the tangent representations at the coordinate points would force each two-index sign character into the target. At dimension $\binom{n+1}{2}$ all target components are then single copies of these characters. The subgroup fixing a coordinate projective line pointwise leaves only its corresponding one-dimensional character space in the target. Immersion fails along that line. This latter argument is topological and does not require the round metric. Intrinsic sign symmetries alone do not supply ambient equivariance.
