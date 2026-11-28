# 同一核心度量的另一个整体解析实现

设 $n\ge3$，$m=n-1$，$N=n(n+1)/2$。对交接中给出的秩三投影 Veronese 核心，下面的构造在 $\mathbb R^{N-1}$ 中给出同一个度量的自由等距嵌入。它使用经典的自由映射小扰动法。文中的多项式恒等式和正性已独立复算。此结果排除了一条候选反例路线；闭流形问题仍未解决。

## 线性方程

在单位球面的对径商 $\mathbb {RP}^{m}$ 上记 $X=xx^T-I/n$。令 $B=\operatorname{diag}(-2,1,1,0,\ldots)$，$U_0$ 是 $X$ 到 $E=B^\perp\cap\operatorname{Sym}^2_0(\mathbb R^n)$ 的正交投影，$h_0=dU_0\cdot dU_0$。令 $\nabla$ 为标准圆联络，$P_x=I-xx^T$，$b_x=P_x Bx$，$C=P_xBP_x|_{x^\perp}$。球面公式中的量按对径作用下降。在 $x\oplus x^\perp$ 分块下，$dX(v)=xv^T+vx^T$，$\nabla^2 X(H)=2(H-\operatorname{tr}(H)xx^T)$。它们组成迹零对称矩阵空间的一组基。投影后惟一的二阶线性关系为
$$
C:\nabla^2 U_0+2dU_0(b_x)=0 .
$$
$C$ 处处非零，否则 $B$ 的秩至多为二。记 $Lw=C:\nabla^2 w+2dw(b_x)$，$\mathcal P\omega=C:\nabla\omega+2\omega(b_x)$。

若找到一个解析函数 $w$ 和一个解析 1-形式 $\omega$，使
$$
Lw\ne0,\qquad \mathcal P\omega=C(dw,dw)
$$
在整个核心成立，则存在唯一的解析 $E$ 值场 $W$ 满足
$$
\langle dU_0,W\rangle=-\omega/2,\qquad
\langle\nabla^2 U_0,W\rangle=-\operatorname{sym}\nabla\omega/2+dw\otimes dw/2 .
$$
右端与惟一线性关系相容，因而处处可解。微分第一式并取对称部得 $2\operatorname{sym}\langle dU_0,dW\rangle=-dw\otimes dw$。映射 $(U_0,w)$ 的一、二阶导数处处线性无关，由 $Lw\ne0$ 可知最后一维恰好补上所缺的方向。

## 标量函数的显式选取

写 $a=x_1^2$，$b=x_2^2+x_3^2$，$q=-2a+b$，故 $0\le a\le1$，$0\le b\le1-a$。置
$$
G_{aa}=-2a+4a^2+a^2q,\quad G_{ab}=ab(1+q),\quad G_{bb}=b-2b^2+b^2q .
$$
直接微分给出 $L a=-4,\ Lb=4$ 以及 $C(di,dj)=4G_{ij}$，其中 $i,j\in\{a,b\}$。取
$$
\begin{aligned}
p(a)&=5+350a-1533a^2+2160a^3-960a^4,\\
A(a,b)&=-a(576a^4-1620a^3+32a^2b+1437a^2+ab-416a-10)/3,\\
D(a)&=a^3(32a+1)/3,\\
w(a)&=\int_0^a\sqrt{p(t)}\,dt,\qquad \omega=A\,da+D\,db.
\end{aligned}
$$
展开多项式得到
$$
G_{aa}A_a+G_{ab}(A_b+D_a)+G_{bb}D_b-A+D=pG_{aa}.
$$
两边乘四就是 $\mathcal P\omega=C(dw,dw)$。另一式为
$$
Lw=\frac{-4p+2G_{aa}p'}{\sqrt p}.
$$
因 $G_{aa}$ 关于 $b$ 仿射，检验 $Lw<0$ 只需检查 $b=0,1-a$。此时 $G_{aa}$ 分别为 $-2a(1-a)^2$、$a(1-a)(3a-2)$。在 $[0,1]$ 上，$p$ 以及两端的 $2p-G_{aa}p'$ 均严格为正。用 Bernstein 基展开，其可复核的证书如下。对三者分别把区间等分为 $2,8,2$ 段，在每一段仿射拉回 $[0,1]$，以各自多项式次数作 Bernstein 展开。所有系数的最小值依次为 $11/8,\ 57/512,\ 169/24$。直接计算使用同目录的 verify-core.py。

## 精确等距及解析性

置 $F_s=(U_0+s^2W,sw)$，其中 $s>0$。其度量精确为
$$
F_s^*e=h_0+s^4\, dW\cdot dW .
$$
$\widehat F_s=(U_0+s^2W,w)$ 是一致自由的。由 $F_s=\operatorname{diag}(I,s)\widehat F_s$，将自由映射一、二阶导数的配对取逆，其 $C^{2,\alpha}$ 算子范数至多为 $C/s$。这也控制系数的空间导数，不能仅由逐点最小奇异值得出同一结论。

在经典 Günther 不动点式中，给定误差的线性项范数因此为 $O(s^3)$，二次项在半径 $r$ 球内的 Lipschitz 常数至多为 $Cr/s$。取 $r=C_1s^3$ 即得收缩，解的 $C^{2,\alpha}$ 范数为 $O(s^3)$。精确解重新按最后坐标除以 $s$，至多改变 $O(s^2)$，所以仍自由。$U_0$ 原来已是嵌入，源紧且扰动 $C^1$ 小，所得解仍嵌入。

所有输入均解析。用固定圆背景及等变椭圆逆算子构造上述小不动点，其对输入的依赖是 Banach 空间意义下的实解析映射。旋转群作用下解析输入的轨道在每个固定的有限阶 Hölder 空间内均解析；小解惟一及等变性使解的轨道亦解析。在固定一点求值得到解本身在核心上解析。一般的等距解析近似也见 Gromov 的 "Approximation and Regularity"。经典方法参见 [D. Yang, Günther's proof of Nash's isometric embedding theorem](https://math.nyu.edu/~yangd/papers/gunther.pdf)。

## 对管状度量的推论

将所得解析 $U$ 放在 $\mathbb R^N$ 的一个超平面内，取恒定单位法向作为初速度。若 $dt^2+h_t$ 为解析管且 $h'_0=0$，高斯坐标方程是关于 $F_{tt}$ 的非特征 Cauchy–Kowalevski 系统，方程及度量保持检验见 01-free-core.md。由紧性和解析解的惟一性，整个核心有一个统一宽度的双侧等距嵌入邻域。对任意光滑 $h_t$ 同一系统给出整个核心上一致的所有横向形式喷射。故给定的二阶、四阶甚至全套横向喷射均不能以不兼容为由排除这个实现。对任意指定光滑管的精确延拓，以及闭流形整体嵌入，仍须另外处理。
