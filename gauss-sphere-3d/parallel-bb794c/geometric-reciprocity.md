# 先对 determinant 求和产生真正的第二个 Kloosterman 指标

本稿给出 [真实谱指标核对](spectral-second-index.md) 中一个已匹配的**标量几何行**的精确计算。输入是普通 $S(1,d;c)$ 的 $c$ 平均，尚未证明 Bianchi theta 谱整体等于这个输入。若有非平凡有限 Weil 分量或水平，必须先确定对应剩余类和乘子。结果解释何时确实会产生含有半径平方差的算术指标。

令 $R^2=n\in\mathbf Z$，$t$ 为最近整数，$M=n-t^2$ 带符号。令 $s_0\asymp T$、$d\asymp U$、$c\asymp C$，$T\le R$。用 $e(x)=\exp(2\pi i x)$，固定物理符号 $\sigma=\pm1$ 和几何符号 $\epsilon=\pm1$。分别记
$$ B_c=R-t+2\epsilon/c,\quad D_c=\sigma(R+t)+2\epsilon/c,\quad
 L_+=R,\quad L_-=-t. $$
考虑带固定归一化平滑权的单一模数块
$$
 \mathcal G=\sum_c\frac{v(c)}c\sum_d w(d/U)S(1,d;c)
    \int V(s_0/T)e(B_cs_0+D_cd/(4s_0))\frac{ds_0}{s_0}.             \tag{1}
$$
在物理归一化中另有的 $1/T$ 等因子须按实际来源回乘。可缩放分离的更多权不影响以下代数。$\widehat w(y)=\int w(x)e(-xy)dx$。

## 两次 Fourier 与一次准确互反

按 $S(1,d;c)=\sum_{b\bmod c}^*e((b+d\bar b)/c)$ 展开，对 $d$ 作 Poisson。令 $j=c\ell-\bar b$；对每个 $j$ 有 $b\equiv-\bar j\pmod c$。于是 (1) 等于
$$
 \sum_c\frac{Uv(c)}c\sum_{(j,c)=1}e(-\bar j/c)
 \int V(s_0/T)e(B_cs_0)
 \widehat w\!\left(U(j/c-D_c/(4s_0))\right)\frac{ds_0}{s_0}.       \tag{2}
$$
当 $RU/T\ge R^\kappa$ 有固定幂间隔时，快速衰减使 $j\asymp J=CR/T$（指绝对值），$\operatorname{sgn}j=\operatorname{sgn}D_c$，其他频率在各多项式范围内合计可忽略。$j=0,c=1$ 同样处理。以下只取这样一个有效块。设
$$ s_* =\frac{cD_c}{4j}>0,\qquad z=U(j/c-D_c/(4s_0)),\qquad \delta_j=c/(Uj). $$
换元给
$$
 s_0=s_*/(1-\delta_j z),\qquad
 \frac Uc\left|\frac{ds_0}{s_0}\right|
 =\frac{1}{|j|}\frac{|dz|}{|1-\delta_j z|}.
$$
完整相位为 $e(B_cs_*)$ 乘 $e(B_c s_*\delta_j z/(1-\delta_j z))$。对全部互素的 $j,c$，加性互反给出 $-\bar j/c+1/(cj)\equiv\bar c/j\pmod1$。由于
$$ B_c s_*=
  \frac{(c(R-t)+2\epsilon)(\sigma c(R+t)+2\epsilon)}{4cj}
 =\frac{\sigma M c}{4j}+\frac{\epsilon L_\sigma}{j}+\frac1{cj}, $$
(2) 变成
$$
 \sum_{|j|\asymp J}\frac{e(\epsilon L_\sigma/j)}{|j|}
 \sum_{(c,j)=1} e\left(\frac{\bar c}{j}+\frac{\sigma M c}{4j}\right)A_j(c),  \tag{3}
