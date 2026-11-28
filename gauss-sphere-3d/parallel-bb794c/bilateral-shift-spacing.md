# 保留两边移位的四变量间距估计

2026-11-28。沿用 [合并乘积的推导](merged-product-bound.md) 和 [二维混合差分的平滑权约定](two-dimensional-terminal.md)，从双边短差的已知间距定理推出 Dirichlet GRH 下的候选界
$$
 E_3(X)\ll_\epsilon X^{119/192+\epsilon}.
$$
若一维终端采用经典指数对，得到 $X^{67/108+\epsilon}$。本稿仍待独立核查。

## 两个移位都参与求和

设原归一化双和为 $S=(HB)^{-1}\sum_{h,j}\alpha_h b_j e(f(h,j))$，其中 $\alpha$ 和支持截断可光滑化，$|b_j|\ll\tau(j)$。第一步对 $h$ 作长度为 $U$ 的平移平均，整体 Cauchy 除去 $b_j$。在合并平移对后将正移位的**整个和**置于一个绝对值内：
$$
 |S|^2\ll R^\epsilon\left(U^{-1}+
 \left|\frac1{HBU}\sum_{h,j,0<t<U} w(h,j,t)e(\Delta_t^h f)\right|\right).
$$
权包括 $t/U$ 的光滑自相关，每个变量缩放后统一光滑。对这个三变量和作长度为 $V$ 的 $j$ 平移平均，再对 $(h,j,t)$ 整体 Cauchy。$t$ 在这次平方过程的同一个外指标上。移回 $j$ 后得到
$$
 |S|\ll R^\epsilon\{U^{-1/2}+V^{-1/4}+|\mathcal T|^{1/4}\},\quad
 \mathcal T=\frac1{HBUV}\sum_{h,j,0<t<U,0<r<V} w_1(h,j,t,r)e(\Delta_r^j\Delta_t^h f).
$$
负移位是复共轭，最后四变量权对归一化变量仍统一光滑。对于 $h,j$ 上光滑覆盖等于一的支集扩张、有限驻相余项以及 $b_j$ 的二次平均，均见前两稿。

二进分解 $t\asymp D,r\asymp E$，令 $W=KDE/B$，$\Xi=(HA/Q)^2$。原相位的首项为 $c n^{1/3} h^{1/3}j^{2/3}$。其混合差分**精确**分开成
$$
 c n^{1/3} [(h+t)^{1/3}-h^{1/3}][(j+r)^{2/3}-j^{2/3}].
$$
对余相位的混合导数作两次积分，得到任意固定阶缩放光滑范数为 $O_L(W\Xi)$ 的误差。若 $W\Xi\ll1$，其指数函数是有界光滑振幅，将它及 $w_1$ 用缩放 Fourier 级数分开为 $(h,t)$ 权与 $(j,r)$ 权之和，各权绝对值至多 1，系数的绝对值和一致有界。此论证只要求 $W\Xi$ 有界。

