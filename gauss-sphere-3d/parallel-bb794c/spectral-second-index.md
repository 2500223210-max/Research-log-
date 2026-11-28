# 真实谱指标与半径平移对几何模数的影响

以下核对 [物理双符号径向波](two-sign-real-wave.md)、[整权 theta 谱行](two-sign-packet-functional-equation.md) 与本组的 [Zagier 谱归约](zagier-short-wave.md)。三个对象的谱参数不能因实 Bessel 相位相似而互换。

## 整权行的几何相位

在 Lorentz/Bianchi 的 $(1,3)$ theta 提升上，自守权为整数 $-1$。已知谱因子为基点评价 $u(o)$ 乘 determinant $d$ 的周期。若在已证明的归一化中 $u(o)$ 对应指标 1，则标准 Kuznetsov 几何实参为 $x=4\pi\sqrt d/c$。设 $R$ 为物理半径、$t$ 为最近整数、$m=|R^2-t^2|>0$。置 $s_0=\sqrt d\,e^r/2$ 和
$$ e^{r_0}=(R+t)/\sqrt m,\qquad r=r_0+u. $$
两个实相位可写成 $2\pi[(R-t)s_0+\sigma(R+t)d/(4s_0)]$，$\sigma=\pm1$。缩放 $u$ 后呈现 $2\pi\sqrt{md}$ 的 cosh 或 sinh 核，然而谱行中的 $e^{\pm i\rho r}$ 同时带 $e^{\pm i\rho r_0}$。它随谱参数变化。

在 [整权余弦行的逆变换恒等式](weight-one-bessel.md) 对应的几何测试里，实际振荡为物理相位再加 $\epsilon x\cosh r$，$\epsilon=\pm1$。恰有
$$ x\cosh r=\frac{4\pi}{c}\left(s_0+\frac{d}{4s_0}\right). $$
因此在任一给定实际支集，必要的驻相条件为
$$ (R-t)+\epsilon\frac2c
   =\left(\sigma(R+t)+\epsilon\frac2c\right)\frac{d}{4s_0^2}.     \tag{1} $$
例如 $s_0\asymp T$、$d\ll T$ 且 $Rd/T^2$ 大于充分大的固定常数时，右侧绝对值远大于 $|R-t|+2$，对所有整数 $c\ge1$ 无驻点。此时缩放导数有一致下界 $\gg Rd/T$，有限次积分分部给任意负幂。这里仅核验单个几何分量；全谱配平、所有水平/符号分量、连续谱正则化与测试的求和范数仍需另证。

若将未带谱平移的完整 Bessel 核误当成几何边的原始核，可读出名义模数 $2/\sqrt m$；(1) 表明该读法漏掉了 $r_0$。即便 $r_0=0$ 在一个辅助变换中被分离，$u$ 支集经过零时，$z=\cosh u$ 的测度 $du=dz/\sqrt{z^2-1}$ 也可在实核 Fourier 变换中留下端点驻相项。

## 可以怎样生成另一个算术指标

整权标准未分歧标量 Hecke 本征行在单位化下有 $a(m)=\lambda(m)a(1)$。这能制造真正的 $m$ 指标，但不提供可统一除去 $\lambda(m)$ 的权。素数 $p$ 处恒等式 $\lambda(p)a(p)-a(p^2)=\chi(p)a(1)$ 可和 $\overline{a(d)}$ 相乘，再以 Hecke 递推将本征值移往 $d$ 端；所得有 $(p,pd)$ 和 $(p^2,d)$ 等额外指标对。它们具有不同的几何实参和模数，须一并处理。使用这些标量恒等式前，还须确认有限 Weil 分量、theta 像的 Hecke 归一化与实际谱测度。

若要求在整数模数 $c=2\ell$ 下**精确保留**未平移实参 $2\pi\sqrt{md}$，候选第二指标便只能是 $m\ell^2$。在某个 $p^{2j+1}\Vert m$ 且 $\lambda(p)=0$ 的未分歧本地行，Hecke 递推使所有奇数幂本征值同时为零。于是每个 $\lambda(m\ell^2)$ 都为零。仅从局部 Hecke 恒等式无法对所有这类谱参数用该平方类恢复 $a(1)$。这条代数论断没有宣称当前筛后全局谱中必有这样的形式。

本组的 Zagier 谱系数则属于另一套半整权 Eisenstein 数据。在 $\Re s=1/2+\eta$，$\eta>0$，非零判别式 $D f^2$ 的局部平方因子
$$ S_{p^j}=\sum_{a\mid p^j}\mu(a)\chi_D(a)a^{-s}\sigma_{1-2s}(p^j/a) $$
非零。令 $z=p^{s-1/2}$，则 $z^j S_{p^j}$ 是 $U_j((z+z^{-1})/2)-(\chi_D(p)/\sqrt p)U_{j-1}((z+z^{-1})/2)$。它是有限路径三对角实对称矩阵带末端对角扰动 $|\chi_D(p)|/\sqrt p<1$ 的特征多项式（自变量 $z+z^{-1}$）。该矩阵的特征值严格在 $(-2,2)$：算子范数至多 2 来自逐边 $2|xy|\le x^2+y^2$，端点严格亏损排除等号。因此所有零点在 $|z|=1$。对于有界素数，$j$ 很大时原几何级数趋向 $(1-\chi_D(p)p^{-s})/(1-p^{1-2s})$，对 $\Im s$ 一致，故逆有界；对于大素数，$S_{p^j}=1+O_\eta(p^{-2\eta}+p^{-1/2-\eta})$ 一致于 $j$。两者给乘积逆 $\ll_{\eta,\epsilon}f^\epsilon$。Dirichlet GRH 再控制 $1/L(s,\chi_D)$，遂可在这条非酉竖线的 Mellin 积分中如实乘上 $\mathscr L_{Df^2}(s)$ 与其倒数。临界线存在允许的 Dirichlet 零点；而且这项代数操作不改变 Bianchi 离散谱中的 $u(o)$。

在上述无驻点区间，若所选固定水平几何分量的 Kloosterman 和满足 $|S(1,d;c)|\ll_\epsilon c^{1/2+\epsilon}$，上面的核界还可以逐 $c$ 绝对求和。令 $F=Rd/T$，固定归一化光滑振幅，$c\le T$ 时对正负几何分支分别积分分部，得 $O_A(F^{-A})$。对 $c>T$ 保留原始 $\sin(x\cosh r)$ 作为振幅，因 $x\cosh r\asymp T/c$，它的任意固定阶缩放导数同样为 $O_A(T/c)$，遂得 $O_A((T/c)F^{-A})$。模数和因而
$$ \ll_{A,\epsilon} F^{-A}\sum_{c\ge1} c^{-1/2+\epsilon}\min(1,T/c)
 \ll_{A,\epsilon}T^{1/2+\epsilon}F^{-A}. $$
这一结论的几何测试为上引余弦行的 sine 核；其他 Whittaker 行的逆核须分别核对。
