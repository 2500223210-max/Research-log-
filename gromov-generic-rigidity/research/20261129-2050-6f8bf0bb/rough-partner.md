# 一阶交换子和标量延拓把比较端的正则性降至 C^s

会话 20261129-2050-6f8bf0bb。作者推导，待独立完整审阅。$n<q<p=n(n+1)/2$，固定参数。沿用 directional-lengths.md 的零阶常投影 $\pi$，特别是指定的 $q+1$ 个方向长度。对一般光滑首端 $f$，设用于恢复 $\pi H_f$ 的单条多项式测量方程真实阶数为 $s$。则比较伙伴只需 $C^{\max(2,s)}$，即可由邻域测量相同推出在较小邻域欧氏全等。统一保守界是 $C^{n^2-1}$。该结论另加一个明示的二阶非空 Zariski 开条件。它不假设比较端预先有联络或法标架。

## 1. 光滑化后仍能读取最高阶测量 jet

用固定坐标标准紧支撑非负卷积核，令 $z_\epsilon=z*\rho_\epsilon$，在任一内紧块工作。对 $r\ge1$、$a,b\in C^r$，若 $ab$ 自身只有通常的 $C^r$ 正则，也仍有偏差估计
$$\max_{|\alpha|\le r+1}\left\|\partial^\alpha\big((ab)*\rho_\epsilon-a_\epsilon b_\epsilon\big)\right\|_{C^0}\longrightarrow0.$$
这里求导的是两个光滑量之差。写 $C_\epsilon(a,b)=(ab)_\epsilon-a_\epsilon b_\epsilon$。低至 $r$ 阶由乘积法则和连续一致逼近即可。最高阶先分配 $r$ 次导数，所得为 $C_\epsilon(c,d)$ 的和，$c,d$ 连续，其中至少一项因子有一阶连续导数。最后一次求导有精确恒等式
$$\partial_j C_\epsilon(c,d)(x)=\int(\partial_j\rho_\epsilon)(x-y)(c(y)-c_\epsilon(x))(d(y)-d_\epsilon(x))\,dy.$$
用连续因子的模连续度及另一因子的 Lipschitz 界，绝对值至多 $C\epsilon^{-1}\omega_c(2\epsilon)\omega_d(2\epsilon)=o(1)$。无需超过一阶的消矩。若 $g\in C^{\max(2,s)}$ 且 $\pi m_g$ 是光滑函数，取 $a,b$ 为其一阶导数的环境标量分量。这些乘积未必分别光滑，但常线性 $\pi$ 与卷积交换，故 $j^s\pi m_{g_\epsilon}\to j^s\pi m_g$ 在内紧块一致。$s=0,1$ 时直接使用 $C^2$ 收敛。注意这一极限不是 $j^sg_\epsilon$ 再多求一次导数的逐项收敛。

## 2. 在各端实际变分后才取极限

设 $\pi m_g=\pi m_f$。在标点 $x=0$ 记 $\Lambda_\epsilon=dP_{j^s\pi m_{g_\epsilon}}$、$\Lambda=dP_{j^s\pi m_f}$ 作用于测量张量 jet。上段给 $\Lambda_\epsilon\to\Lambda$。取 $\phi=(\xi\cdot x)^s/s!$，$u_\epsilon=g_\epsilon^b$。在光滑 $g_\epsilon$ 端的变分 $\phi e_b$ 给 $\Lambda_\epsilon(j^s\pi(d\phi\odot du_\epsilon))=0$。此被测试的 $s$-jet 在标点只含 $u_\epsilon$ 的一、二阶导数，故一致有界。同时在真正首端 $f$ 以 $df((\phi du_\epsilon)^\sharp)$ 变分，给
$$\Lambda\big(j^s\pi(d\phi\odot du_\epsilon+2\phi\nabla_f^2u_\epsilon)\big)=0.$$
相减并取极限，因含 $\phi$ 的项只读标点 Hessian，得到 $L(\xi)\pi\nabla_f^2g^b(0)=0$。$L$ 是首端一般关系的最高阶行，其常向量公共核是 $\pi H_f$。逐点应用得 $\pi\nabla_f^2g^b\in\pi H_f$。不存在对不够光滑的 $g+t\phi e_b$ 作高阶 jet 微分的步骤。任意伙伴无需浸入。

## 3. 先从标量二阶系统提升正规性

在好块光滑选取 $\mathrm{ann}(\pi H_f)$ 的局部基，拉回为对称二阶主符号 $J\subset\operatorname{Sym}^2T$。要求乘法
$$\operatorname{Sym}^{n-1}T\otimes J\longrightarrow\operatorname{Sym}^{n+1}T$$
满射。这是一般开条件：directional-lengths.md 的显式二阶图上，$J$ 包含 $n$ 个坐标平方，每个 $n+1$ 次单项式至少有一个坐标指数大于一。因此一个固定子式在一般开上不消失，不需要 Nullstellensatz。

任一 $C^2$ 解 $u$ 的二阶系统是 $B:\nabla^2_f u=0$（$B$ 遍历上述有限光滑基）。在分布意义求所有 $n-1$ 阶偏导。方程对 $D^{n+1}u$ 的系数矩阵列满秩，因其转置正是上一段的乘法。用光滑左逆可将全部 $D^{n+1}u$ 写成 $u$ 至多 $n$ 阶导数的光滑系数组合。于是分布列 $V=(\partial^Iu)_{|I|\le n}$ 满足 $\partial_j V=A_j(x)V$，其中 $A_j$ 光滑。

这样的分布解实际光滑。取解 $\partial_1 U=A_1U$ 且初值为单位阵的光滑可逆基矩阵，$\partial_1(U^{-1}V)=0$，故 $U^{-1}V$ 是横截面上某分布的拉回。这个初等分布事实可用测试函数看出：沿第一变量积分为零的紧支撑测试函数是该变量某紧支撑函数的导数。对其余方程共轭后，在第一变量以一个固定积分为一的紧支撑函数求平均，即给横截面分布同型的光滑系数系统。按变量数归纳得该分布光滑。若一开始 $s\ge n+1$，则也可直接从上面的最高导数公式逐次提升普通可微阶数。

所以 $g$ 的每个分量均光滑，随后完全适用已有的精确中点和弦距论证。这里用有限型只为提升比较端正则性。原光滑猜想的简化证明无需这个附加条件和本节延拓。

## 固定域与界限

经已有强 Whitney 固定域构造，一般首端在稠密好块上适用此结论，另在整个连通源上一二阶导数联合张满。伙伴全域若为 $C^{n^2-1}$，则至少 $C^3$，可在任一点用相应列组成连续可微 $GF^{-1}$，其导数在稠密好集上为零，故处处为零，给全域一个运动。紧源通常光滑首端拓扑；非紧仍需强拓扑。这种泛性与非紧解析首端的弱邻域中可在人为制造的高阶平坦片上翻折的例子不同。

上述交换子估计仅普遍增加一个测量导数。它并未证明光滑度可减半或 $C^2$ 的一般高余维伙伴一定全等。对于一条单位速平面曲线，若切向角为 $x+(x_+)^\alpha$，$\alpha>1$ 非整数，光滑卷积的速度偏差可因光滑线性角度与粗糙余项的协方差出现 $\epsilon^{\alpha+1}$，而非两个粗余项所给的 $\epsilon^{2\alpha}$。该例提示逐条测量的障碍，不排除特定普适行组合的进一步抵消。
