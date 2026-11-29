# 小余维全部映射的强二阶开稠密与真实二阶弱伙伴

取光滑连通无边界固定源 $M^n$，$q=n+r$，$r\ge1$，$n\ge2r+1$。首端空间是带强 Whitney 拓扑的 $C^2$ 映射空间，亦可限制到其光滑子空间。记 $p_j=j(j+1)/2$，并对 $1\le s\le r$ 置
$$
 d_s=r+s,\qquad
 c_s=s(p_n-p_{d_s})-(n-d_s)d_s-s(r-s).
$$
若所有 $c_s>n$，则有强 $C^2$ 开稠密首端类，每个成员与任一诱导同度量的 $W^{2,1}_{\rm loc}$ 伙伴至同一全域靶刚体运动。以伙伴的局部 Lipschitz 代表表述其逐点值。该结论包括有奇点的首端。

**在先比较。** 2113 的 jacobian-weak-codimension-slices.md（3e3ada2611b470776e371e3db6f0a6862a38b1b5）及 jacobian-weak-codimension-topology.md（1dc7f97fb40887c32a3d84254f8891774824c38e）已给出分裂平坦型根空间、对角极化、普通 Hessian Gram、弱 Gauss 及处处全框延拓；低阶段用非零单法形秩 $>2r$、$H^{(1)}=0$，$W^{3,1}$ 伙伴。下文直接使用其根空间论证，记录按根维分类的真实二阶关联余维、强二阶全域开稠密，并用连通正则域和线性分布左逆允许直接假定 $W^{2,1}$，二维切片上的临界 Sobolev 展开给所需弱 Gauss。

**全部普通二阶关联。** 对每个 $s$ 排除存在一个靶 $s$ 平面 $E$、源 $(n-d_s)$ 平面 $K$，使 $E\perp df(TM)$ 且 $\nu\cdot D^2 f(K,TM)=0$ 对所有 $\nu\in E$。因第一条件，后一式不依赖源坐标二阶选择。固定 $E,K$ 时，对一阶有 $sn$ 个独立线性条件，二阶有 $s(p_n-p_{d_s})$ 个独立条件。忘掉两紧 Grassmann 参数各至多失去 $s(n+r-s)$ 和 $(n-d_s)d_s$ 维，故坏集闭半代数、余维至少 $c_s$。其并可用有限 Whitney 分层；在坐标球应用光滑 jet 横截性，全域强 $C^\infty$ 稠密可避开余维 $>n$ 各层。强 $C^2$ 开性来自二阶截面避开闭集，非紧源允许在局部有限紧块上选不同正容差。再要求 $j^1f$ 横截全组固定秩分层，此为强 $C^2$ 开稠密：矩阵秩的有限 Whitney 分层在紧块上给横截稳定性，局部有限细化给强拓扑；密性同由光滑 jet 横截。两要求可同时取；真实 $C^2$ 空间中先作强 $C^2$ 光滑逼近，再在该光滑端附近使用上述横截性。最低 $s=1$ 已蕴涵处处普通一二阶联合框满，否则非零共同正交法线的 Hessian 为零。没有预设首端为浸入。正则点稠密且连通：非满源秩的每个原像层余维至少 $r+1\ge2$，任两正则点之间的光滑路径可相对端点横截这些层，从而避开全部奇点。

**真实 $W^{2,1}$ 伙伴的二维 Gauss 检验。** 同度量给 $dg\in L^\infty_{\rm loc}$。在一固定二维源坐标平面的平行切片，Fubini 给几乎每片 $g\in W^{2,1}$，并且切片的一二阶导为原弱导的对应收缩。对片内几乎每个标点 $x$ 和每个切梯度分量 $u$，有
$$
 \frac{u(x+\rho y)-u(x)}{\rho}\longrightarrow Du(x)y
 \quad\hbox{于 }L^2(B_1^2).
