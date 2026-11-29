# Pure top-jet descent for an ordinary finite Gram branch

Work in an immersed graph chart, fixing the first derivative when varying higher jets. Along a smooth branch over an open set of free first-end jets, write the candidate second fundamental form $h'$ in a smooth orthonormal normal frame. Assume its Gauss equation agrees identically with that of the true $h$ and that its Codazzi equation has some skew normal connection for *every* one-step graph prolongation. Require the ordinary Hessian regularity of both forms: on an open of covectors $\xi$ their restrictions to $U=\ker\xi$ are onto their normal spaces, and the hyperplane restrictions distinguish the true span $H$. In the subcritical target these are generic tests. For a finite actual Gram correspondence, genericity of every sheet follows on the irreducible image of (metric,Gram): a proper bad subset cannot dominate the metric base under a generically finite map. One cannot impose the same assertion on arbitrary formal Gauss factorizations.

Suppose $h'$ is represented using graph jets through order $t\ge2$. Vary the free $(t+1)$-st graph layer by $v\xi^{t+1}$. In Codazzi the new coefficient of the derivative of $h'$ is $\xi_i k_{jl}$ with $k=d_{\rm top}h'[v\xi^t]$. For $t\ge2$ the tangent connection is fixed in this variation. Subtraction of the Codazzi systems from two lifts gives
$$
 \xi_i k_{jl}-\xi_j k_{il}=A_i h'_{jl}-A_j h'_{il}
$$
for skew $A_i$. No differentiable choice of the normal-connection solution is needed since this is affine in the last layer. For $i,j,l\in U$, $A_i h'_{jl}=A_j h'_{il}$. The five-slot tensor obtained by pairing with $h'_{ab}$ for $a,b\in U$ is symmetric in its first three slots, symmetric in its last two, and skew in the two pairs. Conjugating the symmetry of the first slots by pair exchange gives full symmetry, hence zero. Surjectivity on $U$ forces $A_i=0$ for $i\in U$. Choosing $e$ with $\xi(e)=1$ and taking $j\in U$, arbitrary $l$, now yields
$$
 k=A_e h'+w\xi^2 .
$$

For $t>2$ vary the common Gauss identity in that same pure direction of the $t$-jet. The true $h$ is fixed. At $(e,x,e,y)$ for $x,y\in U$ the skew part cancels and gives $\langle w,h'(x,y)\rangle=0$. Thus $w=0$. The Gram of $h'$ is independent of the top graph variables: each pure variation is a normal rotation and pure powers on an open of covectors span. On a local product neighborhood descend the Gram one order, use a nonzero normal minor to reconstruct a smooth orthonormal representative depending just on the lower jets, and transform the skew connection in its Codazzi equations. Equivalently along holonomic variations the old and new representatives differ by a smooth orthogonal gauge whose derivative is skew. The universal one-prolongation hypothesis persists, permitting induction to $t=2$.

At $t=2$ the change of true second fundamental form is $v_\perp\xi^2$, where $v_\perp$ ranges over every true normal. The same four Gauss slots give
$$
 \langle w,h'(x,y)\rangle=\langle v_\perp,h(x,y)\rangle,\qquad x,y\in U .
$$
It follows that $H|_U\subset H'|_U$; the common normal rank yields equality. Varying $\xi$ on the ordinary open and using hyperplane-pencil separation gives $H'=H$ (finite fixed witness hyperplanes may equally be used on the common open). Write $h'=Lh$ with invertible $L$. In the same second-jet variation the restriction to $U$ gives $(\delta L-A_eL)h|_U=0$, so $\delta(L^\top L)=0$. Pure directions span again, and $L^\top L$ depends only on first jets. With these lower jets fixed, Gauss is polynomial in the freely varying Hessian on an open, hence identical for arbitrary Hessians. Set only $h_{11}=u,h_{22}=v$ nonzero to get $\langle(L^\top L-\mathrm{Id})u,v\rangle=0$ for every pair of normal vectors. Therefore the normal Gram equals the true one, and adding the common tangent Gram gives equality of the full ordinary two-frame Gram.

This is a branch-identity argument. A wrong finite sheet may pass Gauss and Codazzi at isolated jet values. If it persisted on an open set of one-step raw prolongations, the above proof would force it to be the true sheet. For a finite algebraic correspondence its failure-to-exclude locus is thus lower-dimensional after projection on the ordinary regular chart. No Gauss-only or single isolated-jet determination is claimed.
