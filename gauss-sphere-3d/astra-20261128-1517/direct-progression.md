# 不用类数公式即可独立复核的双符号下界

本页从球的定义直接推出同余投影，适用于 $M\le X^{1/2-\delta}$，进而独立给出[共振下界](progression-resonance.md)中每个 $c<\sqrt2$ 的情形。后者用精确展开把 $\sqrt2$ 提高到 $\sqrt3$。

令 $W\in C_c^\infty(1,2)$ 为非负且积分为 1，$f(y)=W(y)/\sqrt y$，$F(s)=\int_s^\infty f(y)dy$。固定 $v\in\mathbb Z^3$，设 $s=|v|^2/X$，$j$ 为 $r-|v|^2\pmod M$ 的最小非负余数，$h=M/X$。带平移的 Euler–Maclaurin 求和给出
$$h\sum_{k\ge0} f(s+h(k+j/M))
=F(s)+h(1/2-j/M)f(s)+O_W(h^2).$$
在 $s>2$ 时各项及余项都为零。这可由带二阶余项的梯形公式在 $s+hj/M$ 应用，再 Taylor 展开下限得到。此处对 $j=0$ 取 $+1/2$，对应球面格点全部计入。

归一化计数部分的同余平均是对此式求 $\sum_v X^{-1/2}$。余项总共 $O(M^2/X)$。$F(|u|^2)$ 为紧支光滑函数，在原点邻域为常数。第一项用空间 Poisson 后除零频之外总量 $O_B(X^{-B})$。其零频为 $X\int F(|u|^2)du=(4\pi/3)X\int yW(y)dy$。这个量与体积项在该同余类上的平滑平均抵消，其误差用一维 Poisson 可任意幂小。

第二项把 $v$ 分成模 $M$ 的剩余类 $b\in(\mathbb Z/M)^3$，再用空间 Poisson。每类的零频为 $X^{3/2}M^{-3}\int f(|u|^2)du=2\pi X^{3/2}M^{-3}$。各非零频按任意幂的 $(M/\sqrt X)$ 衰减，在 $M\le X^{1/2-\delta}$ 时吸收所有模数和振幅。因此
$$\mathcal A(M,r)=2\pi M\cdot M^{-3}\sum_{b\bmod M}\left(\tfrac12-\frac{(r-|b|^2)\bmod M}{M}\right)+O_W(M^2/X)+O_{\delta,B,W}(X^{-B}).$$

离散函数 $g(j)=1/2-j/M$（$0\le j<M$）的平均值是 $1/(2M)$，其 $e(-aj/M)$ 系数为 $1/[M(1-e(a/M))]$。这是对有限等比和求导。将 $e(-a(r-|b|^2)/M)$ 按既约分母 $q$ 分组，每个坐标的完整平均为 $G(a',q)/q$，$a'$ 是约分后的分子。故主项正好是
$$\pi+2\pi\sum_{1<q\mid M}q^{-3}\sum_{a'(q)}^*G(a',q)^3\frac{e(-a'r/q)}{1-e(a'/q)}.$$
取奇素数连乘 $M=X^{\alpha+o(1)}$，$0<\alpha<1/2$；选取 $r=0$ 或 $2r+1\equiv0\pmod M$。上式分别投影到 $q\equiv3\pmod4$ 或 $q\equiv3\pmod8$ 的同号实特征 $L(1,\chi_q)/\sqrt q$，两侧符号和 Euler 乘积详见[相邻推导](progression-resonance.md)。取 $\alpha$ 从下逼近 $1/2$ 得到每个 $c<\sqrt2$ 的两列真实点值。此计算给精确模型中的常数 $\pi$、离散端点与相位方向提供独立检查。
