# 二维去均值的 Gauss 吹起：BV Hessian 的 Lebesgue 密度

设 $f\in C^2$，$g\in W^{1,1}_{\rm loc}$，且 $Dg\in BV_{\rm loc}$，两映射的完整拉回度量几乎处处相同。于是 $g$ 有局部 Lipschitz 代表。记 $H_g=d(D^2 g)/d\mathcal L^n$ 为 Hessian 矩阵值测度的绝对连续密度。在几乎每个点，包括不要求浸入的点，有全部普通 Hessian Gauss 交替积相等。在首端浸入处，投到各自法空间后仍相等。这里是关于密度的点态代数结论，并未定义二阶测度的分布乘积，也没有证明 Codazzi 的奇异部分消失。

**二维。** 在二维源或一张固定的二维平行叶上，设 $U=Dg$，$x$ 是 $H$ 的 Lebesgue 点且 $|D^sU|(B_R(x))/R^2\to0$。对中在 $x$ 的圆盘，$\fint_{B_R(x)} H(x)(z-x)\,dz=0$。用二维 BV–Sobolev–Poincaré 于 $U(z)-H(x)(z-x)$，即得
$$
 \left(\fint_{B_1}\left|
 \frac{U(x+Ry)-(U)_{B_R(x)}}R-H(x)y
 \right|^2dy\right)^{1/2}
 \le C R^{-2}|DU-H(x)\mathcal L^2|(B_R(x))\ \longrightarrow0 .
$$
相同式对 $f$ 成立。均值在每一端分别取，无须使两个平均梯度相等。对任意常数两列矩阵 $A$，$(Du-A)^t(Du-A)$ 与 $(Du)^tDu$ 相差常张量和 $\operatorname{sym}d(A^tu)$ 的常倍数。缩放源及除以 $R^2$ 后，上述差仍被
$$
 \mathcal S(m)=\partial_{22}m_{11}-2\partial_{12}m_{12}+\partial_{11}m_{22}
$$
在分布中消去。故两端去均值缩放梯度的平方张量有相同 $\mathcal S$。强 $L^2$ 收敛给平方张量强 $L^1$ 收敛，极限取 $H y$。代入 $\mathcal S((H y)^t(H y))=2(|H_{12}|^2-H_{11}\cdot H_{22})$，即得两端相同的标点截面表达式。此处的 Hessian 密度因弱二阶偏导可交换而对称。

**从叶到全源。** 每固定一对独立有理方向，将它们所在平面用线性坐标作平行叶。BV 切片给几乎每叶的切向梯度属于 BV，且其切向 Hessian 的 Lebesgue 密度为原密度在这两切向量的收缩。可先用一维 BV 切片定理沿这两根坐标轴：切向分布导数按横坐标 Lebesgue 测度分解，局部总变差可积；两次 Fubini 将一维切片组合成二维分布导数。原始奇异测度的零 Lebesgue 支撑在几乎每叶亦为面零测集，故不干扰密度识别。相同度量也沿几乎每叶成立。可数方向交给同一全测点集；两边的截面表达是有理方向两向量的普通多项式，遂对所有实方向相等。代数曲率张量由其全部截面值确定，极化恢复所有四指标。BV 切片、近似微分和乘积法则可参阅 Ambrosio–Fusco–Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, ch. 3。

在浸入点完整度量给 $dg_i\cdot dg_j$ 的绝对连续导数，BV 近似微分乘法法则与 Hessian 对称性给
$$
 H_{g,ij}\cdot g_k
 =\tfrac12(\partial_i m_{jk}+\partial_j m_{ik}-\partial_k m_{ij})
 =f_{ij}\cdot f_k
$$
几乎处处。用共同逆度量收缩这些一类 Christoffel 即得两端 Hessian 的切向 Gram 相同，故从普通 Gauss 差中减去切向部分即得法 Gauss 相同。首端只为 $C^2$ 时无需对度量的二阶导数取经典点值。

**先行与边界。** 0026/contact/strong-two-small-codimension.md 已逐段证明 $W^{2,1}$ 情形，使用标点梯度值取代球均值再追踪平均一阶余量。这里简化这个中心化步骤，并扩到 $Dg\in BV$ 的绝对连续密度。2050/hypersurface-weak-gauss-sign.md 的 $W^{2,2}$ 分布 Gauss–Codazzi，和 2050/review-2113-codimension-topology-and-bv.md 的 $D^2g\in BV$（多一阶）均是不同输入。

折叠说明必须保留上述结论的密度限定。取靶单位法向 $\nu$ 使 $\nu\cdot df(x_0)\ne0$，将 $f$ 在 $\nu\cdot(f-f(x_0))<0$ 一侧按过 $f(x_0)$ 的对应超平面反射，在另一侧不变。两支沿光滑界面对齐，得到 Lipschitz 的 $g$ 且 $Dg\in BV$；横截性给梯度的非零跳变。即使首端处处满二框且法行不含纯平方，两支的 a.e. 度量和普通二阶 Gram 仍完全匹配，但其常正交运动分别为恒等与反射，不能合成同一运动。故不得从 a.c. Gauss 推出整个 Hessian 有 $L^\infty$ 密度或整个移动框 VMO。对于真正 $W^{2,1}$ 的伙伴，则无 Hessian 奇异部；若由相同 Gauss 在一般位置再推出完整二阶 Gram，才可据此在该片取得 $D^2g\in L^\infty$，进入另行证明的椭圆或 VMO 闭合。
