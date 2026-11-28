# 平方半径壳的精确方差及有限尺度饱和

研究日期 2026-11-28。以下为推导，未作优先权主张。记 $e(x)=\exp(2\pi i x)$，$f(n)=r_3(n)/\sqrt n$，$S_H(n)=\sum_{1\le j\le H}(f(n+j)-2\pi)$，其中 $H$ 为正整数。令 $u(x)=\{x\}(1-\{x\})$，$b(d)$ 在奇数、$d=2\pmod4$、$4\mid d$ 时依次为 $1,-1,7$。

**结论一。** 固定 $H$ 时，无权自然均值存在且为
$$
 V(H)=\lim_{T\to\infty}\frac1T\sum_{n\le T}|S_H(n)|^2
 =\frac{32\pi^2}{7\zeta(3)}\sum_{d\ge1}\frac{b(d)}{d}u(H/d).
$$
特别地 $V(H)\sim 32\pi^2\log H/(21\zeta(3))$。这和把相邻壳层的波动看作独立变量时所得的线性增长有数量级差别。

**结论二。** 设 $W\ge0$ 为定光滑权，紧支于 $(1,2)$，$I_W=\int W>0$。当 $1\le H\le T$，取 $Q=\lfloor\sqrt T\rfloor$，令 $V_Q(H)$ 表示下文式 (2) 的非负截断，则
$$
 \frac1T\sum_n W(n/T)|S_H(n)|^2
 = I_W V_Q(H)+O_W(1+\sqrt{V_Q(H)}).
 \tag{1}
$$
特别地，当 $T\to\infty$、$H\to\infty$ 且 $H\le T$ 时，左边渐近于
$ I_W\,32\pi^2\log\min(H,\sqrt T)/(21\zeta(3))$。选择固定的光滑覆盖权，得到
$$
 \#\{T\le n\le2T:|S_H(n)|\ge\lambda\}
 \ll T\frac{\log(2+\min(H,\sqrt T))}{\lambda^2}.
$$
例如当 $H=o(\sqrt T)$ 时这里给出 $\log H$ 的尺度。取 $H$ 很大时出现的 $\log\sqrt T$ 饱和来自实际的频率分辨率。此例外计数仍允许单个指定半径发生大偏差。

## 无限频谱

记 $G(a,q)=\sum_{v\bmod q}e(av^2/q)$。三维格点模 $q$ 的各陪集在膨胀球中渐近等密，经分部求和得 $f(n)$ 在既约频率 $a/q$ 的系数 $c_{a/q}=2\pi G(a,q)^3/q^3$（用 $e(-an/q)$ 合成）。$q=1$ 对应均值 $2\pi$。这些系数确实穷尽二阶矩。Choi–Kumchev–Osburn 的二阶矩经分部求和给出
$\lim T^{-1}\sum_{n\le T} f(n)^2=16\pi^4/(21\zeta(3))$。若 $w(q)$ 在上述三个余数类分别为 $1,0,8$，则完整二次 Gauss 和的模长给出
$$
 \sum_{q,a}^*|c_{a/q}|^2=4\pi^2\sum_q\frac{w(q)\phi(q)}{q^3}
 =4\pi^2\frac43\frac67\frac{\zeta(2)}{\zeta(3)}
 =\frac{16\pi^4}{21\zeta(3)}.
$$
展开有限投影的均方平方即得均方近似；固定整数平移保持该逼近（端点由 $f(n)\ll_\epsilon n^\epsilon$ 控制）。因此令 $D_H(x)=\sum_{j=1}^H e(jx)$，
$$
 V_Q(H)=4\pi^2\sum_{2\le q\le Q}\frac{w(q)}{q^3}
       \sum_{a\bmod q}^{*}|D_H(a/q)|^2,\qquad
 V(H)=V_\infty(H).
 \tag{2}
$$

## 壳宽与模数的算术关系

对 $d\ge1$ 按 $1,\dots,H$ 在模 $d$ 各类出现次数计数。若 $r$ 为 $H\bmod d$ 的最小非负代表，正交性给出 $\sum_{a\bmod d}|D_H(a/d)|^2=H^2+r(d-r)$。据此，对 $q>1$，Möbius 反演将 $(2)$ 中的内和化为
$\sum_{d\mid q}\mu(q/d)d^2 u(H/d)$。现在写 $q=dk$，有
$$
 \sum_{k\ge1}\frac{\mu(k)w(dk)}{k^3}
 =\frac{8b(d)}{7\zeta(3)}.