下面两条已有结果给出精确计数尺度。Fouvry–Iwaniec 的间距结论，见 Robert–Sargos [原文 §1, (1.2)](https://perso.univ-st-etienne.fr/rool6510/robert-2006-crelle.pdf)：对于非平凡固定幂 $\alpha$，$d\asymp D,m\asymp H$，$D\ll H^{3/5}$ 时，差集
$[(m+d)^\alpha-m^\alpha]/(DH^{\alpha-1})$ 中相距 $O(1/W)$ 的有序对数为
$$
 \ll R^\epsilon(HD+(HD)^2/W).
$$
为与居中原式一致，令 $m'=2m+d,d'=d$，原差等于 $2^{-\alpha}[(m'+d')^\alpha-(m'-d')^\alpha]$。放开同奇偶筛，仅增大计数。以原文尺度 $X\asymp WH/D$ 代入 (1.2) 即得。固定比率支集可分成有限个 dyad，跨块相近对通过长度 $1/W$ 的单位盒及 Cauchy 控制。本文应用于 $\alpha=1/3,2/3$。Bombieri–Iwaniec 双大筛（同篇原文 Lemma 8）对相位 $e(c'Wxy)$ 及有界权给出平方界为 $O((1+W)\mathcal N_x\mathcal N_y)$，其中两个 $\mathcal N$ 分别为该精度下的近邻对数。因此 $W\gg1$，且 $D\ll H^{3/5}$、$E\ll B^{3/5}$ 时，该块对 $|\mathcal T|$ 的贡献至多
$$
 R^\epsilon\frac{DE}{UV}
 \left[\frac{W}{HD\,BE}+\frac1{HD}+\frac1{BE}+\frac1W\right]^{1/2}.       \tag{1}
$$
这包括了对角及非对角，对剩余有符号和整体估计。将 (1) 平方以考察各项；由于 $W$ 正比于 $DE$，每项乘上 $(DE/UV)^2$ 后在 $D=U,E=V$ 达到上界。

## 四组幂次条件

令 $U\asymp cR^{2g},V\asymp cR^{4g}$。写 $k_0=\log_R K,s=\log_R H,b=\log_R B$，仍仅需 $g>0$。要求 (1) 至多 $R^{-4g+\epsilon}$。足够条件为
$$
 6g\le s,\qquad 20g\le3b,\qquad
 2g\le k_0-b,\qquad 8g\le s+2b-k_0,                              \tag{2}
$$
以及
$$
 k_0+6g-b+2(s+v-u)\le0.                                            \tag{3}
$$
(2) 的第一、二式兼顾短差定理的 $2g\le3s/5,4g\le3b/5$，以及 (1) 中间两项。第三式保证 (1) 的末项连同全部短块的 $W\gg1$。末式来自 $W/(HD\,BE)=K/(HB^2)$。(3) 使 $W\Xi$ 全区有界。在 $g=O(1/\log R)$ 的极短移位处直接用平凡界。各式最严均在 $s=s_0=u-2\rho$，这从 $g,b$ 对 $s$ 的斜率 $3/2,1$ 可见。

## 有理端点

令 $G=1-4\rho$。旧输入覆盖之后，$\rho<i, 2-6\rho<u<4/3-4\rho/3-2i/3$。在 $s=s_0$ 有 $g_0=1-i-3\rho\le G, b_0=2-3i-u/2-2\rho$ 及 $k_0+2g_0-2b_0=2(i-\rho)$。一维终端在 $u\le4-10\rho-4G/\nu$ 可用，其中 $\nu=1-\kappa-\lambda$，证明见上引二维稿。

当 $u\ge2\rho+6G$，有 $s_0\ge6G\ge6g_0$。将 (2) 最末式改写为 $s_0\ge6g_0+2(i-\rho)$，其右边随 $i$ 减小而增大，故由 $s_0\ge6G$ 得出。固定 $u$，$3b_0-20g_0$ 随 $i$ 增加，最差于 $i=\rho,u=4/3-2\rho$；此时所需只是 $3(4/3-4\rho)\ge20G$，即 $\rho\ge4/17$。此外 $k_0-b_0=2\rho-v\ge4\rho-2/3>2G$。在 $s_0$，(3) 的左边等于 $v-2\rho+6g_0\le 20/3-28\rho$，故 $\rho\ge5/21$ 足够。驻相支集和各惯性区间的核查均与前稿一致。

两阈值在 $2\rho+6G=4-10\rho-4G/\nu$ 交接。$\nu=4/21$ 时 $\rho=23/96$，$\nu=1/6$ 时 $\rho=13/54$。两者均大于 $5/21,4/17$，其余各辅助大小皆满足。于是归一化块为 $R^{\rho+\epsilon}$，换成平方半径 $X$ 的指数为 $(1+\rho)/2$。
