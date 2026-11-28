# 三维尖锐球余项的无条件四阶平均界

设 $D(r)=\#\{v\in\mathbb Z^3:|v|\le r\}-4\pi r^3/3$。本记录给出
\[
\boxed{\quad \frac1R\int_R^{2R}\left|\frac{D(r)}{r}\right|^4dr
\ll_\epsilon R^\epsilon .\quad} \tag{1}
\]
等价地，平方半径变量上 $X^{-1}\int_X^{2X}|E(x)|^4dx\ll_\epsilon X^{2+\epsilon}$。由两个连续整数之间计数恒定且体积变动 $O(\sqrt X)$，同样有 $X^{-1}\sum_{X\le n\le2X}|E(n)|^4\ll_\epsilon X^{2+\epsilon}$。后式在全部整数平方半径 $n$ 上平均，区别于只取 $n=j^2$。本文未考证此四阶上界的文献优先权。证明是仓库研究推导。

用到的外部间距定理是 Robert–Sargos, *Three-dimensional exponential sums with monomials*, J. reine angew. Math. 591 (2006), Theorem 2，[论文](https://perso.univ-st-etienne.fr/rool6510/robert-2006-crelle.pdf)。对 $\alpha=1/2$ 或 $-1$，若四个整数 $m_i\asymp K$ 落在同一二进区间，满足 $|m_1^\alpha+m_2^\alpha-m_3^\alpha-m_4^\alpha|\le\delta K^\alpha$ 的四元组数至多 $O_\epsilon(K^\epsilon(K^2+\delta K^4))$。较一般的固定比例支集可切为有限个二进段，用范数三角不等式分别处理。下文取连续平均时使用固定光滑正权覆盖所需区间；控制大于 $1/T$ 的频差时用其 Fourier 变换的快降并作二进求和。

## 一维无权标量和的连续四阶矩

固定非负 $g\in C_c^\infty((0,\infty))$，写
\[
S_M(t)=\sum_{n\ge1}g(n/M^2)e(t\sqrt n),\qquad
S_0(t)=\int_0^\infty g(x/M^2)e(t\sqrt x)\,dx.
\]
$e(z)=\exp(2\pi i z)$。对 $M,T\ge1$ 和 $T\ge c_g M$（$c_g>0$ 可取固定小常数），
\[
 T^{-1}\int_T^{2T}|S_M(t)|^4dt\ll_{\epsilon,g}(2MT)^\epsilon M^4. \tag{2}
\]
若 $T\ge M^3$，在频率 $\sqrt n$ 上展开第四方，用定理的 $\alpha=1/2$，指数尺度为 $M$，有效 $\delta=(TM)^{-1}$。因此 $S_M/M$ 的四次矩为 $O_\epsilon((2MT)^\epsilon(1+M^3/T))$。

若 $c_gM\le T\le M^3$，令 $K=T/M\gg_g1$。对 $n$ 作标量 Poisson，换元 $y=\sqrt x$，再将光滑符号作 Fourier 反演，和[平方抽样证明](16-integer-radius-rms-target.md)中的同一个精确 Fresnel 积分给出
\[
 S_M(t)/M=\sum_{k\asymp K} e(t^2/(4k)) B_k(t)+O_A((TM)^{-A}).
\]
在此 $W(v)=v g(v^2)$，$|\partial_t^mB_k(t)|\ll_m K^{-1/2} T^{-m}$。驻相范围以外反复分部积分。先 Fourier 分离 $t/T$ 的慢变权，剩下的系数只有大小条件。用 $\xi=t^2$ 替换时间坐标，归一化权在长度 $\asymp T^2$ 的区间上光滑。对 $1/k$ 使用同一个间距定理的 $\alpha=-1$，此时有效 $\delta\asymp K/T^2$。乘以系数第四次幂 $K^{-2}$ 后得到 $O_\epsilon((2MT)^\epsilon(1+K^3/T^2))$，而 $K^3/T^2=T/M^3\le1$。当 $K$ 为比较常数时直接处理有限个整数。两个估计在 $T=M^3$ 配平。

最后，对 $|t|\le c_gM$，取 $c_g$ 小到所有非零 Poisson 对偶频率均远离驻点。零频恰为 $S_0(t)$，其余合计 $O_{A,g}(M^{-A})$。这些结论也适用于负 $t$。特别是 (2) 并未把 $t=0$ 处大小约 $M^2$ 的光滑主成分误算为振荡。

## 两个平方根之和的局部密度

将实轴分为长度 $1/R$ 的区间 $I$。记 $N_I$ 为满足 $\sqrt n+\sqrt m\in I$ 的有序对数，$n,m$ 取要处理的固定二进支集 $n,m\asymp M^2$。则对 $M\le R$ 有
\[
\sum_I (N_I-L)_+^2\ll_\epsilon R^\epsilon M^4,\qquad
L=\left\lceil C(1+M^3/R)\right\rceil . \tag{3}
\]
取上述 $g$ 在支集上至少为一；取非负 $\Phi\in C_c^\infty(\mathbb R)$ 在 $[-1,1]$ 上至少为一。设 $\mu=\sum_n g(n/M^2)\delta_{\sqrt n}$，$\mu_0(dy)=2y g(y^2/M^2)\,1_{y>0}dy$，$\Phi_R(x)=\Phi(Rx)$。$B=\Phi_R*\mu*\mu$ 在 $I$ 的每一点至少为 $N_I$，而 $B_0=\Phi_R*\mu_0*\mu_0$ 一致至多 $C M^3/R$，因为 $\|\mu_0\|_1\ll M^2$ 且密度的上界为 $O(M)$。Plancherel 给出
\[
\int_{\mathbb R}|B-B_0|^2dx
=R^{-2}\int_{\mathbb R}|\widehat\Phi(t/R)|^2
       |S_M(t)^2-S_0(t)^2|^2\,dt
\ll_\epsilon R^{-1+\epsilon}M^4 .
\]
在 $|t|\le c_gM$ 用前一节的差估计以及 $|S_M|+|S_0|\ll M^2$。在其余范围按 $|t|\asymp T$ 应用 (2)，$S_0(t)$ 本身对 $M|t|$ 任意幂衰减；$T>R$ 用 $\widehat\Phi$ 快降。每个 $I$ 长 $1/R$，故上述积分乘 $R$ 控制 (3) 左边。

这样对任意系数 $c_n$，都有
\[
\frac1R\int_R^{2R}\left|\sum_n c_ne(t\sqrt n)\right|^4dt
\ll L\left(\sum_n|c_n|^2\right)^2
  +R^\epsilon M^4\left(\sup_n|c_n|\right)^4 . \tag{4}
\]
具体地，把波和平方当作频率 $\sqrt n+\sqrt m$ 的线性和，时间核由 $O_A((1+R|x-y|)^{-A})$ 控制。按区间 $I$ 离散化后，这个核在区间指标上的卷积有界于 $\ell^2$。每个区间取前 $L$ 个有序对，Cauchy 给出第一项。其余有序对的系数乘积至多 $\sup|c_n|^2$，用 (3) 给出第二项。

## 壳展开的高分母部分

对 $\sqrt n/M$ 的一个固定光滑频段，
\[
F_M(r)=\sum_{n\ge1}\frac{a(n)}{\sqrt n}W(\sqrt n/M)e(r\sqrt n),\qquad
a(n)=r_3(n)/\sqrt n.
\]
当 $M\le R^{1/3}$，直接在四次矩展开中用第一节的原始平方根间距定理和 $|a(n)|\ll_\epsilon R^\epsilon$，归一化四次矩为 $O_\epsilon(R^\epsilon(1+M^3/R))=O_\epsilon(R^\epsilon)$。

现在 $R^{1/3}\le M\le R$。取
\[
Y=M^{3/2}/\sqrt R,\qquad 1\le Y\le M .
\]
[精确壳展开](../working/circle-method.md)和[大筛截断的均方证明](17-integer-radius-rms-unconditional.md)表明，若 $P_Y$ 保留精确光滑奇异级数中 $q\le Y$ 的项，则
\[
\frac1{M^2}\sum_{n\asymp M^2}|a(n)-P_Y(n)|^2\ll 1/Y,\qquad
\sup_{n\asymp M^2}|a(n)-P_Y(n)|\ll_\epsilon R^\epsilon .
\]
两式均无条件。前者使用 Farey 频率的普通大筛以及 $q\gg M$ 的快速截断，后者使用完全 Gauss 和的局部公式与除数界。在 (4) 中取 $c_n=(a(n)-P_Y(n))W(\sqrt n/M)/\sqrt n$。其平方系数和 $\ll1/Y$，上确界 $\ll_\epsilon R^\epsilon/M$。由于 $1+M^3/R\ll Y^2$，得到所舍分母的归一化连续四次矩为 $O_\epsilon(R^\epsilon)$。

## 低分母部分的对偶倒数间距

对 $q\asymp P\le 2Y$ 分段，仍用[精确 Fresnel 变换](16-integer-radius-rms-target.md)。记 $H=R/M$。按 $(q,4)$ 分成至多三组后，有限和成为
\[
\sum_{h\asymp P}\sum_{d\asymp N} b_{h,d}(r)e(hr^2/d),\qquad
N\asymp HP,\quad |(R\partial_r)^m b_{h,d}(r)|\ll_m H N^{-3/2}.
\]
每一 $(h,d)$ 出现次数有界；$q=1$ 包含在内。$q\le Y\le M$ 保证精确壳权 $V_{(q,4)}(q/\sqrt n)$ 只是 $W$ 中一个具有一致导数界的附加乘子。先在 $r/R$ 分离慢变权。固定 $h$，对 $r^2$ 作长度 $\asymp R^2$ 的平均，倒数 $1/d$ 在四次矩中的相对间距为 $\delta\asymp N/(hR^2)$。用 $\alpha=-1$ 的 Robert–Sargos 界，得到这一个 $h$ 的归一化 $L^4$ 范数
\[
\ll_\epsilon R^\epsilon H N^{-3/2}
\left[N^{1/2}+N\left(\frac N{h R^2}\right)^{1/4}\right].
\]
用三角不等式对 $h\asymp P$ 加总，二进块的代价为
\[
\ll_\epsilon R^\epsilon(1+\sqrt P\,H^{3/4}/\sqrt R).
\]
由 $P\ll Y=M^{3/2}/\sqrt R$ 及 $MH=R$，右侧为 $O_\epsilon(R^\epsilon)$。全部 $O(\log R)$ 个二进块可相加。因此每个 $1\le M\le R$ 的归一化四阶范数达到 $R^\epsilon$。

用宽度 $1/R$ 的光滑正空间核上下夹逼原尖锐球，将半径移动 $\pm1/R$ 吸收在 $W$ 中。体积变动除以半径是 $O(1)$；球变换的较小正弦项有界。对 $M>R$ 用三维反向 Poisson，物理壳的平方半径宽度为 $R/M<1$，剩余项逐点为 $O_{B,\epsilon}(R^\epsilon(1+M/R)^{-B})$。频段的 $L^4$ 范数三角不等式证得 (1)。

## 这一方法对更高矩的限制

即便假定 $2k$ 个 $\alpha$ 次幂的最优间距计数 $O_\epsilon(K^\epsilon(K^k+\delta K^{2k}))$ 对 $\alpha=1/2,-1$ 均成立，上述标量和的直接原侧只能覆盖 $T\gtrsim M^{2k-1}$，单次倒数变换只能覆盖 $T\lesssim M^{(k+1)/(k-1)}$。当 $k=2$ 二者恰交于 $M^3$。当 $k=3$，区间 $M^2\ll T\ll M^5$ 已经空出来。这解释了为什么将本证明中所有的“四”简单换成“六”不能给出逐点猜想。需要利用未在绝对间距计数中反映的相位信息，或额外的多尺度分解。
