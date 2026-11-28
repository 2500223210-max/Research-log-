# 精确球计数的一阶矩对所有实半径平移的一致公式

令 $W\ge0$ 为支于 $(1,2)$ 的光滑函数，$\int W=1$。对 $L\ge2$ 与 $0\le s\le1$，记
$$
 M_L(s)=\frac1L\sum_{k\in\mathbb Z} W(k/L)
 \frac{D(k+s)}{k+s},\qquad D(r)=N(r^2)-4\pi r^3/3 .
$$
下列估计无条件，$O_W(1)$ 的常数与实数 $s$ 无关：
$$
 M_L(s)=-\frac1\pi\sum_{j\le L}\frac{r_3(j^2)}{j^2}
             \cos(2\pi j s)+O_W(1).
 \tag{1}
$$
其优点是左侧使用含边界的精确球计数。右侧只保留平方频率，且有对平移一致的有界误差。$(1)$ 界定了每个平移上尚可能由不同整数半径之间的相互抵消隐藏起来的逐点误差。

## 一个带符号的对数级数

取 $g(d)=\sum_{v\mid d}\mu(v)\chi_{-4}(v)$。$g$ 非负且 $g(d)\le\tau(d)$。由三平方在平方数处的表示公式可进一步写成
$$
 M_L(s)=-\frac3\pi\sum_{d\le L}\frac{g(d)}{d^2}
 \log\frac{\|ds-1/2\|+d/L}{\|ds\|+d/L}+O_W(1).
 \tag{2}
$$
这里 $\|x\|$ 为到最近整数的距离。对给定的既约分数 $s=a/q$，$(1)$ 等于 $-C(q)\log L+O_{q,W}(1)$，$C(q)$ 的 Euler 乘积见[有理平移的计算](rational-shifts.md)。特别地
$$
 M_L(0)=-\frac{\pi}{2L(2,\chi_{-4})}\log L+O_W(1),\qquad
 M_L(1/2)=\frac{\pi}{4L(2,\chi_{-4})}\log L+O_W(1).
$$
同仓库另一组[独立推导](../slices-c2891c/04-integer-radius-bias.md)也得到这两个系数。对任一固定无理数 $s$，$M_L(s)=o_s(\log L)$，因为 $(2)$ 中每个固定 $d$ 的对数除以 $\log L$ 趋于零，且可用常数乘 $\tau(d)/d^2$ 作支配。若还有 $\|2ds\|\ge c_s d^{-\nu}$（一切 $d\ge1$），则 $M_L(s)=O_{s,W}(1)$：各对数的绝对值至多 $O_{s,\nu}(1+\log d)$。

## 夹逼使物理边界一致可控

取径向非负 $C_c^\infty(\mathbb R^3)$ 概率核 $\rho$，支于单位球。设 $h=1/L$，$\rho_h(x)=h^{-3}\rho(x/h)$，并记 $F(u)=\widehat\rho(\xi)$，$u=|\xi|$。它满足 $F(0)=1$、$|F(u)|\ll_B(1+u)^{-B}$。在每个点有
$$
 1_{B_{r-h}}*\rho_h\le1_{B_r}\le1_{B_{r+h}}*\rho_h .
$$
对 $r=k+s\asymp L$，夹逼两边的零模减去 $4\pi r^3/3$ 再除以 $r$，只产生 $O(1)$。球的 Fourier 变换中正弦项除以 $r$ 后至多 $O(\log L/L)$。余弦项的系数是 $-(r\pm h)/(\pi r)$；以 $-1/\pi$ 代替的绝对代价为
$$
 \ll L^{-2}\sum_{n\ge1}\frac{r_3(n)}n|F(\sqrt n/L)|\ll L^{-1}.
$$
后一求和用三维格点体积平凡界分段即可。于是只需估计平均波和，权 $F(\sqrt n/L)$、半径 $k+s\pm h$。在 $k$ 上使用 Poisson，$s\pm h$ 仅带入单位复相位，平均的绝对值至多 $O_{B,W}((1+L\|\sqrt n\|)^{-B})$。

## 平方频率以外总共只付常数

用[整半径笔记](integer-radius-bias.md)第 2 节的无条件初等计数
$$
 \sum_{J\le j\le 2J}r_3(j^2+b)\ll J^2(1+|b|)^3 .
$$
令 $j$ 是离 $\sqrt n$ 最近的整数，$b=n-j^2\ne0$，故 $\|\sqrt n\|\asymp |b|/J$（$j\asymp J$）。在 $J\le L$ 的每个二进块，取 $B>5$，沿用上述笔记的界 $O((J/L)^B)$。在 $J>L$ 的块，取 $U=J/L$。添回任意不符合最近整数限制的项以作非负上界，每块至多
$$
 \ll (1+U)^{-A}\sum_{b\ne0}(1+|b|)^3(1+|b|/U)^{-B}
 \ll_{A,B} U^{4-A}.
$$
取 $A>5$ 即可对所有块绝对求和。这一步使紧支空间核的无限对偶尾仍一致有界。

余下 $n=j^2$ 时整数 $k$ 的 Fourier 相位恒为 1。利用 $\sum_{j\le t}r_3(j^2)\ll t^2$，去除 $s\pm h$ 中的 $\pm h$，误差至多
$$
 \ll \sum_j\frac{r_3(j^2)}{j^2}|F(j/L)|\min(j/L,1)\ll1.
$$
再将 $F(j/L)$ 换成 $1_{j\le L}$ 也只需 $O(1)$，由零点的一阶光滑性和远端快降即可证明。原先夹逼的两边现在均等于 (1) 的右侧加有界误差。这证明 (1)。

由 $r_3(j^2)=6\sum_{d l=j,\ l\ {m odd}}g(d)l$，需估计 $Y=L/d$、$\theta=ds$ 时的奇数调和余弦和。把 $l\le Y$ 换成指数权 $e^{-l/Y}$ 的代价至多 $O(1)$，因为系数为 $1/l$。闭式是
$$
 \sum_{l\ge1,\ l\ {\rm odd}}\frac{e^{-l/Y}\cos(2\pi l\theta)}l
 =\frac12\log\left|\frac{1+e^{-1/Y}e^{2\pi i\theta}}{1-e^{-1/Y}e^{2\pi i\theta}}\right|.
$$
当 $Y\ge1$ 时，分母绝对值与 $\|\theta\|+1/Y$ 相当，分子同理。用 $\sum g(d)d^{-2}<\infty$ 累加所有 $O(1)$ 误差，即得 (2)。本推导没有估计 $D(k+s)$ 在单个指定 $k$ 处的偏离。
