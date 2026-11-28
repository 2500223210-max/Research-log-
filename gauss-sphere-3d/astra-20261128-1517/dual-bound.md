# 双侧周期差分的条件逐点界

本次研究的证明稿。仅用 Dirichlet GRH 的标准推论及已证明的指数对估计。记 $R=\sqrt n$，目标是 $E_3(n)\ll_\epsilon R^{1+\epsilon}$。本文得到的指数，采用初等经典指数对时是 $n^{68/109+\epsilon}$，采用下文所引的已知指数对时是 $n^{19897/31908+\epsilon}$。此为项目内的推导；未确认优先权，尚待项目外审阅。

## 三个区块界

起点是 [精确的有理模数展开](../working/circle-method.md)，其归一化误差已为 $O(R^{-1/2})$。采用 [先前证明稿](../pointwise-bound.md) 的 $q\asymp Q$、$|a|\asymp A$、归一化区块 $T$，并记 $K=(RA/Q)^2$。对 $Q\le R^{1+\delta}$（更大尾部快降）可同时使用
$$
\begin{aligned}
I&=\sqrt Q/A,\\
U&=(R^2A^2/Q)^{k/(2+2k)}Q^{(l-k)/(2+2k)}+\sqrt A,\\
U^*&=(R^2A^2/Q)^{k/(2+2k)}K^{(l-k)/(2+2k)}+\sqrt A.
\end{aligned} \tag{1}
$$
各界可损失任意小的 $R$ 幂，$\delta$ 随之选小。$I$ 的 [证明](../large-numerators.md) 按移位的负判别式先平均分母，只在这里使用 Dirichlet GRH。$U$ 在前稿已用周期差分证明。本稿写出 $U^*$；它本身同样无条件。

### 通用差分界

思考长度 $L$、周期 $p$ 的有界系数与相位尺度 $F$。若相位是非退化幂函数，归一化一阶差相位在步长 $hp\le cL$ 时，是相应导数幂的有限阶小扰动。对每个固定指数对 $(k,l)$，模周期移位，平方后用指数对，再优化移位次数，给出
$$L^{-1/2}\left|\sum_{j\asymp L} C(j) w(j/L)e(f(j))\right|
\ll_\epsilon R^\epsilon\Big((Fp)^k L^{l-k}\Big)^{1/(2+2k)}+O_\epsilon(R^\epsilon\sqrt p). \tag{2}$$
这里只在 $L/(Fp)\ll R^{O(\delta)}$ 的范围使用。(2) 来自有效的 $H\le cL/p$，其中
$$ |S|^2\ll L^2/H+\frac LH\sum_{h\le H}\Big[(Fhp/L^2)^kL^l+L^2/(Fhp)\Big]. $$
周期系数先在 Cauchy–Schwarz 中除去：对 $hp$ 平移取平均时该系数在所有副本上相同，$|C|^2$ 有界即可，无需对完整相关和作假设。$H_0=(L^{1+2k-l}/(Fp)^k)^{1/(1+k)}$。$H_0<1$ 直接用平凡界；截在 $cL/p$ 所增加的项为 $\sqrt p$。若 $p\gtrsim L$ 同样可以直接用平凡界。取决于指数对定义，$c$ 可选为所需的固定小常数，或 $R^{-\delta}$ 并吸收损失。

### 对偶尺度的参数与权

取正分子（负分子共轭），写 $a=Bd$，$B=2^\nu s^2$，$d$ 为奇的无平方因子数，$s$ 为奇数。$s$ 与 $d$ 可以有共同因子。令 $D=A/B$，按 $l_0\mid s$ 用 Möbius 反演展开互素条件，记 $h=l_0$。二次互反律使 $q$ 的周期乘子为 $(q/d)$ 乘模 8 有界函数和互素条件。写 $q=hm$。若 $(h,d)>1$ 项为零，否则对 $m$ 模 $8d$ 作 Poisson 求和，有限变换是 $O(1)/\sqrt d$ 乘以模 $8d$ 的有界周期函数；这是原始二次 Gauss 和公式，包括 $d=1$。