$$
原在有限 $Q$ 下内和只至 $Q/d$，补全误差至多
$O(\sum_{d\le Q}d^{-1}(d/Q)^2)=O(1)$。故
$$
 V_Q(H)=\frac{32\pi^2}{7\zeta(3)}
 \sum_{d\le Q}\frac{b(d)}d u(H/d)+O(1). \tag{3}
$$
固定 $H$ 时 $u(H/d)\le\min(1,H/d)$ 使所有交换绝对收敛，从而 $Q=\infty$ 时 (3) 无误差。也给出 $V_Q(H)\ll\log(2+\min(H,Q))$，对 $Q\ge H$ 还能由 (2) 和全部剩余类的能量直接得 $0\le V(H)-V_Q(H)\ll H/Q$。

令 $M=\min(H,Q)$。在 $Q=\infty$ 或 $Q=\lfloor\sqrt T\rfloor, H\le T$ 两种情形都有 $M\gg H^{1/2}$。对任何固定 $0<\delta<1/4$，保留 $H^\delta\le d\le\min(M,H^{1-\delta})$，其余 $d\le M$ 对带权和至多贡献 $O(\delta\log H+1)$，而 $d>H$ 总贡献 $O(1)$。在保留范围的每个二进块 $d\asymp D$，每个模 4 类上 $hH/d$ 的指数和对固定 $h\ne0$ 有幂次节省。实际取 $k>2/\delta$，第 $k$ 导数量级为 $\lambda\asymp_{k,h}H D^{-k-1}$（模 4 类改参只改常数）。Heath-Brown 的第 $k$ 导数定理给出相对界
$$
 D^\epsilon\big(\lambda^{1/(k(k-1))}
 +D^{-1/(k(k-1))}
 +(D^k\lambda)^{-2/(k^2(k-1))}\big).
$$
这里 $D^k\lambda\asymp H/D\gg H^\delta$ 且 $\lambda\ll H^{-1}$。同样估计对部分和成立，短于 $D^{1-\eta}$ 的段用平凡界，其余的段可选足够小的定 $\eta>0$ 不损失节省。通过分部求和可加上 $1/d$ 权，有限三角多项式一致逼近连续周期函数 $u$。由 $\int_0^1u=1/6$、$b$ 的模 4 均值为 2，先令逼近误差和 $\delta$ 任意小，得到 (3) 中的和为 $(1/3+o(1))\log M$。

## 有限尺度转移

用仓库的 [平方半径有理频率近似](../rational-approximation.md) 的已证公式 (1)。记
$Y_n=(N(n)-4\pi n^{3/2}/3)/\sqrt n$，
$B_{a/q}=c_{a/q}/(1-e(a/q))$，
$P_Q(n)=\sum_{2\le q\le Q}\sum_a^* B_{a/q}e(-an/q)$。
当 $Q=\lfloor\sqrt T\rfloor$ 时，$E_n=Y_n-P_Q(n)$ 在 $n\asymp T$ 的归一化均方有界。所需的具体有界区间如 $[T,3T]$ 可用有限多个尺度 $T'\asymp T$ 的光滑权覆盖。若 $Q$ 与 $\lfloor\sqrt{T'}\rfloor$ 相差常数倍，两个多项式之间的均方为 $O(1)$：频率间隔 $\gg1/T$ 的大筛上界（或逐频 Schur 求和）与 $\sum_{q\asymp\sqrt T}\sum_a^*|B_{a/q}|^2\ll1$ 即可。因此无需权的平移一致性假设。

$N(m)-N(m-1)=r_3(m)$ 给出
$$
 f(m)-2\pi=Y_m-Y_{m-1}+
 (1-\sqrt{1-1/m})Y_{m-1}+O(1/m).
$$
漂移项内的 $E_{m-1}$ 经 Minkowski 不等式，均方根至多 $O(H/T)=O(1)$。$P_Q(m-1)$ 部分，用系数 $1-\sqrt{1-1/m}$ 在 $m\asymp T$ 上单调且 $\ll1/T$，分部求和给出绝对逐点界
$$
 \ll \frac1T\sum_{q\le Q}\sum_a^*
 \frac{|B_{a/q}|}{|1-e(a/q)|}
 \ll T^{-1}\sum_{q\le Q}q^{-3/2} q^2\ll T^{-1}Q^{3/2}.
