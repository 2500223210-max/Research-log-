# 变动宽度的球壳二阶矩

令 $Y(n)=(S(n)-4\pi n^{3/2}/3)/\sqrt n$，$a(n)=r_3(n)/\sqrt n$。给定非负 $W\in C_c^\infty((1,2))$ 且 $\int W=1$，对整数 $1\le H\le X$ 定义
\[
D_H(n)=\sum_{j=1}^{H}(a(n+j)-2\pi).
\]
结合 [另一会话的有理频率均方近似](../rational-approximation.md) 与本目录中的二次权求和，对 $H\to\infty$、$X\ge H$，得到
\[
\frac1X\sum_n W(n/X)|D_H(n)|^2
=\left(\frac{32\pi^2}{21\zeta(3)}+o(1)\right)\log\min(H,\sqrt X).
\]
这里 $o(1)$ 对 $X\ge H$ 一致。此结论涉及左端点的平均。对数的系数在宽度经过 $\sqrt X$ 时发生的变化，来自有理频率分母的截断。

## 归一化球壳与端点之差

记 $E(t)=S(t)-4\pi t^{3/2}/3$。由 [二次权球的 Poisson 估计](01-hyperbola.md)，对半整数 $T$ 有
\[
\int_0^T E(t)\,dt=O(T\log(2T)).
\]
因为左边除以 $T$ 就是帐篷权 $1-|v|^2/T$ 的求积误差。对任意实 $T\ge1$ 移动到最近半整数即可，用单位立方覆盖得到 $E(t)=O(t)$。在 $X<n<2X$、$H\le X$ 上分部积分两次（分别对 $E$ 的测度导数和原函数）可得
\[
D_H(n)=Y(n+H)-Y(n)+\frac12\int_n^{n+H} E(t)t^{-3/2}dt
=Y(n+H)-Y(n)+O(X^{-1/2}\log(2X)).
\]
此处把原点计入 $S$ 时等式仍然精确。

令 $Q=\lfloor\sqrt X\rfloor$。对既约 $a/q$ 定义 $c_{a/q}=2\pi G(a,q)^3/q^3$、$b_{a/q}=c_{a/q}/(1-e(a/q))$，$e(t)=e^{2\pi i t}$，以及 $P_Q(n)=\sum_{2\le q\le Q}\sum_a^* b_{a/q}e(-na/q)$。引述的均方近似给出 $Y-P_Q$ 的加权均方根为 $O(1)$，在 $n+H$ 处也成立。对后一项只需取有限个固定的光滑窗盖住 $[X,3X]$，每个窗的尺度 $X'\asymp X$，并可选 $X'\ge X$。临近 $X$ 的下端沿用原窗的支集距 $X$ 的固定距离。这样 $Q\le\sqrt{X'}$ 且 $\log(X'/Q^2)=O(1)$。故把 $D_H$ 替换成 $P_Q(n+H)-P_Q(n)$ 的均方根误差一致为 $O(1)$。

## 各个分母的贡献

频率为 $a/q$ 的系数乘上 $e(-Ha/q)-1$。与引述的证明相同，每个分母的系数平方和 $\ll1/q$，因为新增乘子绝对值至多 2。Poisson 求和与分数间距给出其余频率在该行的核绝对值和 $\ll_B(q/\sqrt X)^{B-1}$。所以矩阵的非对角贡献总计 $O(1)$，而对角贡献是
\[
V_Q(H)=4\pi^2\sum_{2\le q\le Q}\frac{k(q)}{q^3}
\sum_{a\bmod q}^*\left|\sum_{j=1}^H e(aj/q)\right|^2,
\qquad k(q)=\begin{cases}1 &2\nmid q,\\0&q=2\bmod4,\\8&4\mid q.\end{cases}
\]
设 $F(t)=\{t\}(1-\{t\})$。对全部模 $s$ 频率利用正交关系，得到 $H^2+s^2 F(H/s)$。Möbius 反演时 $q>1$ 的 $H^2$ 项抵消。加入 $q=1$ 的 $F$ 项为零，因为 $H$ 为整数。于是
\[
\frac{V_Q(H)}{4\pi^2}=\sum_{s\le Q}\frac{F(H/s)}s\sum_{d\le Q/s}\frac{\mu(d)k(sd)}{d^3}.
\]
把内和补至无穷的总代价为 $O(\sum_{s\le Q}s/Q^2)=O(1)$。无限内和等于 $8\kappa(s)/(7\zeta(3))$，其中 $\kappa(s)$ 对奇数为 1，对 $s=2\bmod4$ 为 $-1$，对 $4\mid s$ 为 7。这由分离因子 2 直接得到，其周期平均为 2。

## 对每一宽度计算对数项

记 $M=\min(H,Q)$。去除 $s>H$ 代价 $O(1)$，因为 $F(H/s)\le H/s$。下面证明
\[
\sum_{s\le M}\frac{\kappa(s)}s F(H/s)=\tfrac13\log M+o(\log M).
\]
在本范围内 $M\gg\sqrt H$。给定任意充分小的固定 $\eta>0$，先仅保留 $H^\eta\le s\le\min(M,H^{1-\eta})$，其余代价 $O(\eta\log H+1)$。在这个中间区间，分到模 4 剩余类后，每个固定非零 Fourier 模式 $e(\ell H/s)$ 在 $s\asymp B$ 有一致 $o_\eta(B)$ 的和，对原区间的截段也成立。一个直接论证是，对相位在第 $j$ 阶导数使用经典 van der Corput 高阶导数检验，其尺度为 $|\ell|H/B^{j+1}$。取固定 $j>2/\eta$，该尺度为 $O_{\ell}(B^{-1})$ 或更小，而 $B^j$ 乘以该尺度 $\asymp |\ell|H/B\gg H^\eta$。高阶导数检验给出一致幂次节省。短于 $B^{1-c}$ 的截段用平凡界，较长截段用同一检验，取 $c>0$ 足够小以保留上述 $B^j$ 条件。等差步长 4 只改变常数。对 $1/s$ 分部求和。$F$ 有均值 $1/6$ 与绝对收敛 Fourier 级数，先固定截断阶再令其趋于无穷，得到中间区间由均值提供 $1/3$ 的对数系数。最后令 $\eta\downarrow0$。

所以 $V_Q(H)=(32\pi^2/(21\zeta(3))+o(1))\log M$。在均方根中恢复原序列的 $O(1)$ 代价，平方后仅贡献 $O(\sqrt{\log(2M)})$。这完成了加权二阶矩渐近。所用的全局二阶矩输入见 [Hulse、Kuan、Lowry-Duda 和 Walker](https://doi.org/10.1017/fms.2018.26)。此计算不控制单一端点；高阶矩有额外的近重合频率。
