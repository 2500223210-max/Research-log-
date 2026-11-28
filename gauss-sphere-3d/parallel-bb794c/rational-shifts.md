# 有理平移、平方频率与每个长区间内的正负峰值

记 $D(r)=N(r^2)-4\pi r^3/3$。以下是对原逐点上界研究中的一个无条件共振结果。取实非负光滑函数 $w,\phi$，二者积分均为 1，$w$ 支于 $(1/4,3/4)$，$\phi$ 为偶函数，支于 $(-1,1)$。固定 $0<c<1$ 和既约分数 $s=a/q\in[0,1)$，令 $h=H^{-c}$。当 $K\ge H\to\infty$ 时，一致地有
$$
 \frac1H\sum_{k\in\mathbb Z}w((k-K)/H)
 \int_{\mathbb R}\phi(u)\frac{D(k+s+hu)}{k+s+hu}\,du
 =-c C(q)\log H+O_{c,q,w,\phi}(1).
 \tag{1}
$$
这里写 $q=2^e b$、$b$ 为奇数，定义
$$
 C(1)=\frac{3\zeta(2)}{\pi L(2,\chi_{-4})},\qquad
 C(q)=C(1)\,t_e\prod_{p^j\parallel b}
 \frac{(1-\chi_{-4}(p))p^{-2j}}{1-\chi_{-4}(p)p^{-2}},
 \quad t_0=1,\quad t_e=-2\cdot 4^{-e}\ (e\ge1).
 \tag{2}
$$
特别地，$C(2)=-C(1)/2$；若奇分母部分含一个 $1\bmod4$ 的素数，则该对数系数为零。这个系数与同分母的既约分子无关。

由正权平均，对任何固定 $c<1$ 和充分大的 $H$，每个区间 $[K,K+H]$ 都有两个半径 $r_-,r_+$，分别与一个整数、一个半整数的距离不超过 $H^{-c}$，并满足
$$
 D(r_-)/r_-\le -c C(1)\log H+O_c(1),\qquad
 D(r_+)/r_+\ge c C(1)\log H/2-O_c(1).
 \tag{3}
$$
取定一对归一化光滑权即可。特别地 $D(r)=\Omega_\pm(r\log r)$。结论与平方半径变量中的目标 $O_\varepsilon(X^{1/2+\varepsilon})$ 相容。本记录没有作成果优先权判断。Tsang 定理 2 给出了短区间的双符号 $\sqrt{\log R}$ 尺度，可参见其[论文](https://doi.org/10.1112/S0024609300007505)。

## 半径平均对非平方频率的过滤

对支于 $(0,\infty)$ 的光滑测试函数，三维球的 Fourier 变换与 Poisson 给出以下分布恒等式：
$$
 \frac{D(r)}r =
 -\frac1\pi\sum_{m\ge1}\frac{r_3(m)}m\cos(2\pi r\sqrt m)
 +\frac1{2\pi^2r}\sum_{m\ge1}\frac{r_3(m)}{m^{3/2}}\sin(2\pi r\sqrt m).
 \tag{4}
$$
严格化时可先把 $1_{|x|\le r}/r$ 同测试函数关于 $r$ 积分。所得 $x$ 的函数光滑、紧支，在原点附近常值，因此可直接用通常的 Poisson 公式。它还说明测试后边界取值无影响。

对 (1) 的正弦项，在 $u$ 上分部积分，得到函数 $1/(k+s+hu)$ 所在积分的界 $O_B(K^{-1}(1+h\sqrt m)^{-B})$。再用 $\sum_{m\le x}r_3(m)\ll x^{3/2}$ 分段求和，正弦项总量为 $O(K^{-1}\log(2H))$。

对余弦项，先在 $u$ 上积分得 $\widehat\phi(h\sqrt m)$。离散的 $k$ 平均由 Poisson 求和，其绝对值为 $O_{w,B}((1+H\|\sqrt m\|)^{-B})$，与 $K$ 无关。若 $m$ 非平方且 $\sqrt m\le H^{(1+c)/2}$，由相邻整数平方的间距有 $\|\sqrt m\|\gg(1+\sqrt m)^{-1}$。因此这部分有任意次幂的消去，$B$ 仅须取决于 $c$。若 $\sqrt m>H^{(1+c)/2}$，则 $h\sqrt m>H^{(1-c)/2}$，由 $\widehat\phi$ 的快速衰减及相同的格点数平凡上界，总贡献亦任意次幂小。对 $m=j^2$，$k$ 平均为 $1+O_B(H^{-B})$。故 (1) 等于
$$
 -\frac1\pi\sum_{j\ge1}\frac{r_3(j^2)}{j^2}\widehat\phi(hj)\cos(2\pi a j/q)+O(1).
 \tag{5}
$$

## 显式计算系数

令 $g(d)=\sum_{v\mid d}\mu(v)\chi_{-4}(v)$。它乘性、非负、在奇素数幂 $p^t$ 的值为 $1-\chi_{-4}(p)$，在 $2^t$ 取 1。三平方的经典类数公式给出
$$
 r_3(j^2)=6\sum_{d l=j,\ l\text{ odd}} g(d)l. \tag{6}
$$
具体可用 $r_3(4m)=r_3(m)$ 与奇素数的三平方 Hecke 递推逐素数验证。也可以直接用原始表示数 $R_3(u^2)=6u\prod_{p\mid u}(1-\chi_{-4}(p)/p)$ 对奇数 $u$ 成立，而偶 $u$ 没有原始表示。再对奇 $u\mid j$ 求和即可得到 (6)。

将 (6) 代入 (5)。对每个 $d$，其内和为
$$
 \sum_{l\text{ odd}}\widehat\phi(hdl)\cos(2\pi a d l/q)/l .
$$
若 $q\nmid2d$，奇数 $l$ 上该指数的部分和 $O_q(1)$，分部求和得整个内和 $O_{q,\phi}(1)$。若 $q\mid2d$，余弦在奇数 $l$ 上恒等于 $\cos(2\pi ad/q)=\pm1$。在 $hd\le1$ 时，内和为此符号乘 $\tfrac12\log(1/(hd))+O_\phi(1)$；这是用 $\widehat\phi(0)=1$ 比较调和级数的结果。$hd>1$ 时有快降界。由于 $g(d)\le\tau(d)$，$\sum g(d)(1+\log d)/d^2<\infty$，最终得到系数
$$
 C(q)=\frac3\pi\sum_{q\mid2d}\frac{g(d)}{d^2}\cos(2\pi ad/q).
$$
无约束总和为 $\zeta(2)/L(2,\chi_{-4})$。若 $p^j\parallel b$，要求 $p^j\mid d$ 所得局部密度就是式 (2) 乘积内的分式。对 $e\ge1$，要求 $v_2(d)\ge e-1$；恰等于 $e-1$ 时符号为负，大于时为正。除以 $\sum_{j\ge0}4^{-j}$ 后，得到 $-2\cdot4^{-e}$。这证得 (2) 和 (1)。

这里的短区间结果允许对半径作 $H^{-c}$ 的微调。在精确指定的半径处仍须控制高频；平方频率的对数项解释了一种可以明确抽出的共振。