对偶整数 $j$ 有效长度为
$$L\asymp n A D h/Q^2=K h/B,$$
离开该区间的驻点时用任意阶分部积分，因为 $F=nA/Q\gg R^{1-\delta}$。远尾随 $j$ 快降。若 $L$ 有界，实际有效的整数个数 $O(L)$（当过小时为零），平凡估计已包含在下面的 $\sqrt p$ 中。对 $j$ 固定，未归一化的积分长度 $Q/h$，驻相节省 $F^{-1/2}$。其主相位是 $-2\sqrt{na j/(8hd)}$，作为 $j\asymp L$ 的函数尺度仍为 $F$。将驻点 $x_0\asymp Q/h$ 移到固定位置并作光滑驻相展开，除去这个指数后，剩余的权对 $j/L$ 的任意固定阶导数一致有界，外部尺度为 $(Q/h)F^{-1/2}$。可具体取标准相位 $-(u+z/u)$ 或 $-(1/u+zu)$，$z\asymp1$，驻点 $\sqrt z$ 或 $1/\sqrt z$，在紧支集上二阶导数有绝对下界。先把余项取得任意阶 $O(F^{-J})$，仅对有限个显式光滑系数作差分。原区块带 $1/(A\sqrt Q)$，再乘 Gauss 变换 $1/\sqrt d$，固定 $a,h$ 后，取出 $L$ 长和的大小 $\sqrt L$，外部因子正是
$$\frac{Q\sqrt L}{R h A^{3/2}\sqrt d}\asymp\frac1{A\sqrt h}.$$

对这个 $L$ 长和用 (2)，周期 $p=8d\asymp D$。一阶差相位是 $j^{-1/2}$ 型光滑扰动。$L/(Fp)\asymp h/Q\ll1$。按 $d\asymp D$ 平凡求和，乘 $D/(A\sqrt h)\asymp1/(B\sqrt h)$。注意 $F p\asymp R^2A^2/(QB)$，$L\asymp Kh/B$。与 (1) 的 $U^*$ 主项相较，剩余系数至多
$$B^{-1-l/(2+2k)}h^{-1/2+(l-k)/(2+2k)}.$$
指数对满足 $l\le1, k\ge0$，故 $h$ 的指数非正，$B$ 的指数不大于 $-1$。另一个 $\sqrt p$ 项也有绝对可和的 $B$ 权。由 $\sum_{\nu\ge0,s\ge1}\tau(s)/(2^\nu s^2)<\infty$，全部求和后得到 (1)。

## 不等式的精确证书

写 $u=\log_R Q$、$v=\log_R A$，忽略 $\sqrt A$ 后的三个指数为
$$i=u/2-v,\quad d=\frac{k(1+v)}{1+k}+\frac{l-2k}{2+2k}u,\quad e=\frac{l(1+v)}{1+k}+\frac{k-2l}{2+2k}u.$$
以 $Z=2+3k+l$ 为分母，分别用正权 $(k+l)/Z,(1+k)/Z,(1+k)/Z$。它们之和为 1，加权的 $u,v$ 系数都为零，常数为
$$\rho=(k+l)/(2+3k+l).$$
故三者至少一项不超过 $\rho$。额外平凡项由 $\min(\sqrt A,\sqrt Q/A)\le Q^{1/6}$ 控制，所有取用的 $\rho>1/6$。最紧区域处在 $Q=K$、$u=1-\rho$、$v=(1-3\rho)/2$。于是 $E_3(x)\ll_\epsilon x^{(1+\rho)/2+\epsilon}$；对实数 $x$ 换成 $\lfloor x\rfloor$ 所产生的体积差为 $O(\sqrt x)$。

经典 $BA^3(1/2,1/2)=(11/30,8/15)$ 给出 $\rho=27/109$ 及 $68/109$，其中先作三次 $A$，最后一次 $B$。采用 Tao、Trudgian、Yang 的指数对数据库 Theorem 5.22，再用一次 $B$，从 $(89/3478,15327/17390)$ 得 $(3316/8695,914/1739)$，给出 $\rho=3943/15954$ 及 $19897/31908$。数据库中 Theorem 5.17 及 Definition 5.1 说明幂相位的适用范围。来源见 [Exponent pairs](https://teorth.github.io/expdb/blueprint/exponent-pairs-chapter.html)。

这三个操作的主要共同损失集中在 $Q\asymp (RA/Q)^2$ 处；即便小幅再更新指数对，所需的 $\rho=0$ 也没有从这一凸组合获得。
