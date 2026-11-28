# 先合并乘积再消去约数系数的候选点态界

2026-11-28。沿用 [联合周期差分的精确恒等式及驻相方程](joint-difference-bound.md)，有一条不需要四阶间距估计的候选推导。经典指数对 $(1/6,2/3)$ 给出 $E_3(n)\ll_\epsilon n^{41/66+\epsilon}$；采用适用于半单项式的 Bourgain 指数对 $(13/84,55/84)+O(\epsilon)$ 得
$$
 E_3(n)\ll_\epsilon n^{283/456+\epsilon}.
$$
唯一用到 Dirichlet GRH 的起始界为下述 $I,II$。本稿是待独立审阅的证明，不主张优先权。

## 无约数系数的差分和

沿用上引笔记的 $P_{Q,A}$、$K=(RA/Q)^2$。原始联合周期差分的长度为 $J$，平移块 $h\asymp H\le J$。对 $q$ 作 Poisson，驻相频率为 $m\asymp M=KH/Q$，令 $B=AM$。对应块对 $|P|^2$ 的尺度是 $(H/J)\sqrt{KH}$ 乘以相对三变量和。**在第二个 Cauchy 之前**先对平滑振幅作缩放 Fourier 分离，并合并 $b=am$；记该整数为 $j$。每个分离项的相对和形如
$$
 (HB)^{-1}\sum_{h\asymp H,j\asymp B}\alpha_h b_j e(f(h,j)),\quad
 |b_j|\ll\tau(j),\quad |\alpha_h|\ll1.
$$
此处同一个 $b_j=\sum_{am=j}\beta_a\gamma_m$ 对所有 $h$ 通用。全部 Fourier 分离系数绝对可和；若须对 $h$ 振幅作统一微分，可选任意高的 Fourier 分部积分次数，吸收产生的有限次频率幂。完整驻相相位（包括未截断的修正）只依赖 $h,j$：
$$
 f(h,j)=n^{1/3}h^{1/3}j^{2/3}
 F\big(c(h^2j/n)^{2/3}\big),\quad F(0)\ne0 .
$$
对 $h$ 平移 $1\le t\le U$，将 $b_j$ 放进 Cauchy 的第一因子。$\sum_{j,h}|b_j|^2\ll_\epsilon HB R^\epsilon$。第二因子中可令 $j$ 遍及整数区间，为导数估计加一个在原支集上为 1 的光滑覆盖权。原来的乘积分解限制和约数权因此都消失。原相对和至多为
$$
 R^\epsilon\left(U^{-1/2}+
 \max_{0<t<U}\left|\frac1{HB}\sum_{h,j}w_t(h,j)
 e(f(h+t,j)-f(h,j))\right|^{1/2}\right). \tag{1}
$$
$h$ 硬端点可单独保留；固定 $h$ 后 $j$ 权光滑，对后续一维指数对无影响。也可在全部移位平均中使用固定的非负光滑紧支权而得到光滑自相关权。

