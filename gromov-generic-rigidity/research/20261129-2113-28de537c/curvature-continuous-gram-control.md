# A continuous Gram frame with a smooth first endpoint

Suppose $f$ is locally $C^4$, $g$ is $C^2$, their entire first and second derivative Gram matrices agree, and the first and second columns of $f$ together span the target everywhere. On a connected domain the maps differ by one motion. No immersion is required. The argument below gives the missing Sobolev regularity of the continuous orthogonal comparison field before differentiating its orthogonality.

Choose a local frame minor and write $A$ for the unique continuous orthogonal map taking each $f_j,f_{jk}$ to $g_j,g_{jk}$. The linear differential system $L(x,D)A=0$ consists of
$$
 (\partial_i A) f_j=0,\qquad (\partial_i A)f_{jk}-(\partial_j A) f_{ik}=0.
$$
These follow by distributional differentiation of the column identities, cancellation using commuting derivatives, and the product rule with the prescribed smooth coefficients. Locally the coefficients of $L=\sum L_i(x)\partial_i$ are $C^2$. Constant left multiplications preserve the equations. Fix a center and replace $A$ by $B=A(0)^{\mathsf T}A$, so $B(0)=I$.

**Elliptic estimate on skew matrices.** Put $L_0=L(0,D)$. If a real unit covector $\xi$ and skew matrix $K$ satisfy the homogeneous symbol equation then $K f_j=0$ and $K f_{jk}=\xi_j\xi_k v$. The second assertion follows by first setting the nonzero component of $\xi$ in the curl equations and then using symmetry in $j,k$. Full span implies $K$ has rank at most one, impossible for a nonzero skew matrix. Compactness of the unit sphere and Fourier transformation therefore give, for compactly supported skew-matrix fields,
$$
 \|w\|_2\le C\big(\|L_0w\|_{H^{-1}(\mathbb R^n)}+\|w\|_{H^{-1}(\mathbb R^n)}\big).
$$

**Difference-quotient absorption.** Fix a small ball with a larger concentric working domain. For a coordinate displacement $h$, let $Z=B(\cdot+h)-B$, choose a smooth nonnegative cutoff $\chi$ in the ball equal to one in a smaller ball, and set $Y=\chi Z$. On every fixed compact subball, localized translates of $Z$ have $H^{-1}$ norm $O(|h|)$, by shifting the test function and using $B\in L^2$ on the larger domain. Orthogonality gives the pointwise inequality
$$
 |\operatorname{sym}Z|\le \sup|B-I|\, |Z|
$$
on the two translates by differencing $2\operatorname{sym}(B-I)=-(B-I)^{\mathsf T}(B-I)$. Consequently $\|L_0(\operatorname{sym}Y)\|_{H^{-1}}\le C\sup|B-I|\,\|Y\|_2$.

For clarity the variable-coefficient errors obey
$$
 \|L_0Y\|_{H^{-1}}
 \le C\max_i\sup|L_i-L_i(0)|\,\|Y\|_2 + C_\chi |h|.
$$
Indeed $LY=\chi\sum_i (L_i(x)-L_i(x+h))\partial_iB(x+h)+[L,\chi]Z$. A coefficient difference and its first derivatives are $O(|h|)$, so distributional integration by parts gives $O(|h|)$ for the first term. The cutoff commutator is a bounded $C^1$ multiplier applied to localized $Z$ in $H^{-1}$. Finally, write each $(L_i(0)-L_i)\partial_iY$ as a divergence with small sup-norm coefficient plus $(\partial_iL_i)Y$. The latter has $H^{-1}$ norm $O(|h|)$ because $\partial_iL_i$ is a bounded $C^1$ multiplier on the cutoff support. Constants multiplying the small oscillations are independent of ball radius; cutoff derivative bounds occur only in $C_\chi$. Applying the Fourier estimate to $\operatorname{skew}Y$, both oscillations can be made small enough to absorb, giving $\|Y\|_2\le C_\chi|h|$. The difference quotient criterion yields $A\in W^{1,2}_{\rm loc}$.

