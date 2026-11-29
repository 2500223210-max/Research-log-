# A single mixed coordinate kills the excess critical modes

Let $q=p-n+1$, $p=n(n+1)/2$, $n\ge4$. Let $a_1,\ldots,a_q$ be a generic real critical character core as in curvature-sparse-characters-critical-degree.md, and put
$$
f_\epsilon=(e^{a_1y}+\epsilon e^{by},e^{a_2y},\ldots,e^{a_qy}).
$$
This is a projection of $q+1$ characters, followed if needed by an invertible target change. Infinitesimal metric rigidity is invariant under the latter by the inverse transpose action on variations. Generic $b$ and sufficiently small nonzero real $\epsilon$ give a finite ordinary metric-jet witness with precisely the unavoidable kernel. For $n=3$ the unmixed critical core already suffices.

Use $T,K,H=K\ker T$ and $M(\lambda)c=\lambda\odot Tc-Kc$ as in the critical note. Choose a right inverse $C$ of $T$ and set $\pi:S^2\to S^2/H$. The generic critical tuple has $H$ free of nonzero complex forms of rank at most two, simple frequencies, and only finitely many excess frequencies. Every excess mode has full coefficient support. Moreover the affine quadratic moment locus
$$
\{s:\ (s,s^2)=(Tc,Kc)\text{ for some }c\}
$$
consists only of $0,a_1,\ldots,a_q$. Indeed for support up to $n$ the rank of $Kc$ equals support size, and for larger support the exponent variation of $(T,K)$ is submersive at fixed $c$ on the generic affine-span locus. The condition $Kc=(Tc)^2$ then has codimension $p$ exceeding the affine coefficient parameter count $q<p$. Also no excess frequency equals $2a_1$: after fixing $a_1$ and $\lambda=2a_1$, the other $q-1\ge n+1$ active exponents still affinely span, and the same submersion gives cost $p>q-1$. These claims are simultaneous generic conditions.

For a fixed excess $\lambda$, let $s=\lambda-a_1$. It lies outside the moment locus, since $a_1$ and $a_1+a_j$ for $j\ne1$ are already simple Killing frequencies. We claim that for generic $\mu$,
$$
(\mu-s)\odot s\notin\operatorname{im}M(\mu).
$$
To see this suppose inclusion holds generically, set $\mu=t\xi$, and solve modulo $H$ for $v=Tc$ using
$$
\pi(t\xi\odot(v-s)-KCv+s^2)=0.
$$
The linear map $v\mapsto\pi(\xi\odot v)$ is injective for every nonzero complex $\xi$. A left inverse gives $v=s+O(t^{-1})$ for generic fixed $\xi$ and large $t$, and then $s^2-KCs\in H+\xi\odot V$. The affine space $s^2-KCs+H$ has finite intersection with the complex rank-two cone: its projective closure has no point at infinity on that cone, and a projective set contained in an affine chart is finite. If it did not contain zero, its finitely many nonzero points could be divisible by only finitely many projective linear factors $\xi$. Thus $s^2-KCs\in H$, contradicting the moment test. The claimed generic noncontainment follows from the ordinary augmented-matrix rank test. Choose real $b$ so this holds simultaneously at $\mu=b+s$ for all excess frequencies, with $M(\mu)$ of full column rank.

The derivative of the strain at $\epsilon=0$ on the excess mode $W_i=c_i e^{(\lambda-a_i)y}$ is the tensor $c_1 e^{\mu y} b\odot s$. The distinct excess frequencies give distinct $\mu$. Each tensor fails the constant-coefficient compatibility equations for the base system already at a finite jet. Explicitly there is a polynomial row $R(D)$ satisfying $R M=0$ and $R(\mu)(b\odot s)\ne0$, by appending the forcing column and expanding a nonzero $(q+1)$ minor along its last column. For a linear combination isolate this particular $\mu$ by an additional scalar polynomial in $D$ which vanishes at the other finite frequencies and is one at $\mu$. Evaluation at a single marked point now gives an independent obstruction for each non-Killing frequency. Keeping conjugate frequencies yields the same rank over the reals.

For precision about top-order slack use the reduced first-order operator in the ordinary varying tangent/normal splitting: write $V_i=\langle f_{\epsilon,i},W\rangle$ and solve the normal coefficient uniquely using a fixed full Hessian frame minor, yielding a smoothly varying first-order system on the $n$ covector components $V_i$. At $\epsilon=0$ this is equivalent to the constant reduced system above after the fixed invertible pointwise change of variables. Choose finite prolongation $L$ large enough that its kernel is exactly the Killing plus excess finite modes at zero (complex-free homogeneous symbol and the finite stabilization argument in curvature-subcritical-character-infinitesimal-witness.md), and so every displayed polynomial compatibility obstruction fits inside the prolonged metric rows. A first-order lift of any such state in the varying reduced system would give a lift $\dot W$ solving the full inhomogeneous linearized strain to the same order, by the smooth normal pivot; arbitrary pure top normal slots do not affect that lift. The polynomial rows disprove any lift of a nonzero combination of excess modes modulo the Killing space. The Killing states lift along $f_\epsilon$ by differentiating its exact ambient motions. Elementary finite matrix perturbation therefore raises rank by the entire excess dimension: after splitting the invertible rank block at zero, the derivative of the remaining block on the excess kernel has full column rank modulo the zero-order image. This yields the asserted finite ordinary witness for nonzero sufficiently small real $\epsilon$, by the same mixed/ordinary top-slot comparison as in that note.

The proof does not need intersection bounds for the characteristic curve of the larger unprojected tuple. The finite two-Gram and one-prolongation descent of the preceding note apply in this one higher target dimension.