$$
其中
$$
 A_j(c)=v(c)\int_{1-\delta_j z>0}V\left(\frac{s_*}{T(1-\delta_j z)}\right)
 \widehat w(z)e\left(\frac{B_c s_*\delta_j z}{1-\delta_j z}\right)
 \frac{dz}{1-\delta_j z}.
$$
这是换元恒等式，不以线性化余相为零。取 $q=|j|$, $\nu=\operatorname{sgn}j$。$c$ 的周期算术系数为 $4q$ 周期。对每个 $h$，按 $c=r+kq$, $k=0,1,2,3$，完整有限变换为
$$
 \sum_{c\bmod 4q\atop(c,q)=1}e\left(\frac{\nu\bar c}{q}+\frac{(\nu\sigma M+h)c}{4q}\right)
 =4\,1_{4\mid\nu\sigma M+h}\,
  S\left(\frac{\nu\sigma M+h}{4},\nu;q\right).                     \tag{4}
$$
这包括偶数 $q$。故在 (3) 代入 Poisson 后，每个 $j$ 的内和准确等于
$$ \frac1q\sum_{h:\,4\mid\nu\sigma M+h}
 S\left(\frac{\nu\sigma M+h}{4},\nu;q\right)
 \widehat A_j\left(\frac h{4q}\right).                            \tag{5} $$
现在再对 $q$ 作 Kuznetsov 才产生相应的两个真实谱指标；(5) 的非零 reciprocal 权 $e(\epsilon L_\sigma/j)$ 与 $h$ 必须保留。

## 范围与一个直接估计

在原几何相可能驻相的部分，$|B_c|\ll RU/T^2$。在这样的 $C$ 块上取
$$ C_*=C\min(1,C RU/T^2). $$
若 $C RU/T^2\ll1$，$B_c$ 的导数绝对值 $\asymp C^{-2}$ 保证可行 $c$ 局限于 $O(1)$ 个长度 $O(C_*)$ 的区间。若需在其中放置平滑窗，令 $v$ 在此局部尺度变化；$C_*<1$ 可按一个整数单独处理，或继续用相应窄光滑窗。此时 $s_*/T\asymp1$, $|\delta_j|\asymp T/(RU)$，以及 $B_c s_*\delta_j=O(1)$。对 $c$ 用 $C_*\partial_c$ 微分后仍有界；尤其 $C_* C^{-2}T^2/(RU)\ll1$。所有固定阶的归一导数界从积分中得到，尾 $|z|\gg R^{\kappa/2}$ 可任意幂截断，原紧支 $V$ 保证分母在有效区分离于零。因此
$$ |\widehat A_j(h/(4q))|\ll_B C_*(1+|h|C_*/q)^{-B}. $$
在 $C_*\asymp C$ 的正常长窗口，偏移 $h$ 长度约 $R/T$。由普通 Weil 界 $|S(k,\pm1;q)|\le\tau(q)\sqrt q$，(3)–(5) 对单个有效模数块给
$$ |\mathcal G|\ll_\epsilon J^{1/2+\epsilon}(1+C_*/J). $$
其右端在 $T\le R$ 时为 $O_\epsilon(J^{1/2+\epsilon})$，比直接绝对求 $d,c$ 的 $O_\epsilon(U\sqrt C R^\epsilon)$ 在 $U\gg\sqrt{R/T}$ 的范围有改进。用于整个物理和还须处理 $c$ 的尾部和未完成的谱测度匹配。当 $c\gg T$ 时原 sine 核两符号间有 $T/c$ 因子，单独使用 (5) 的每一指数符号不能自动保留该因子。

同一变元还解释双重驻点：若 $\delta_j$ 很小，积分的首 Fourier 反演值含 $w(B_c s_*c/jU)$，即实际取样的
$$ 4d_*j^2=\sigma M c^2+4\epsilon L_\sigma c+4. $$
这条二次量及 (4) 的整数移位来自原始同余算术，并非将谱评价直接换成另一 Fourier 系数。
