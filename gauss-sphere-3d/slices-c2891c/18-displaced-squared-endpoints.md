# GRH 下整数平方加同一个实偏移时的均方，偏移可随尺度增长

设 $D(s)=E(s^2)$，$R\ge2$。假设 Dirichlet GRH。对任意 $|b|\le R$，
\[
\left(\frac1R\sum_{R\le j\le2R}\frac{|E(j^2+b)|^2}{j^2+b}\right)^{1/2}
\ll_\epsilon R^\epsilon \left[1+\left(\frac{(1+|b|)^3}{R}\right)^{1/28}\right]. \tag{1}
\]
常数与实数 $b$ 无关。特别地，允许每个 $R$ 选择任意一个 $|b|\le R^{1/3}$，其均方根已达到猜想指数。这不同于先对 $b$ 取上确界再对 $j$ 取均方；后者的部分结果见[整段最大值记录](15-maximal-square-neighborhoods.md)。下文把[两次 Poisson 的平方抽样证明](16-integer-radius-rms-target.md)扩展到这些非等差半径。$[R,2R]$ 上求和仍取整数 $j$，不要求 $j^2+b$ 为整数。

## 依赖偏移的间距引理

设 $1\le M\le R$，$s_j=\sqrt{j^2+b}$，权 $c_n$ 支持在 $n\asymp M^2$ 且 $|c_n|\le M^{-1}$。则
\[
\left\|\sum_n c_n e(s_j\sqrt n)\right\|_{L^2_j}
\ll_\epsilon R^\epsilon\left(1+\frac{M}{\sqrt R}
\left(1+\frac{|b|M}{R}\right)^{1/4}\right).\tag{2}
\]
范数取光滑覆盖 $j\in[R,2R]$ 的归一化平均。有限小 $R$ 用直接估计处理。令 $t=\sqrt n-\sqrt m$。对 $j$ Poisson 后，第 $k$ 个积分的相位为 $t\sqrt{R^2u^2+b}-kRu$，$u$ 在紧含 $(0,\infty)$ 的固定区间。一阶导数为 $R(t-k)+O(|tb|/R)$，二阶导数绝对值在 $b t\ne0$ 时 $\asymp |tb|/R$，更高固定阶导数为 $O_i(|tb|/R)$。只需处理 $t\ge0$，另一半共轭。

令 $A_k=1+|b|k/R$。对 $k\ge1$ 有效范围 $|t-k|\le C A_k/R$ 的每个积分为 $O(A_k^{-1/2})$，这里 $|t|\asymp k$；例外 $|t-k|\ge k/2$ 由一阶导数的快速衰减吸收。有效范围外按 $R|t-k|$ 分层，积分为 $O_B((1+R|t-k|)^{-B})$。负 $k$ 有任意幂衰减。$k=0$ 的总贡献在乘以 $M^{-2}$ 后为 $O(1)$，因为固定 $m$ 时 $\#\{n:|t|\le \Delta\}\ll1+M\Delta$。

单个 $1\le k\ll M$ 的配对数，对 $|t-k|\le\Delta\ll1$ 有
\[
\ll_\epsilon M^\epsilon(M+M^3\Delta).
\]
确实，令 $a=n-m-k^2$，则 $|a|\ll kM$，$|a^2-4k^2m|\ll kM^2\Delta$。零值给 $O(M)$，非零值 $\ell$ 的二次同余 $a^2=\ell\bmod 4k^2$ 的解数至多 $O_\epsilon(k^\epsilon(\ell,4k^2)^{1/2})$。每个剩余类至多有 $O(1+M/k)$ 个 $a$，而 $1\le|\ell|\le X$ 时各最大公因子平方根之和为 $O_\epsilon(X k^\epsilon)$。这在 $\Delta$ 以固定常数为上界时同样成立。更远的积分已任意幂衰减。将 $\Delta=C A_k/R$ 及其外侧二进层代入，除以 $M^2$ 后加总得到
\[
\ll_\epsilon R^\epsilon
\left[1+M^{-2}\sum_{1\le k\ll M}
\left(M+\frac{M^3 A_k}{R}\right)A_k^{-1/2}\right]
\ll_\epsilon R^\epsilon\left[1+\frac{M^2}{R}
\left(1+\frac{|b|M}{R}\right)^{1/2}\right].
\]
开平方即 (2)。临界情形 $b=0$ 只需一阶非驻相与平凡积分界，和原间距引理相同。

## 从原始对偶系数截断，再取一次标量 Poisson 变换

置 $H=R/M$，$A=1+|b|/H$。设 $Y\ge1$ 是 Dirichlet GRH 下平滑截断原频率上的三平方奇异级数的长度。截断余量的系数大小 $\ll R^\epsilon/(M\sqrt Y)$，故由 (2) 在 $L^2_j$ 中花费 $\ll R^\epsilon(1+M A^{1/4}/\sqrt R)/\sqrt Y$。

有限和完全沿用[平方抽样证明](16-integer-radius-rms-target.md)。原模数 $q\asymp P\le2Y$，标量 Poisson 后相位正好为 $e(hs_j^2/d)$，新模数 $d\asymp HP$，分子 $h\asymp P$。由于 $s_j^2=j^2+b$，常数相位 $e(hb/d)$ 吸收在允许任意变化的有界分子系数中。其慢变振幅在 $j/R$ 上有同样的一致导数估计，因 $|b|\le R$。有限线性化引理给每个二进块的均方平方上界
\[
\ll_\epsilon R^\epsilon(1+H^2Y/R).
\]
引理的证明对 $HP\le R^{C}$ 的固定 $C$ 同样有效：只有除数界需要把 $(HP)^\epsilon$ 重新记成 $R^\epsilon$；使用一般的四项表达式，$HP/R\le H^2P/R$ 仍成立。取
\[
Y_0=(M^2/R)A^{1/4}.
\]
当 $Y_0\ge1$ 取 $Y=Y_0$。两部分总成本为 $O_\epsilon(R^\epsilon(1+A^{1/8}))$。当 $Y_0<1$，直接用 (2) 和 $r_3(n)/\sqrt n\ll_\epsilon R^\epsilon$，因为 $M A^{1/4}/\sqrt R=\sqrt{Y_0}\,A^{1/8}$。

另一方面，从物理短壳一侧截断的[均方界](15-maximal-square-neighborhoods.md)对同一个固定 $b$ 给 $O_\epsilon(R^\epsilon(1+H^{3/4}R^{-1/4}))$。故各频段用下式的较小者：
\[
R^\epsilon\left[1+\min\left\{(|b|/H)^{1/8}, H^{3/4}R^{-1/4}\right\}\right].
\]
当 $b\ne0$，两个单项式随 $H$ 一降一升，交于 $H=(|b|R^2)^{1/7}$，交点值为 $(|b|^3/R)^{1/28}$。原空间夹逼的半径位移仍吸收在频段符号中。$M>R$ 的波段在所有端点逐点有快降的 $O_\epsilon(R^\epsilon)$ 界。按二进求和证 (1)。
