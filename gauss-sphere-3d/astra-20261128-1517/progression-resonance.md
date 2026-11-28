# 平方半径取特定同余类时，正负方向都有超越任意对数幂的偏差

本次研究的下界推导，不依赖 Dirichlet GRH（末段给出无条件处理可能例外特征的方法）。对每个固定 $c<\sqrt3$，我们得到两列趋于无穷的整数，在它们上分别有
$$\pm E_3(n)\ \gg_c\ \sqrt n\exp\left(c\frac{\sqrt{\log n}}{\log\log n}\right). \tag{1}$$
该项仍是 $n^{1/2+o(1)}$。未认定此结论的文献优先权。下面按有限模数模型、解析余项和算术正负号分别核算。

设 $W\ge0$ 光滑支于 $(1,2)$，$\int W=1$。令 $X$ 为平方半径尺度，$M$ 为奇数且无平方因子，$L=X/M$。记 $Y_n=E_3(n)/\sqrt n$ 及
$$\mathcal A(M,r)=L^{-1}\sum_{n\equiv r\bmod M}W(n/X) Y_n.$$
采用 [已在项目内推导的精确余项展开](../working/circle-method.md)，其中
$$Y_n=\pi+\sum_{q>1} V_q(q/\sqrt n) B_q(n)+O(X^{-1/4}),\quad B_q(n)=2\pi q^{-3}\sum_{a(q)}^*\frac{G(a,q)^3 e(-na/q)}{1-e(a/q)}.$$

### 模数大至 $X^{3/4-\delta}$ 的投影

假设 $X^{1/2+\delta}\le M\le X^{3/4-\delta}$，固定 $0<\delta<1/8$。以下足以证明 (1)。当 $q\mid M$，指数相位在所选同余类上是常数。由平坦性和快降，取 $q\le X^{1/2-\epsilon_0}$ 时可将平滑平均权换成 1，误差任意幂小。其余的 $q\mid M$ 无论原权还是替代后的权总贡献都是 $o(1)$：$|B_q(r)|\ll q^{-1/2}\log(2q)$ 且 $\tau(M)=X^{o(1)}$。$\epsilon_0>0$ 可固定为小常数。平均本身的质量为 $1+O_B(L^{-B})$。

当 $q\nmid M$，沿 $n=r+Mj$ 平滑求和。对固定 $q,a$ 和任意 $B$，权的平均
$$\ll_B (1+q/\sqrt X)^{-B}\big(1+L\|Ma/q\|\big)^{-B}.$$
直接由 Poisson 导出；$q/\sqrt n$ 对 $n/X$ 的任意固定阶导数适用同一快降界。可先舍去 $q>X^{1/2+\delta/2}$，用任意幂衰减。对其余 $q\asymp Q$，居中 $1\le |a|\le q/2$，前因子至多 $C/(|a|\sqrt Q)$。写 $Ma=kq+j_0$，其中 $j_0$ 是居中余数。它非零，因 $(a,q)=1$。在此范围 $M>q$，故 $Ma-j_0\ne0$。固定 $a,j_0$ 后，$q$ 是这个非零整数的约数，所以候选个数为 $O_\epsilon(X^\epsilon)$。这一倍增段非投影频率的总绝对贡献至多
$$\ll_\epsilon\frac{X^\epsilon}{\sqrt Q}\sum_{1\le|a|\le2Q}\frac1{|a|}\sum_{j_0\ne0}(1+L|j_0|/(2Q))^{-B}\ll_\epsilon X^{2\epsilon}\frac{\sqrt Q}{L}.$$
也可保留原快降权求和，使 $\sqrt Q$ 的有效上限为 $X^{1/4+o(1)}$。因此总误差是 $o(1)$，一致于 $r$。得到
$$\mathcal A(M,r)=\pi+\sum_{1<q\mid M}B_q(r)+o(1). \tag{2}$$
较短的 $M\le X^{1/2-\delta}$ 还可对球计数直接按格点模 $M$ 分组，用 Euler–Maclaurin 与空间 Poisson 得到 (2)，无需整个有理模型。

### 两个同余类

令 $\chi_q=(\cdot/q)$，$q\mid M$，$q>1$。这些字符原始。当 $q\equiv1\pmod4$，$B_q(0)=0$；当 $q\equiv3\pmod4$，Gauss 和为 $i\sqrt q\,\chi_q(a)$，配对 $a$ 与 $-a$，由 cotangent 表示 $L(1,\chi)$ 得
$$B_q(0)=\frac{2L(1,\chi_q)}{\sqrt q}.$$
在 $2r+1\equiv0\pmod M$ 的同余类，$r\equiv(q-1)/2\pmod q$。有 $B_q(k)-B_q(k-1)= (2\pi/q)\chi_q(-k)$。对于偶特征，半区间和为零。对于奇的实原始字符，经典的半区间公式为
$$\sum_{k=1}^{(q-1)/2}\chi_q(k)=\frac{\sqrt q}{\pi}\big(2-\chi_q(2)\big)L(1,\chi_q).$$
也可直接将半区间的 Fourier 级数按 Gauss 和求和，偶频为零，奇频给出 $1-\chi_q(2)/2$。故第二个同余类的投影系数只在 $q\equiv3\pmod8$ 时非零，此时 $B_q(r)=-4L(1,\chi_q)/\sqrt q$。

### 选取模数

令 $M=\prod_{3\le p\le y}p$，$y=\alpha\log X$，$1/2<\alpha<3/4$。素数定理给出 $M=X^{\alpha+o(1)}$。同时
$$\log\prod_{3\le p\le y}(1+p^{-1/2})=(2+o(1))\sqrt y/\log y.$$
按模 8 的四个奇数剩余类划分，每一类约占加权约数和 $\sum_{q\mid M} q^{-1/2}$ 的四分之一。由字符正交性，非主特征的 Euler 乘积与无扭乘积的比值趋于零，因为 $\sum_{p\le y,\ \chi(p)=-1}p^{-1/2}\to\infty$。对模 4 同理。

若使用本项目允许的 GRH，可直接用 $L(1,\chi_q)\gg1/\log\log(3q)$。也可无条件使用 Landau–Page 定理：导子不超过 $M$ 的原始实特征中至多一个在 1 的 $c/\log M$ 邻域有零点。其余特征在 $[1,1+1/\log^2 M]$ 上有 $L'/L\ll\log^2 M$，来自标准局部对数导数公式、该邻域无零点和单位高度内 $O(\log M)$ 个零点。利用 $L(1+1/\log^2 M,\chi)\ge\zeta(2+2/\log^2 M)/\zeta(1+1/\log^2 M)\gg1/\log^2 M$ 回到 $s=1$。删除至多一个约数的加权质量至多 1，不改变 Euler 乘积的增长。因此两个同余类的均值，去掉有界常数后，正负符号相反，绝对值至少为
$$\exp\left[(2\sqrt\alpha-o(1))\frac{\sqrt{\log X}}{\log\log X}\right].$$
因 $W$ 非负，每个均值都给出 $[X,2X]$ 内相应符号的实际点值。令 $\alpha$ 从下方任意接近 $3/4$ 即得 (1)。Landau–Page 统一例外的一个可查版本见 [Ford、Green、Konyagin、Maynard、Tao，Lemma 7.1](https://www.ams.org/journals/jams/2018-31-01/S0894-0347-2017-00876-2/S0894-0347-2017-00876-2.pdf)。
