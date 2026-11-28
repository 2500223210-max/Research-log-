# 整数与半整数半径的对数偏差：两个符号及一条独立校验

本次推导发表于本项目研究日志，尚待外部复核；没有认定文献优先权。设 $D(r)=\#(\mathbb Z^3\cap B_r)-4\pi r^3/3$，包含边界。若 $w\in C_c^\infty((1,2))$，$T\to\infty$，我们的计算给出

$$
\frac1T\sum_m w(m/T)\frac{D(m+t)}{m+t}
=c_t\log T\int w+O_w(1),\quad
 c_0=-\frac{\pi}{2L(2,\chi_4)},\qquad c_{1/2}=\frac{\pi}{4L(2,\chi_4)}. \tag{1}
$$

$\chi_4$ 为模 4 的非主特征，$L(2,\chi_4)$ 即 Catalan 常数。取非负 $w$，(1) 给出 $E_3(x)=\Omega_\pm(\sqrt{x}\log x)$。它与目标 $O_\epsilon(x^{1/2+\epsilon})$ 相容，直接影响的是临界指数可允许的对数因子。以下给出一个不依赖有理模数展开的空间 Poisson 证明。

### 波动公式

取非负、径向、积分为 1、支于单位球的光滑核 $\eta$，以 $\delta=1/T$ 缩放。对 $r=m+t$，卷积后的半径 $r-\delta,r+\delta$ 的指标函数逐点夹住闭球指标。两侧主项体积除以 $r$ 后只差 $O(1)$，所以光滑夹逼足以得到 (1) 的余项。先考虑 $w\ge0$，一般权可拆成两个非负光滑权。非零对偶向量 $v$ 的球 Fourier 系数是
$$-\frac{r\pm\delta}{\pi |v|^2}\cos(2\pi(r\pm\delta)|v|)+\frac1{2\pi^2 |v|^3}\sin(2\pi(r\pm\delta)|v|).$$
再乘 $\widehat\eta(\delta v)$。归一化之后，正弦项绝对总和是 $O(\log T/T)$，把 $(r\pm\delta)/r$ 换成 1 只需 $O(1/T)$。每个 $k=|v|^2$ 的复指数在整数 $m$ 上平滑求和，由一维 Poisson 求和得到 $O_B((1+T\|\sqrt{k}\|)^{-B})$。还保有 $\widehat\eta(\delta\sqrt k)\ll_B(1+\sqrt k/T)^{-B}$；这里 $\|\cdot\|$ 是到最近整数的距离。

### 排除非平方数频率

把 $k=s^2+j$，$s$ 是 $\sqrt{k}$ 的最近整数，故 $|j|\le s+1$ 且 $\|\sqrt k\|\asymp |j|/s$ 对 $j\ne0$ 成立。用以下初等的一致界，其中 $C$ 是一个固定常数：
$$\sum_{S\le s<2S,\,|j|\le s+1} r_3(s^2+j)\ll S^2(1+|j|)^C\qquad (j\ne0). \tag{2}$$
在证明中只计 $s$ 确为最近整数的项亦足够。由对称性可取第三坐标 $z\ge0$；除了绝对有界的端点外 $z\le s$。置 $u=s-z$，则 $x^2+y^2-j=u(2s-u)$。$u=0$ 时只有 $j>0$ 有贡献，至多 $O(Sr_2(j))$。$1\le u\le2S$ 时，$|x|,|y|\ll\sqrt{uS}$，给定 $(u,x,y)$ 至多决定一个 $s$。记 $\rho(u,j)=\#\{x,y\bmod u:x^2+y^2\equiv j\pmod u\}$，格中的解数至多 $O((S/u)\rho(u,j))$。

对奇素数 $p\nmid2j$，有限域计数及 Hensel 提升给出 $\rho(p^e,j)/p^e=1-\chi_4(p)/p$。若 $p\mid j$，逐次取出 $p\mid(x,y)$ 可得 $\rho(p^e,j)/p^e\ll 1+v_p(j)$：原始解模奇素数的提升数为 $p$，非原始解仅在允许同时除去 $p^2$ 时再进入下一层。$p=2$ 也有同型上界带绝对常数；一坐标为奇数时，固定另一坐标的奇数平方根至多 4 个，非原始解再同时除以 2。CRT 从而给出 $\rho(u,j)/u\ll(1+|j|)^C\prod_{p\mid u}(1+1/p)$。末尾乘积在 $u\le2S$ 上均值有界，因为展开后可用 $\sum_{d\ge1}d^{-2}<\infty$。这就证明 (2)。

