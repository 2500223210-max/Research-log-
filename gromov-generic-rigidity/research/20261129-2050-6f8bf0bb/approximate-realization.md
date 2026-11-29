# 普通数据图内的近似可实现性及其误差

会话 20261129-2050-6f8bf0bb。依赖 intrinsic-realizability.md 的规范 \(v_i=e_i\)、Gram \(G\)、接续矩阵 \(K_i\)。作者推导，待独立审阅。与 stable-patch.md 不同，这里输入 Y 可以没有任何已知实现，产出一个明确光滑映射。设 n≤q<p，固定测量与规范图，原始值测量已纳入 Gram 选行。取坐标球 \(B_R(0)\)，其中 G>0，G、K 有界并且相关规范分母不为零。定义
\[
  M_i=\partial_iG-K_i^tG-GK_i,\quad
  C_{ij}=\partial_iK_j-\partial_jK_i+[K_i,K_j].
\]
令 \(\widetilde f\) 为沿半径依次输运仿射框得到的映射坐标。其实际度量对所有给定的零阶速度满足
\[
 \|\pi m_{\widetilde f}-Y\|_{C^0(B_R)}
 \le C\left(R\|M\|_\infty+R^2\|C_{ij}\|_\infty+
                      R^4\|C_{ij}\|_\infty^2\right).
\]
C 可取仅依 n,q、固定线性 π、R sup|K|、初始 |F₀| 和各矩阵范数。在有界小残差范围内末项可并入上一项。相同估计也控制 \(\|m_{\widetilde f}-(e_i^tGe_j)_{ij}\|\)。本式给一个实际近实现，无须先断言误差数据落在度量像上。

**计算。** 取 \(F_0^t F_0=G(0)\)，函数起值为零。以
\[
 \Gamma_i=\begin{pmatrix}K_i&e_i\\0&0\end{pmatrix},\qquad
 \gamma(t,x)=\sum_j x_j\Gamma_j(tx)
\]
作常微分方程 \(\partial_tH=H\gamma,\ H(0,x)=(F_0,0)\)（仿射矩阵最下一行固定为 (0,1)）。记 \(H(t,x)=(F(t,x),f(t,x))\)，\(\widetilde f(x)=f(1,x)\)。F 及其沿径向的输运矩阵由 Grönwall 一致控制，初始 F₀ 选正 Gram 即可。设
\[
                  E_i(t,x)=\partial_{x_i}H(t,x)-tH(t,x)\Gamma_i(tx).
\]
直接求导，零初值，得到
\[
  \partial_t E_i=E_i\gamma+tH\sum_j x_j
        (\partial_i\Gamma_j-\partial_j\Gamma_i+
                  [\Gamma_i,\Gamma_j])(tx).
\]
右端括号的平移列完全为零，因为 \(K_i e_j=u_{ij}=u_{ji}\)。所以线性块满足 \(|E_i^{lin}(t)|\le C_1 t^2 R\|C_{ij}\|_\infty\)；平移块的微分仅为 \(E_i^{lin}\sum x_j e_j\)。积分再得 \(|E_i^{tr}(1)|\le C_2 R^2\|C_{ij}\|_\infty\)。不利用无扭会丢掉这个 R 因子。在 t=1，真实导数列就是 \(F(1)e_i+E_i^{tr}(1)\)。

同时 \(F(t)^tF(t)-G(tx)\) 从零出发，满足系数为径向 K 的线性方程，非齐项为 \(-\sum_jx_jM_j(tx)\)。积分给其范数至多 \(C_3R\|M\|_\infty\)。将真实导数两两内积，线性块的两项误差与平方误差给定理所列三项；投影 π 仅乘固定范数。若 Gram 在球上一致正定，误差充分小，则所得真实度量正定，\(\widetilde f\) 为浸入。

这个估计还给原全等证明的一项操作性含义：在普通图上，判断输入缺陷与实际恢复映射都只需同一次径向线性积分。有限阶数据收敛到可实现基线时，局部条件数由先前点态结果给出。这里没有给不经过好图时的全域向像投影，也没有给所有原微分残差同时满足精确零值的邻近数据。