$$
两端的 $E_{n+H},E_n$ 同样均方根有界。于是 $S_H(n)$ 在所述权下与 $P_Q(n+H)-P_Q(n)$ 的均方根距离为 $O_W(1)$。

差多项式的系数为 $B_\alpha(e(-H\alpha)-1)$，绝对值至多 $2|B_\alpha|$。其加权均方的对角线恰为 $I_W V_Q(H)$（权的离散积分误差为 $O_{A,W}(T^{-A})$ 乘以总能量）。非对角线的绝对总和为 $O_W(1)$，与有理频率近似的证明相同：一维 Poisson 及 Farey 分数间隔给出对固定 $a/q$ 的其他频率行和 $\ll_{B,W}(q/\sqrt T)^{B-1}$，并且 $\sum_a^*|B_{a/q}|^2\ll1/q$。由 Cauchy–Schwarz 控制有界均方根残差与主多项式的交叉项，得到 (1)。

## 外部输入

- Choi, Kumchev and Osburn, *On sums of three squares*, 主定理，精确二阶矩常数。[原文](https://maths.ucd.ie/~osburn/threefinal.pdf)
- Heath-Brown, *A new k-th derivative estimate for exponential sums via Vinogradov's mean value*, Theorem 1。[原文](https://arxiv.org/abs/1601.04493)
- 有理频率近似所用的解析二阶矩输入为 Hulse, Kuan, Lowry-Duda and Walker, *Second moments in the generalized Gauss circle problem*, Theorem 1.5 and Remark 1.2。[原文](https://doi.org/10.1017/fms.2018.26)

## 每个加法位移的二元相关及有限尺度误差

对非负整数 $h$，
$$
 C(h)=\lim_{T\to\infty} T^{-1}\sum_{n\le T}f(n)f(n+h)
 =\frac{32\pi^2}{7\zeta(3)}\sum_{d\mid h}\frac{b(d)}{d^2},
 \tag{4}
$$
约定每个 $d\ge1$ 都整除 0。减去 $4\pi^2$ 即为中心化协方差。事实上完整频谱给出的未中心化相关为
$4\pi^2\sum_q w(q)q^{-3}c_q(h)$，其中 Ramanujan 和为 $c_q(h)=\sum_{d\mid(q,h)} d\mu(q/d)$。按 $q=dk$ 重排即得 (4)，交换由 $\sum_{d,k}d^{-2}k^{-3}<\infty$ 保证。

还有对 $0\le h\le T$ 一致的光滑估计
$$
 T^{-1}\sum_n W(n/T)f(n)f(n+h)=I_W C(h)+O_W(T^{-4/9}).
 \tag{5}
$$
证明取 $U=\lfloor T^{4/9}\rfloor$ 并记 $f=P+E$，其中 $P$ 为含常数的 $q\le U$ 系数投影。用 [高阶矩笔记](shell-higher-moments.md) 的 (5) 及其最后一节扩展，有 $\|E\|_2^2\ll T^{-4/9}$，$E(n+h)$ 亦然。展开两因子，两个混合项均为任意次幂小：例如 $\langle f(n+h)\overline{P(n)}\rangle$ 的每项平移后是 $e(-h\alpha)$ 乘以对 $f$ 的频率测量，权函数改为 $W(\cdot-h/T)$。这些权的支集与光滑范数在固定紧集上统一有界，且离原点距离有统一正下界。用陪集 Poisson 求和，该量与 $\langle P(n+h)\overline{P(n)}\rangle$ 之差为 $O_{A,W}(T^{-A})$。另一个混合项同理。两残差的积由 Cauchy–Schwarz 控制在 $O(T^{-4/9})$。频谱对角线在 $q>U$ 的尾巴至多 $O(U^{-1})$，得 (5)。

在长度为 $H$ 的壳中逐对应用 (5)，平移的光滑权同样一致，单点均值用 $q=1$ 的 Poisson 求和，便得
$$
 T^{-1}\sum_n W(n/T)|S_H(n)|^2
 = I_W V(H)+O_W(H^2T^{-4/9}),\qquad 1\le H\le T.
$$
特别地 $H=o(T^{2/9})$ 时，这一有限方差以绝对 $o(1)$ 误差逼近完整的算术级数，无需先固定壳宽取极限。
