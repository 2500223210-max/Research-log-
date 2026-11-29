# 由度量确定的标量线性方程只有仿射坐标解

会话 20261129-2050-6f8bf0bb，作者推导，待外会话完整审阅。输入限于 second-variation.md（提交 ab86eee33643b305d91821436d5808b6caf0885a，blob 4bea51fb8c4dd4fdfa05637aca067433734477ff）的单恒等式一次变分。全余维直接版本可用 2113 的 principal-relations.md（blob 076441eb22c521681d48cddfa77c5e3ed0729c55）的多行系统。以下给出光滑芽的独立标量闭合步骤。

## 度量给出的线性系统

固定源参数，$n\ge3,\ n<q=n+r<p=n(n+1)/2$。在标点取满足下列有限 jet 开条件的光滑浸入 f，缩小到连通邻域，使条件处处成立。

1. $f_i,f_{ij}$ 联合张满 $\mathbb R^q$，其标量法二基本形式空间 $H$ 维数为 r。
2. 各点存在一个非零实协向量 $\zeta$，使 $H\cap\{\zeta\odot w\}=0$，其中 $w$ 遍历协向量，$\odot$ 为不除以二的对称积。先前符号秩见证给出这个开条件。
3. 对诱导度量 $m=f^*e$，有有限个光滑依赖于 $j^k m$ 的行 $L_\alpha$，其公共核恰为 H。对每个浸入 z，把同一组行取值于 $j^k m_z$，则它们湮灭 $\nabla_{m_z}^2z$ 的每个环境分量。普适度量恒等式的一次变分正给出这个普适性质。在 $q=p-1$ 用一条阶数 $k\le n^2-1$ 的恒等式，取其主符号关于协变量的所有系数为行。在所有正次临界余维直接论证时可用前引的投影行。行湮灭伙伴只要求伙伴给出同样的度量。

记 $\mathcal A=\{u:L_\alpha(j^km)\nabla_m^2u=0\ \forall\alpha\}$ 为此标量系统的光滑解空间。因为 $\nabla_m^2 f$ 是向量值二基本形式，常数和 f 的坐标函数均为解。下面证明它们就是全部解。

## 无穷小等距场的每一分量都是解

若 W 是沿 f 的光滑场，满足 $\langle W_i,f_j\rangle+\langle W_j,f_i\rangle=0$，取 $f_t=f+tW$。其度量为 $m_t=m+t^2(dW)^T dW$。在任意考察点附近的小参数浸入上，都有
$$
  L_\alpha(j^k m_t)\nabla^2_{m_t}(f_t)^b=0 .
$$
在 $t=0$ 微分。系数所用的度量 jet 和 Christoffel 符号一次变化全为零，故 $\nabla^2_m W^b\in H$，即 $W^b\in\mathcal A$。这一步无需把 W 积分成保持度量的变形。仅知某一固定 f 的行空间和 H 相等不足以作此微分；条件 3 的普适性在这里使用。

## 标量解给出特殊的无穷小等距场

任取 $u\in\mathcal A$。有唯一光滑环境向量场 a 同时满足
$$
 u_i=\langle a,f_i\rangle,\qquad u_{ij}=\langle a,f_{ij}\rangle .
$$
其切向部分为 $df(\operatorname{grad}_m u)$，法向部分由它与 h 的配对等于 $\nabla_m^2u\in H$ 唯一确定，因为 $h^*:N_f\to H$ 为光滑同构。微分第一式并减去第二式，得 $\langle\partial_j a,f_i\rangle=0$。

对任意常向量 v、常数 c 取
$$
 W=(\langle v,f\rangle-c)a-u v .
$$
直接算得 $\langle W_j,f_i\rangle=\langle v,f_j\rangle u_i-u_j\langle v,f_i\rangle$，反对称。因此 W 为无穷小等距场，其各分量均属于 $\mathcal A$。固定一点 x，取 $c=\langle v,f(x)\rangle$。在 x 处写乘积的 Hessian，
$$
 \nabla^2 W^b=a^b\nabla^2\langle v,f\rangle-v^b\nabla^2u
                   +d\langle v,f\rangle\odot da^b .
$$
等式中的三个 Hessian 均属于 H。因此对每个常 v 都有 $d\langle v,f\rangle\odot da^b\in H$。浸入性使 $d\langle v,f\rangle(x)$ 遍历全部协向量，尤其可取条件 2 的 $\zeta$。从 $\zeta\odot da^b=0$ 得 $da^b(x)=0$。逐点应用，a 为常向量，于是 $u=\langle a,f\rangle+c_0$。联合二阶张满保证这 q+1 个解线性无关。

## 任意伙伴与无穷小刚性

实际光滑同度量伙伴 g 的每一分量均属于同一 $\mathcal A$，从而 $g=Bf+b$，B、b 均为常量。令 $C=B^TB-I$，则 $E_{ij}=\langle Cf_i,f_j\rangle=0$。由
$$
 2\langle Cf_{ij},f_k\rangle=\partial_i E_{jk}+\partial_j E_{ik}-\partial_k E_{ij}
$$
及一、二阶列联合张满，得各点 $Cf_k=0$。再微分一次得 $Cf_{k\ell}=0$，所以 $C=0$。同理，每个无穷小等距场均为 $W=Bf+b$ 且 $B+B^T=0$。两结论都只对 f 施加一般性，允许全部光滑伙伴、远分支与离散分支。

相对原稿第 3、4 节，非包含伙伴的关联维数消元、嵌套非正交伙伴的消元均可删除。相对本会话此前的单恒等式证明，还可删除两端极化混合变分、法内积与法联络的最高及次高频计算、移动标架的唯一性论证。现用一次变分读出 H，再对由度量给出的线性系统作一次普通微分，由一个特殊无穷小场闭合。无需另证标量 Hessian 高阶秩引理。

以 $q=p-1$ 的单恒等式和上述局部证明为输入，可接已有固定域推广（2046/global.md，blob 2b0dca84cb065a9cc301470c0f519fc1c3d4cfa3）及公共附加坐标降维。固定域取连通、第二可数、无边界光滑流形，紧源通常光滑拓扑，非紧源强 Whitney 拓扑，商去环境欧氏运动并固定源参数。正则好邻域上的标量结论本身不要求源紧。在所有 $n<q<p$ 直接得到 q+1 维标量解空间用的是全余维行。单点有限阶接触、奇点传播和非紧开性各需相应的额外论证。