在 $t\le cH$、$HA\ll QR^{-c'}$ 时，$j\asymp B$ 上的差相位是 $j^{2/3}$ 型半单项式，尺度 $Z\asymp Kt$。具体地，对主项取差的系数正比于 $(h+t)^{1/3}-h^{1/3}\asymp tH^{-2/3}$。余项对任意固定阶 $j$ 缩放微分相对于这一主项均为 $O((HA/Q)^2)$，这是上一驻相方程对 $h$ 的导数积分给出的。指数对 $(\kappa,\lambda)$ 于是给出所有固定 $t,h$ 的归一化估计
$$
 \ll R^\epsilon\{(Z/B)^\kappa B^{\lambda-1}+1/Z\}. \tag{2}
$$
在小一阶导数区间用常规一阶导数估计；这也说明了 $1/Z$ 项。经典 $(1/6,2/3)$ 的使用可由一维差分与二阶导数检验直接得到。

## 显式的全局选择

写 $u=\log_R Q,v=\log_R A,k_0=2+2v-2u$。先用 [先前稿](../pointwise-bound.md) 的 $I=R^{u/2-v}$、$II\ll R^\epsilon(1+R^{1-u+v/2})$ 和 $U$。后者在 $(1/6,2/3)$ 时主项的指数为 $(1+v+u)/7$，另有 $\sqrt A$。以下取
$$
 \nu=1-\kappa-\lambda,\qquad
 \rho=\frac{2-4\nu/3}{8-4\nu}.
$$
对于本文所选的两组指数对，$4/17<\rho<1/4$。当 $i=u/2-v\le\rho$ 或 $1-u+v/2\le\rho$ 时，已有结论足够。否则
$$
 i>\rho,\qquad v=u/2-i,\qquad
 u<4/3-4\rho/3-2i/3\le4/3-2\rho .
$$
若 $u\le2-6\rho$，则 $(1+v+u)/7\le(4-10\rho)/7\le\rho$；$\sqrt A$ 小于目标，因 $v/2\le u/4-\rho/2<\rho$。以下取 $u>2-6\rho$。

令 $j_0=u-2\rho$, $J\asymp R^{j_0}$。$Q/J\ll R^{2\rho}$。写 $s=\log_R H$, $b=\log_R B=v+k_0+s-u$。对每个 $H$ 块所需的相对节省为 $R^{-g}$，其中 $g=(3s+k_0-2u)/2$。若 $g\le0$ 用平凡界；若 $g>0$，取 $U\asymp R^{2g}$（必要时在边界使用固定小常数倍）。对全部 $s\le j_0$，只须验证
$$
 2g\le s,\qquad 2g\le k_0,\qquad
 (2+2\kappa)g\le (1+\kappa-\lambda)b-\kappa k_0. \tag{3}
$$
后两者分别控制 (2) 中的 $1/Z$ 和指数对项，再由 (1) 即得所需节省。三式最严情形均在 $s=j_0$，由于 $g$ 关于 $s$ 的斜率是 $3/2$，$b$ 的斜率是 1。

在这个端点
$$
 g=1-i-3\rho\le1-4\rho,\quad
 b=2-3i-u/2-2\rho,\quad k_0+2g-2b=2(i-\rho).
$$
由 $u>2-6\rho$ 有 $j_0>2(1-4\rho)$；由 $u\le4/3-2\rho$ 有 $k_0\ge2-2u\ge4\rho-2/3>2(1-4\rho)$。末一个严格不等式对两组给定数值都成立。这验证 (3) 前二式。其末式等价于
$$ \nu b-2\kappa(i-\rho)-2g\ge0.$$
用 $u\le4/3-4\rho/3-2i/3$ 代入 $b$ 的下界，其左边关于 $i$ 的斜率为 $2-2\kappa-8\nu/3>0$。故最坏可取 $i=\rho,u=4/3-2\rho$，在这里恰为
$$
 \nu(4/3-4\rho)-2(1-4\rho)=0.
$$

最后核对所有尺寸。$j_0+v-u=v-2\rho\le2/3-4\rho<0$，使 $HA/Q$ 有统一幂次节省。$g>0$ 时 $s>(2u-k_0)/3$，从而 $\log_R M>(2k_0-u)/3$。若 $u\le3/4$ 则 $2k_0-u\ge4-5u\ge1/4$；若 $u>3/4$，用 $v\ge2(\rho-1+u)$ 得 $2k_0-u\ge3u+8\rho-4>0$。$M$ 的支集边界因固定比率而带来的常数可吸收。驻相尺度 $KH$ 大于 $R$ 的一个固定正幂，平方自由、偶数等分子没有剩余限制。全部非对角块及对角块均满足 $R^{2\rho+\epsilon}$ 的界。代入两对指数分别得到 $\rho=8/33,55/228$，并把 $R$ 换算为平方半径的幂次。

**指数对来源。** Bourgain, *Decoupling, exponential sums and the Riemann zeta function*, [原文](https://doi.org/10.1090/jams/860)；对半单项式及指数对定义亦可对照 [Tao–Trudgian–Yang 数据库](https://teorth.github.io/expdb/blueprint/exponent-pairs-chapter.html)。第一部分的 $8a$ 周期与整体平方展开已在 [联合差分稿](joint-difference-bound.md) 写明。