Now $K_i=A^{\mathsf T}\partial_i A$ is a legitimate almost-everywhere skew field. The equations imply $K_i f_j=0$ and symmetry of $K_i f_{jk}$ in the three source indices. The five-slot identity of curvature-real-pair-closure.md gives $K_i f_{jk}=0$ too. Full span gives $\partial_i A=0$, hence one constant motion.

This proves the smooth-first-end case of the regularity question. For two merely $C^2$ endpoints the coefficients involving $f_{jk}$ are only continuous. Their differences need not be $O(|h|)$ in multiplier norm, and their derivatives need not multiply $H^{-1}$ distributions. Writing the curl in divergence form avoids ill-defined products but leaves difference terms involving the modulus of continuity of the Hessian. The displayed absorption by itself does not settle that endpoint or furnish a counterexample.

## Resolution at two continuous derivatives by the full gradient estimate

The coordinator's constant-coefficient argument resolves the endpoint left open by the difference quotient proof above. Let $F_J=\partial^J f$ for positive orders through $k$, and suppose these columns form a full frame with the same Gram as those of $g$. Both maps may be $C^k$. More generally $f\in C^k$, $g\in W^{k,\infty}_{\rm loc}$ suffice whenever the measurable Gram isometry $A$ has sufficiently small essential oscillation on a neighborhood of every point. The argument works for any $k\ge1$.

Freeze the columns at the ball center. On an array of skew matrices $K_i$ let the linear map return $K_iF_J$ for $1\le |J|<k$ and $K_i F_{jK}-K_j F_{iK}$ for $|K|=k-1$. This map on the **whole gradient array** is injective. In the kernel, $K_i F_J$ for $|J|=k$ is symmetric in all $k+1$ source indices. Its pairing with another order-$k$ column is also symmetric in the latter $k$ indices and changes sign under exchanging the two blocks of $k$ indices with $i$ fixed. Conjugating the transpositions of $i$ with the first block by that exchange gives invariance under each transposition of $i$ with the second block. Full symmetry then forces the tensor to vanish. Pairings with lower-order columns vanish by skewness. Full frame gives $K_i=0$. Consequently the frozen map has a bounded constant left inverse on its image, applicable even to distributions.

On a ball of radius $R$, choose $Q$ to be the orthogonal polar factor of the ball average of $A$. For small oscillation the average lies near a single orthogonal matrix and is invertible. Put $Z=Q^{\mathsf T}A-I$, $S=\operatorname{skew}Z$, $P=\operatorname{sym}Z$. Then $S$ has zero mean and
$$
                 P=-Z^{\mathsf T}Z/2,\qquad
                 \|P\|_2\le C\operatorname{osc}(A)\|Z\|_2 .
$$
The exact identities for $Z F_J$ follow by subtracting the constant orthogonal comparison: they have derivative $Z F_{iJ}$ below top order and zero curl at top order. All these identities are in divergence form and use only bounded coefficients. Replacing $F_J(x)$ *inside* each divergence by $F_J(0)$ costs at most $C\max_J\operatorname{osc} F_J\,\|Z\|_2$ in the dual of $H^1_0(B)$ with the gradient norm. Replacing $Z$ by $S$ there costs $C\|P\|_2$. The lower order right sides have dual norm at most $CR\|Z\|_2$ by Poincaré. The constant left inverse therefore bounds $\|\nabla S\|_{H^{-1}}$ by $C(R+\operatorname{osc}F+\operatorname{osc} A)\|Z\|_2$. The mean-zero negative-norm Poincaré inequality on balls gives $\|S\|_2\le C_n\|\nabla S\|_{H^{-1}}$: solve $\operatorname{div}v=S$ with $v\in H^1_0$ and $\|\nabla v\|_2\le C_n\|S\|_2$ componentwise, and integrate by parts. Its constant is independent of the radius by dilation. There is no trace hypothesis on $S$. Absorbing the estimate for $S$ and that for $P$ gives $Z=0$ on the ball. Constant motions agree on overlaps by the full frame. For two $C^k$ maps the continuous Gram comparison supplies the required small oscillation automatically.
