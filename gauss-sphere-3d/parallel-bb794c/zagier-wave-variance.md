# 单侧短 Zagier 谱波在整数中心的极限均方

沿用 [原始有理波的精确 Zagier 谱系数和](zagier-short-wave.md)。固定 $s=\sigma+i\tau$，$\sigma>1/2$，并假设 Dirichlet GRH。取 Schwartz 函数 $f$，其 Fourier 变换 $\widehat f(\xi)=\int f(v)e(-\xi v)dv$ 支于固定 $[c,C]\subset(0,\infty)$。对 $H>C$ 记
$$ S_H(n)=\sum_{h:n+h>0} f(h/H)\mathscr L_{-4(n+h)}(s). $$
则平均值为零，且
$$
\begin{aligned}
 \lim_{X\to\infty}\frac1X\sum_{X<n\le2X}|S_H(n)|^2
  &=|\zeta(2s)|^2H^2\sum_{q\ge1}\frac{w(q)}{q^{1+2\sigma}}
    \sum_{\substack{a\ge1\\(a,q)=1}} |\widehat f(Ha/q)|^2\\
  &=|\zeta(2s)|^2\frac{\zeta(2\sigma)}{\zeta(1+2\sigma)}
 H^{2-2\sigma}\int_0^\infty\xi^{2\sigma-1}|\widehat f(\xi)|^2d\xi
 +O_{s,f}(H^{1-2\sigma}),
\end{aligned}                                                       \tag{1}
$$
其中 $w(q)=1,2,0$ 分别对应奇数、四倍数、偶而非四倍数。第一式在每个固定 $H>C$ 都精确；第二式描述随后的大 $H$ 极限。这个中心平均不推出固定中心的点态界。

写 $r_q(k)=\#\{x\bmod q:x^2\equiv-k\pmod q\}$。由一维有限 Fourier 反演或 Ramanujan 和公式，
$$
 (\mu*r_\bullet(k))(q)=\frac1q\sum_{a\bmod q}^{*}G(a,q)e(ak/q).
$$
于是 $Z_k(s)=\mathscr L_{-4k}(s)/\zeta(2s)$ 的模数 Dirichlet 展开在每个既约频率 $a/q$ 的系数为 $G(a,q)q^{-1-s}$。固定 $H>C$ 后卷积 $f(h/H)$ 将此系数乘以 $H\widehat f(Ha'/q)$，其中 $a'\equiv-a\pmod q$ 是使 $Ha'/q\in[c,C]$ 的唯一可能代表元。在 $q=1$ 的常数模式上该因子取零。全体系数平方可和，因 $|G(a,q)|^2=q w(q)$，而 $\sum q^{-2\sigma}<\infty$。

为严格辨认该平方可和展开与每个整数点的解析延拓，取紧支平滑 $g$ 在 0 附近恒为1，$Y=X^{1/4}$。将 $Z_k(s)$ 的 Dirichlet 系数乘 $g(q/Y)$。对 $X/2\le k\le3X$，Mellin 移线冲过 $g$ 变换在零点的留数，在 $\Re(s+z)=1/2+(\sigma-1/2)/2$ 使用 Dirichlet GRH、基本判别式分解以及绝对收敛的 $1/\zeta(2(s+z))$，误差 $O_{s,\epsilon}(X^\epsilon Y^{-(\sigma-1/2)/2})$。若 $\sigma$ 很大也可只移一个较小固定距离。取充分小 $\epsilon$ 得误差趋零。$H$ 固定时，卷积权的快速衰减允许只考虑上述 $k$ 范围，其余部分即使取固定多项式界也趋零。平滑截断的各既约频率间隔 $\gg 1/Y^2$。整数区间的 Hilbert/大筛不等式或直接的频差分组，给均方为系数平方和乘 $1+O(Y^2\log Y/X)$；后者由每行几何级数绝对值和 $O(Y^2\log Y)$ 得到。单均值同理趋零，或先固定有限频率再用均方逼近。令 $X\to\infty$，平方可和及有界截断给第一式。

最后对固定 $a$ 先和所有 $q$。若 $a$ 为奇数，满足 $(q,a)=1$ 的奇数及四倍数的密度分别为 $\varphi(a)/(2a)$ 和 $\varphi(a)/(4a)$；若 $a$ 为偶数，其互素 $q$ 已全为奇数。两种情形均有
$$\sum_{q\le y}w(q)1_{(q,a)=1}=y\varphi(a)/a+O(\tau(a)).$$
由于 $q\asymp Ha$，分部积分后固定 $a$ 的和为
$$ (Ha)^{-2\sigma}\frac{\varphi(a)}a
 \int \xi^{2\sigma-1}|\widehat f(\xi)|^2d\xi
 +O_{s,f}(\tau(a)(Ha)^{-1-2\sigma}). $$
用 $\sum_a\varphi(a)a^{-1-2\sigma}=\zeta(2\sigma)/\zeta(1+2\sigma)$ 得 (1)。

## 两判别式的相关和

对 $A_0\mathscr L_{-4k}(s)+B_0\mathscr L_{-k}(s)$，复系数 $A_0,B_0$ 固定，第一式的每个被加项多乘
$$ |A_0+\tfrac12 (q,4)^s B_0|^2 . $$
这是前稿的二进关系逐个取奇、偶模数系数而得。令 $U_o=|A_0+B_0/2|^2$, $U_e=|A_0+4^s B_0/2|^2$。第二式中 $\zeta(2\sigma)/\zeta(1+2\sigma)$ 替为
$$
 U_o\sum_{2\mid a}\frac{\varphi(a)}{a^{1+2\sigma}}
 +\frac{U_o+U_e}{2}\sum_{2\nmid a}\frac{\varphi(a)}{a^{1+2\sigma}} .
$$
因此非零的两个判别式组合均保留非零均方。原始全模数 Dirichlet 组合的奇、偶系数分别相当于 $1,-2$。在 $H$ 极限前固定 $s$ 很重要；常数可在 $s\to1/2$ 时变大。

[有限诊断脚本](sample-zagier-wave.py) 在实部 $s=0.51$，用原始奇二次特征的双边不完全 Gamma 公式和平方因子约数卷积独立计算广义 $L$ 值。固定 $4096\le n\le8192$，取截到 $|h|\le32H$ 的平滑单侧波、$H=8,16,32,64$，能逐项输出两种系数的均方根及最大值。它是固定有限截断下的浮点检查，与 (1) 的先取 $X\to\infty$ 的极限有别。
