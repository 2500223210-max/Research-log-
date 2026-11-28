# 高分母有理频率的近共振：对偶四阶矩

2026-11-28。以下 $T$ 是平方半径尺度，$R=\sqrt T$。采用 [逐点界工作稿](../pointwise-bound.md) 的 (2) 及其模数 Poisson 变换。该处的 GRH 用于 Dirichlet 特征。这里使用对偶平方根频率来突破直接对 $q$ 分母作四阶大筛时 $Q\le T^{1/4}$ 的限制，未得出全部模数的点态猜想。

设 $P_{Q,A}(x)$ 是 $q\asymp Q$, 正分子 $a\asymp A$ 的光滑块，采用上引 (2) 的归一化 $1/(A\sqrt Q)$。固定 $W\ge0$ 光滑紧支于 $(1,2)$。在 $1\le A\le Q/16$, $1\le Q\le\sqrt T$ 下，把对偶主特征的项记为 $P^{\rm exc}_{Q,A}$、其余（含可忽略的非驻相余项）记为 $P^{\rm reg}_{Q,A}$。则
$$
 |P^{\rm exc}_{Q,A}(x)|\ll_\epsilon T^\epsilon,
 \qquad
 \left(\frac1T\int W(x/T)|P^{\rm reg}_{Q,A}(x)|^4\,dx\right)^{1/4}
 \ll_\epsilon \frac{T^\epsilon}{\sqrt A}
 \left(1+\frac{T A^3}{Q^3}\right)^{1/4}.
 \tag{1}
$$
在 $Q\ge T^{1/3}A$ 的一侧，整个区块的四阶均值至多任意小幂。这里在完整 $q$-块上实实在在控制了有限观察尺度的近共振，而非只对恰为零的频率差作 Haar 平均。

## 对偶参数与一般分子

写 $a=rdb^2$，$r$ 为 2 的幂，$b,d$ 奇且 $d$ 无平方因子，另以 $h\mid b$ 的 Möbius 反演处理互素条件。对固定 $r,b,h$，置
$$
 D=A/(rb^2),\quad K=T A D h/Q^2,\quad
 F=T A/Q,\quad L=\sqrt{Trb^2/h}.
$$
对模 $8d$ 完成 $q/h$ 的 Poisson 求和后，只需 $j\asymp K$。若 $K$ 比一小到有效支集无整数，此块为任意幂小；有整数而 $K\asymp1$ 时平凡界即可。非驻相区反复积分分部，因 $F\gg \sqrt T$ 而任意幂小。驻点的变元代换在上引文件中给出。抽出临界值的振荡
$e(-c\sqrt{xrb^2j/h})$，其中 $c$ 是固定正数；新的振幅是 $x/T$ 和 $d/D$ 的光滑函数，任意固定阶导数均满足原振幅界。这可直接由标准一维驻相展开看出：在 $q=q_0s$ 后相位为临界参数乘 $-(s+s^{-1})$，$s=1$ 的二阶导数不为零；去除临界值后，各有限项的这些对数导数有界，余项可取任意幂节省以容许微分。只有对 $j$ 的取值有支集限制，无须其系数随 $j$ 光滑。

若 $hj$ 的平方自由核既非 1 亦非 2，对 $d\asymp D$ 的 $\mu^2(d)(hj/d)$ 在固定模 8 类求和，由 GRH 得 $O_\epsilon(D^{1/2}T^\epsilon)$；含 $1/\sqrt d$ 的归一化后为 $O_\epsilon(T^\epsilon)$。对 $x/T$ 的任意固定次微分也同理。每个 $j$ 的整体系数及该类导数均为
$$
 O_\epsilon(B T^\epsilon),\qquad B=\frac{Q}{\sqrt T\, h A^{3/2}}.
$$
例外 $j$ 的点态估计 $O_\epsilon(T^\epsilon)$ 是 [逐点界工作稿](../pointwise-bound.md) 中已解析分出的对偶平方项；它不需用四阶矩。

## 四个平方根的间距

Robert–Sargos 的定理 2 在指数 $1/2$ 时给出，对 $j_i\asymp K$，
$$
 \#\{|\sqrt{j_1}+\sqrt{j_2}-\sqrt{j_3}-\sqrt{j_4}|
 \le \Delta\sqrt K\}\ll_\epsilon K^\epsilon(K^2+\Delta K^4).
$$
展开四次方，在 $u=\sqrt{x/T}$ 上反复分部积分。每个四元组的界为
$O_{N,\epsilon}(B^4T^\epsilon(1+L|\sqrt{j_1}+\sqrt{j_2}-\sqrt{j_3}-\sqrt{j_4}|)^{-N})$。对差值二进分组，四阶均值至多
$B^4 T^\epsilon(K^2+K^{7/2}/L)$。于是单个 $(r,b,h)$ 的四阶均方根为
$$
 \ll T^\epsilon\frac{1}{\sqrt A\,b\sqrt{rh}}
 \left(1+\frac{TA^3h^2}{Q^3r^2b^4}\right)^{1/4}.
$$
按 Minkowski 求和。第一项对 $b$ 的代价至多任意小幂，对 $r$ 的和收敛；第二项中 $h^{1/2}$ 抵消分母的 $h^{1/2}$，余下 $\sum_b\tau(b)b^{-2}\sum_r r^{-1}\ll1$。这给出 (1)。

整数端点也可使用整个区块的四阶结论。在 $Q\ge T^{1/3}A$ 时，在上面的每个有效 $j$ 范围，关于 $x$ 的单相位导数为 $O(A/Q)=o(1)$，四相位总导数的绝对值也小于 $1/2$。在 $x$ 上用一维 Poisson，非零整数 Fourier 频率逐个分部积分，总计任意幂小。因而此范围在 (1) 中可直接把积分改为整数之和。

## 为什么绝对计数在转逐点时到达已有界

在原始分子分母上，区块的空间频率带宽为 $\asymp A/Q$。若想从 (1) 通过表达一个点的值所需的局部尺度 $Q/A$ 直接转回逐点，通常要乘 $(TA/Q)^{1/4}$。当 $Q/A=T^{1/3}$ 时，所得界正是 $T^{1/6}/\sqrt A$，与此前对偶和逐个 $j$ 取绝对值所得 $\sqrt{TA}/Q$ 相同。这个计算限制的是该绝对计数与这个转移的组合。进一步的估计要利用二次特征与平方根相位之间的符号，或通过不同的端点放大方式。

**输入。** O. Robert、P. Sargos，*Three-dimensional exponential sums with monomials*，Theorem 2。[论文](https://perso.univ-st-etienne.fr/rool6510/robert-2006-crelle.pdf)
