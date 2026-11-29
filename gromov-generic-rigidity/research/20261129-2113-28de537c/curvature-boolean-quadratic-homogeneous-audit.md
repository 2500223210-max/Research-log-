# Exact cutoff in the quadratic Boolean homogenization model

Write $z_0,\ldots,z_n$ for differential variables, $L=\sum_{i=1}^n z_i$, and
$$
 B=\mathbf R[z_0,\ldots,z_n]/(z_i^2-z_0z_i,\ 1\le i\le n,\ L^2).
$$
The $n+1$ quadratic generators are independent for $n\ge2$. Thus $\dim B_2=p=n(n+1)/2$. In the dual quadratic space choose a basis of their annihilator beginning with $y_0^2$, and dehomogenize the rest at $y_0=1$ to obtain $q=p-1$ ordinary quadrics $f$. The dehomogenized constant-augmented two-frame is independent, since the value, gradient and Hessian of a quadratic determine it. The differential $df(0)$ has rank $n$: the conditions on its homogeneous matrix entries are $H_{ii}=H_{0i}$ and $\sum_{i,j>0}H_{ij}=0$, so arbitrary $H_{0i}$ are realized using a mixed entry to enforce the sum. Factors of two in the homogeneous Hessian pairing are common conventions and do not affect these conclusions.

For a scalar $u$ put $U(y)=y_0^2u(y'/y_0)$. At a point of the section the linear equivalence between $(u,du,D^2u)$ and the ordinary homogeneous Hessian $D^2U$ follows from Euler and the chain rule; the distinguished basis element $y_0^2$ changes only the value on the section. Thus ordinary row inclusion for $(du,D^2u)$ means $D^2U$ belongs to the *constant* homogeneous Hessian subspace. Derivatives of the same condition along the section through order $D-2$ are equivalent to all ambient derivatives through that order by homogeneity. In particular $D^D U(e_0)$ is annihilated by the degree-$D$ part of the ideal. In the graded dual it is a functional on $B_D$. Euler gives $i_yD^jU=(3-j)D^{j-1}U$, hence $i_{e_0}^{D-2}D^DU(e_0)=0$ for $D\ge3$. It is therefore enough that $z_0^{D-2}B_2=B_D$. When this holds the top tensor vanishes, and repeated Euler contraction down to $D^3$ kills all higher data. A matched homogeneous quadratic then gives the entire scalar jet. Openness on the full ordinary jet space follows from attaining the universal minimum $q+1$ of the finite row kernel.

## The elementary Boolean calculation

Before the last relation, degree $j$ identifies, by evaluation at $(1,x)$, with the space $V_j$ of functions of Boolean polynomial degree at most $j$ on $\{0,1\}^n$. The squarefree basis and its independence follow from triangular subset evaluation. Multiplication by $z_0$ is inclusion, while $L^2$ gives multiplication by $w^2$, $w=\sum x_i$. Consequently $B_D=V_D/(w^2 V_{D-2})$. For $D\ge n+1$ this is one-dimensional: already $V_{n-1}$ is a hyperplane missing the only possible kernel function $\mathbf1_{\{0\}}$, whose squarefree representative has degree $n$. This improves the proposed stabilization bound by one without further work.

For $n\ge4$ there is a stronger statement:
$$
 z_0^{n-3}B_2=B_{n-1}.
$$
Both spaces have dimension $p$: multiplication by $w^2$ is injective on $V_{n-3}$, and $\dim V_{n-1}-\dim V_{n-3}=\binom n2+n$. To prove injectivity of the map, write $q=w^2 v$ with $q\in V_2$, $v\in V_{n-3}$. Since $q(0)=0$, write $q=\sum a_i x_i+\sum_{i<j}b_{ij}x_ix_j$. For $t=n-2,n-1,n$ and a subset $S$ of size $t$ the alternating subset sum of $v$ vanishes by degree. With $H_t=\sum_{d=1}^t1/d$ it is
$$
 0=v(0)-\frac{H_t}{t}\sum_{i\in S}a_i+
 \frac{H_t-1}{t(t-1)}\sum_{i<j\in S} b_{ij}.
$$
Indeed $1/w^2=\int_0^1 z^{w-1}(-\log z)\,dz$. For a fixed single index the alternating sum on the remaining indices gives $-\int_0^1(1-z)^{t-1}(-\log z)\,dz=-H_t/t$; for a pair it gives the difference of the analogous integrals at $t-1,t$, equal to the stated positive coefficient. The single-index integral follows by integrating the finite geometric sum $(1-(1-z)^t)/z$.

With $t=n-2$ write the complement as $\{i,j\}$. The pair sum on $S$ is the total minus row $i$ minus row $j$ plus $b_{ij}$, while the single sum on $S$ is total minus $a_i+a_j$. Hence $b_{ij}=u_i+u_j$ for suitable scalars, absorbing a constant equally. The identity at $t=n-2$ and $n-1$ now says that the subset sums of $-H_t a_i+(H_t-1)u_i$ depend only on $t$. Swapping one index shows the summands are constant across $i$. Taking both distinct $H_t$ forces all $a_i$ equal and all $u_i$ equal. Therefore away from zero $v=c+d/w$. Its alternating subset sums are $v(0)-c-d H_t$ for $t=n-2,n-1$, forcing $d=0,v(0)=c$. Hence $q=cw^2$, exactly the zero class in $B_2$, as needed.

At $n=3$ it suffices to use $D=3$: $B_3$ has dimension four. The four functions $1,x_i$ span its image modulo $w^2 V_1$. In fact any $q=c_0+\sum a_i x_i$ belonging to $w^2 V_1$ has $c_0=0$; writing the second factor $b_0+\sum b_i x_i$, evaluation on singletons, pairs, and the triple gives $a_i=b_0+b_i$, $2b_0+3(b_i+b_j)=0$, and $6b_0+8\sum b_i=0$. These force $b_i=b_0=0$. For $n=2$, $q=2$ and the full ordinary two-frame reduces to an invertible horizontal graph with no normal slots, so the scalar cutoff is three.

Conversely, in this model any functional on $B_D$ vanishing on $z_0^{D-2}B_2$ gives a normalized $D$-jet. Define the lower tensors from it by repeated Euler contraction down to order three, then set all lower tensors to zero. The final contraction identity is precisely the stated annihilation. These Taylor tensors satisfy the homogeneous Euler equation through order $D-1$; restricting to $y_0=1$ and rehomogenizing preserves them by uniqueness of the normal-derivative recursion. Constant-coefficient membership in the ideal is preserved by all contractions. In particular at $D=n-2\ge3$ the dimension $\dim B_D=\binom n3+\binom n2>p$ forces a residual jet. The same dimension inequality holds for $3\le D\le n-2$ by unimodality of $\binom{n+1}{D}$. Thus the sharp full cutoff *at this model*, among orders at least three, is $\max(3,n-1)$. This is not an assertion of optimality among all ordinary graphs.