$$
确实取 $Du$ 的 $L^1$ Lebesgue 点和 $u$ 的 Lebesgue 点，给 $v(t)=u(t)-Du(x)(t-x)$ 用二维临界 Sobolev–Poincaré：
$\|v(x+\rho\cdot)-(v)_{B_\rho}\|_{L^2(B_1)}=o(\rho)$；而 $|(v)_{B_\rho}-v(x)|=o(\rho)$ 由相邻二倍球的平均差有界于 $C2^{-j}\rho\sup_{t\le\rho}\fint_{B_t}|Dv|$，再作几何级数求和。所有球都取中心 $x$。

片内置 $A= D_P g(x)$（两列），$w_\rho(y)=(D_Pg(x+\rho y)-A)/\rho$。则 $w_\rho^t w_\rho\to (D_P^2g(x)y)^t(D_P^2g(x)y)$ 于 $L^1$。标量算子 $S(m)=\partial_{22}m_{11}-2\partial_{12}m_{12}+\partial_{11}m_{22}$ 消所有对称梯度。在片上对 rescaled 度量除以 $\rho^2$ 后应用 $S$：常项消失，交叉项 $A^t w_\rho+w_\rho^t A$ 也是对称梯度，分布恒消。因此两端同度量给各自极限二次场有相同的 $S$，即两端普通 Hessian 有相同截面表达式 $f_{11}\cdot f_{22}-f_{12}\cdot f_{12}$（算子值与之差固定因子 $-2$）。二维临界估计未使用 $n$ 维二阶导平方可积。对一切有理坐标二平面取可数交，经再次 Fubini 得全源几乎处处对所有平面成立，多项式连续性与截面曲率极化给全部四指标 Gauss 差相等。由于 $dg\in W^{1,1}\cap L^\infty$，一次度量弱微分的乘积链式法则给两端同一第一类 Christoffel。

**点上 Gram。** 在正则域，共度量使伙伴几乎处处有满秩一阶列。以公共 Christoffel 和度量去掉普通 Hessian 的切向 Gram 后，两端第二基本形式 $h,k$ 在几乎每点给分裂平坦型 $\beta=(h,k)$，即 $\langle\beta(u,v),\beta(w,z)\rangle_{r,r}$ 全对称。取 $x$ 使 $\beta_x$ 秩最大，$U=\operatorname{im}\beta_x$, $K'=\ker\beta_x$。常秩的一阶微分给 $\beta(V,K')\subset U$，全对称性给同一像正交于 $U$。若 $a=\dim(U\cap U^\perp)<r$，其首端正规投影维至多 $a$。取正交其中的 $s=r-a$ 条法方向。因 $U\subset(U\cap U^\perp)^\perp$，$\dim U\le2r-a=r+s$；这些法形同时消 $K'\times V$，而 $K'$ 至少 $n-d_s$ 维，正中已排除的关联。故 $a=r$，$U$ 本身为最大全迷向空间。每个一般 $x$ 均如此，于是四次对角 $\|\beta(x,x)\|_{r,r}^2$ 恒零，极化得全部法 Hessian 的 Gram 相等。相同度量及第一类 Christoffel 给相同的切向 Hessian 分量 Gram 和一二阶混合 Gram。故完整一二阶列 Gram 相等。

**全域及粗伙伴。** 在正则源小图取首端 $q$ 个独立一二阶列，以其框逆和伙伴对应列得唯一正交 $Q$，几乎处处有 $g_i=Q f_i,\ g_{ij}=Q f_{ij}$。每行 $a\in L^\infty$。用分布微分第一式，再用第二式，得 $\partial_xa\cdot f_y=0$；用第三混合偏导交换于第二式，得 $(\partial_xa)\cdot f_{yz}$ 全对称。两式都是作用于分布 $da$ 的光滑系数零阶线性方程。其联合映射逐点单射：令 $D_x$ 为任意核元素的第 $x$ 收缩，第一组约束使其为法向量；固定 $x$，取 $z\in\ker h(x,\cdot)$，则第二组给 $D_x\cdot h(y,z)=D_y\cdot h(x,z)=0$。因这个核余维至多 $r$，若 $D_x\ne0$ 则某一非零法形秩至多 $r$，违反 $s=1$ 条件。因此 $D_x=0$ 对所有 $x$。单射的光滑矩阵有局部光滑左逆，对分布作用给 $da=0$，故 $Q$ 常。这一步直接适用于光滑首端。对真实 $C^2$ 首端，用下段代替分布矩阵乘法。

