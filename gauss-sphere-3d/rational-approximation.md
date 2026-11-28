# 平方半径不超过 X 时的有理频率均方近似

研究记录，2026-11-28 北京时间 23:25 起。以下为根据已有二阶矩定理和 Poisson 求和所得的推论。尚未判定文献中是否另有相同表述。此处的误差界是平方平均意义下的。

令 $A(n)=\sum_{v\in\mathbb Z^3}1_{\{|v|^2\le n\}}$，$Y_n=(A(n)-4\pi n^{3/2}/3)/\sqrt n$，$e(t)=\exp(2\pi i t)$。对既约分数 $\alpha=a/q$，$1\le a<q$，定义

$$
G(a,q)=\sum_{j\bmod q}e(aj^2/q),\quad
c_\alpha=\frac{2\pi}{q^3}G(a,q)^3,\quad
b_\alpha=\frac{c_\alpha}{1-e(\alpha)},\quad
P_Q(n)=\sum_{2\le q\le Q}\ \sum_{a\bmod q}^{*} b_{a/q} e(-an/q).
$$

共轭配对表明 $P_Q$ 为实数。设 $W\ge0$ 光滑、紧支于 $(1,2)$，$I_W=\int W(t)\,dt$。对 $2\le Q\le\sqrt X$ 一致地，

$$
\frac1X\sum_n W(n/X)|Y_n-P_Q(n)|^2
= C_3' I_W\log(X/Q^2)+O_W(1),
\qquad C_3'=\frac{8\pi^2}{21\zeta(3)}.
\tag{1}
$$

特别地，取 $Q=\lfloor\sqrt X\rfloor$ 时，余下的均方有界。原归一化余项的均方为 $C_3'I_W\log X+O_W(1)$，因而由此显式有理频率和解释了全部对数增长。

## 证明

记 $\langle f\rangle=X^{-1}\sum_n W(n/X)f(n)$，$R=\sqrt X$。Hulse–Kuan–Lowry-Duda–Walker 的定理 1.5 及注 1.2 经分部求和给出

$$
\langle Y^2\rangle=C_3'I_W\log X+O_W(1).
$$

该处的 $\zeta^{(2)}(3)=(1-2^{-3})\zeta(3)$。以下只再用初等估计和 Poisson 求和。

**计算相关项。** 令 $f_n=r_3(n)/\sqrt n$。对 $F(u)=W(|u|^2)/|u|$ 在原点作零延拓。分成模 $q$ 的格点陪集，对每个陪集作三维 Poisson 求和。零频率取 $\widehat F(0)=2\pi I_W$。非零频率含三个完整二次 Gauss 和（允许线性项），每个绝对值至多 $\sqrt{2q}$。对任意 $B>3$ 得

$$
\langle f_n e(\alpha n)\rangle=c_\alpha I_W+
 O_{W,B}\bigl(q^{-3/2}(q/R)^B\bigr)\qquad(q\le R).
$$

并且 $\langle e(\alpha n)\rangle=O_{W,B}((q/X)^B)$。由定义直接作差有

$$
Y_n-Y_{n-1}=f_n-2\pi+O\bigl((1+|Y_{n-1}|)/n\bigr).
$$

对 $Y_n-Y_{n-1}$ 离散分部求和，以更大支集的光滑非负权控制误差；由上述二阶矩，权的离散导数贡献为 $O_W(\sqrt{\log X}/X)$。于是

$$
(1-e(\alpha))\langle Y_n e(\alpha n)\rangle=c_\alpha I_W+
 O_{W,B}\bigl(q^{-3/2}(q/R)^B+(q/X)^B+\sqrt{\log X}/X\bigr).
$$

乘以 $\overline{b_\alpha}/(1-e(\alpha))$ 并求和。用 $\sum_{a\bmod q}^*|1-e(a/q)|^{-2}\ll q^2$，第一项的总误差为 $\ll\sum_{q\le Q}q^{-1}(q/R)^B\ll1$，最后一项为 $\ll Q^{3/2}\sqrt{\log X}/X\ll1$，中间项更小。故

$$
\langle Y\overline P_Q\rangle=I_W\sum_\alpha |b_\alpha|^2+O_W(1).
$$

**计算截断频率和的二阶矩。** 两个不同既约分数的圆周距离至少 $Q^{-2}$。若固定其中一个的分母为 $q$，与另一个的距离至少 $(qQ)^{-1}$。用一维 Poisson 求和和快速衰减，对固定 $\alpha=a/q$ 得

$$
\sum_{\beta\ne\alpha}|\langle e((\alpha-\beta)n)\rangle|
\ll_{W,B}(1+Q^2/X)(1+X/(qQ))^{-B+1}\ll_{W,B}(q/R)^{B-1}.
$$

按距 $\alpha$ 的 $X^{-1}$ 长度区间分组即可得到第一不等式。用 $2|b_\alpha b_\beta|\le |b_\alpha|^2+|b_\beta|^2$ 及每个分母的 $\sum^*_a|b_{a/q}|^2\ll1/q$，非对角项总计 $O_W(1)$。因此 $\langle|P_Q|^2\rangle=I_W\sum_\alpha |b_\alpha|^2+O_W(1)$。

**对角常数。** 对 $q>1$，$\sum^*_{a\bmod q}|1-e(a/q)|^{-2}=J_2(q)/12$，其中 $J_2(q)=q^2\prod_{p\mid q}(1-p^{-2})$；该恒等式由全体非零剩余类的余割平方和经 Möbius 反演得到。完整 Gauss 和的模长在 $q$ 为奇数、$q\equiv2\bmod4$、$4\mid q$ 三种情况下分别为 $\sqrt q,0,\sqrt{2q}$。从而

$$
\sum_{a\bmod q}^*|b_{a/q}|^2
=\frac{\pi^2}{3q}\prod_{p\mid q}(1-p^{-2})
\begin{cases}1&q\ \text{odd},\\0&q\equiv2\bmod4,\\8&4\mid q.\end{cases}
$$

奇数 $q$ 的 $\sum q^{-1}\prod_{p\mid q}(1-p^{-2})$ 为 $\frac{4}{7\zeta(3)}\log Q+O(1)$，用 $\prod_{p\mid q}(1-p^{-2})=\sum_{d\mid q}\mu(d)/d^2$ 即得。$4\mid q$ 部分在乘以 8 后对系数的贡献为奇数部分的 3 倍：这里用 $8(1-2^{-2})\sum_{j\ge2}2^{-j}=3$。所以 $\sum_\alpha|b_\alpha|^2=2 C'_3\log Q+O(1)$。展开平方即得 (1)。

**尚缺的估计。** (1) 允许少数半径处剩余项很大，也没有控制有限和 $P_Q(n)$ 的逐点峰值。即使在全部 $\alpha$ 上知道每个系数及其能量，也必须处理相位在指定单个端点 $n$ 的叠加。

来源：[Hulse–Kuan–Lowry-Duda–Walker，定理 1.5 及注 1.2](https://doi.org/10.1017/fms.2018.26)。