在 $s\asymp S$ 使用 (2)，该 dyadic 段所有非平方数的绝对贡献至多
$$\ll (1+S/T)^{-B'}\sum_{j\ne0}(1+|j|)^C(1+cT|j|/S)^{-B}.$$
当 $S\le T$，取 $B>C+2$，此式 $\ll (S/T)^B$；当 $S>T$，第二个因子 $\ll (S/T)^{C+1}$，再取 $B'>C+2$。对所有 $S$ 的几何级数收敛，总贡献 $O(1)$。

### 平方数频率及其常数

若 $k=s^2$，平均的指数相位为 $e(ts)e(\pm s/T)$，乘 $\widehat\eta(s/T)$。由 Gauss 类数公式对平方指标的特例，写 $u$ 为 $s$ 的奇数部分，有
$$ r_3(s^2)=6\sum_{d\mid u}\mu(d)\chi_4(d)\sigma_1(u/d),\qquad
\sum_{s\ge1}\frac{r_3(s^2)}{s^z}=6(1-2^{1-z})\frac{\zeta(z)\zeta(z-1)}{L(z,\chi_4)}. $$
第二式在 $\Re z>2$ 绝对成立。用 $\sum_{m\le y}\sigma_1(m)=\zeta(2)y^2/2+O(y\log(2y))$，对 $1/L(z,\chi_4)$ 的系数作卷积，得 $\sum_{s\le y} r_3(s^2)=\pi^2y^2/(4L(2,\chi_4))+O(y\log^2(2y))$。故 $\sum_{s\le T}r_3(s^2)/s^2=[\pi^2/(2L(2,\chi_4))]\log T+O(1)$，每一倍增区间的质量一致有界。把 $e(\pm s/T)\widehat\eta(s/T)$ 换成 $1_{s\le T}$ 因此只需 $O(1)$：在 $s\le T$ 按 $O(s/T)$ 求和，在 $s>T$ 用快速衰减。$t=0$ 时乘余弦 Fourier 系数 $-1/\pi$ 即得 $c_0$。$t=1/2$ 则有 $(-1)^s$；由 $r_3(4n)=r_3(n)$，偶数 $s$ 的对数质量占 $1/4$，故带符号质量是原来的 $-1/2$。得到 $c_{1/2}$。

### 从有理模数展开交叉检查

用精确余项展开，取半权边界，在整数半径上对 $e(-am^2/q)$ 作一维 Poisson 求和。零频再产生一个 $G(-a,q)/q$。奇数 $q$ 上 $G(a,q)^3G(-a,q)$ 与 $a$ 无关，和式中的奇函数 $\cot(\pi a/q)$ 抵消。$4\mid q$ 上，Gauss 四次乘积为 $4i q^2\chi_4(a)$，而 $\sum^*\chi_4(a)\cot(\pi a/q)=(2q/\pi)L(1,\chi_{4,q})$。于是零频给出 $-2\pi\sum_{4\mid q}q^{-1}\prod_{p\mid q}(1-\chi_4(p)/p)$ 的光滑截断，得到完全相同的 $c_0$。非零 Fourier 频率可由模逆互反后先对 $q$ 求和控制：固定正分子 $a$ 后，算术因子模 $4a$ 周期，整周期均值为带固定导子特征的 Ramanujan 和，不完备段的 $O(a)$ 误差由区块权 $1/(aQ)$ 吸收。上文的独立空间证明已给出非零频率估计的全部细节。

### 这条结果对上界的意义

平方频率在某些半径上确实同相叠加。论证还表明对任何固定非零整数 $j$，每段对偶长度 $s\asymp S$ 上权重 $r_3(s^2+j)/(s^2+j)$ 的总和为 $O((1+|j|)^C)$。因而对任意点值，所有 $|j|\le R^{c\epsilon}$ 的近平方频率在自然光滑截断内合计至多 $O_\epsilon(R^\epsilon)$，其中 $c>0$ 可取足够小。逐点问题仍需控制较远的频率。