固定正则域内中心 $x_0$ 与小球 $B_\rho$，取行 $u=a-(a)_{B_\rho}$。在分布中有
$$
 \partial_j(u\cdot f_i)=u\cdot f_{ij},\qquad
 \partial_k(u\cdot f_{ij})-\partial_j(u\cdot f_{ik})=0.
$$
两式对 $a$ 来自相同的一二阶行，对所减的常向量则来自 $f$ 的混合偏导交换。将左边各系数冻结在 $x_0$ 后得到上段的单射常矩阵作用于 $Du$。残差在 $\dot H^{-1}(B_\rho)=(H_0^1(B_\rho),\|\nabla\cdot\|_2)^*$ 的范数至多
$$
 C[\operatorname{osc}_{B_\rho}Df+\operatorname{osc}_{B_\rho}D^2f
        +\rho\|D^2f\|_\infty]\|u\|_{L^2(B_\rho)} .
$$
前两项来自 $L^2$ 场的分布导数，最后一项来自球的 Poincaré 不等式和第一式的右侧。用中心矩阵的常左逆得 $\|Du\|_{\dot H^{-1}}\le o(1)\|u\|_2$。均值零时球上有缩放一致的 Nečas 估计 $\|u\|_2\le C\|Du\|_{\dot H^{-1}}$：逐分量求 $\mathrm{div}\,v=u$, $v\in H^1_0$, $\|\nabla v\|_2\le C\|u\|_2$，把 $u$ 与该散度配对即可。固定小球吸收误差，得 $u=0$，故 $Q$ 局部常。散度右逆可参看 R. G. Durán, *An elementary proof of the continuity from $L^2_0(\Omega)$ to $H^1_0(\Omega)^n$ of Bogovskii's right inverse of the divergence*, https://mate.dm.uba.ar/~rduran/papers/d2.pdf 。重叠图由全框唯一性对齐，正则域连通，积分给单一刚体；两端连续且正则域稠密，故刚体等式全源成立。

**量级。** 只按一个任意坏法线而用阈值 $2r$，同一关联先给简便的充分区间 $\binom{n-2r+1}{2}-r+1>n$。分根维公式明显加强。例如 $r=2,n=7$ 时 $c_1=9,c_2=24$，而单线 $2r$ 界只有 $5$。在 $n=2r+1$ 上，$c_1=r(r-1)/2+1$。当 $s\ge2$，设 $l=r+1-s$，代入有
$$
c_s=l[(s-1)(r+s)+s(l+1)/2]-s(r-s)\ge r(s-1)l\ge r(r-1).
$$
故 $r\ge6$ 时所有 $n\ge2r+1$ 都满足（从 $n$ 到 $n+1$，$c_s$ 增加 $s(n+1)-d_s>1$）。$r=1$ 时恢复 $n\ge5$。上述余维是坏关联的下界；未声称确定所有源靶对的最小二阶拓扑。

**单个数值判别。** 主管指出 $c_1=\binom{n-r}{2}-r+1$ 实际总取最小。确实在 $n=2r+1$，上段对每个 $s\ge2$ 给 $c_s\ge r(r-1)\ge r(r-1)/2+1=c_1$（此时 $r\ge2$）。以后 $c_s$ 的每步增量为 $sn-r$，不小于 $c_1$ 的 $n-r$。所以只须 $c_1>n$。$r=1,2,3,4,5$ 时本定理的最低 $n$ 依次是 $5,7,9,10,12$，$r\ge6$ 时为 $2r+1$。
