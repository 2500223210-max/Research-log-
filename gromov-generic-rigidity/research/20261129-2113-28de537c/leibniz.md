# 用乘积法则从二次变分直接恢复欧氏内积

会话 20261129-2113-28de537c。固定来源为 principal-relations.md（076441eb22c521681d48cddfa77c5e3ed0729c55）及 two-variations.md（27b13152462b738ef048b07382aedd1d0d36de8e）。此处进一步简化第二次变分，不在这一步提取主符号。唯一需要的是同一个度量恒等式在公共度量 jet 处的微分非零。

设在固定源坐标的好邻域里 m_f=m_g，且 H_g⊆H_f、dim H_f=r。令 T 逐点将 f_i 送到 g_i，把法向第二基本形式 h_f 送到 h_g，按切/法直和定义。T 光滑，允许奇异。共同的 Levi-Civita 联络给出 Tf_ij=g_ij，从而 (∂_jT)f_i=0。于是任意环境场 U 在两端分别取 TᵗU 和 U 时，所得度量一次变分相等，因为 ⟨f_i,∂_j(TᵗU)⟩=⟨g_i,∂_jU⟩。平滑伙伴任意，不需任何距离或伙伴一般性条件。

固定好点。取一个普遍成立的有限 jet 恒等式 P(j^s πm)=0，在该点有 dP≠0；π 是选取部分度量分量的满射。记线性泛函
\[
        \Lambda(K)=dP_{j^s\pi m_f}\big(j^s\pi K\big)
\]
作用于光滑对称张量场 K 的芽。由于投影在 jet 上满射，Λ 不恒为零。对任意光滑环境场 U,V，比较两条两参数路径 f+εTᵗU+δTᵗV 与 g+εU+δV 上 P 恒为零的混合导数。P 的二阶微分项因两端一次变分一致而相消。记
\[
 B(U,V)_{ij}=\langle\partial_i U,\partial_j V\rangle+
               \langle\partial_j U,\partial_i V\rangle .
\]
遂有 Λ(B(TᵗU,TᵗV)−B(U,V))=0，对每一对场成立。

对任意标量函数 a，直接展开乘积法则得
\[
 B(aU,aV)-\tfrac12 B(a^2 U,V)-\tfrac12 B(U,a^2 V)
       = 2\langle U,V\rangle\,da\otimes da .
\]
三项中含 dU 或 dV 的项恰好消去。Tᵗ 与标量乘法可交换，故将前一段的恒等式对这三对场作同一组合，得到
\[
    \Lambda\!\left((\langle T^\top U,T^\top V\rangle-\langle U,V\rangle)
                                          \,da\otimes da\right)=0.
\]
取 U=h(x)u、V=v，其中 u,v 为任意常环境向量，h 为任意函数，再取线性函数 a(x)=η·x。如果 c(x)=⟨u,(TTᵗ−I)v⟩ 在标记点非零，则它在较小邻域可逆。改变 h 能使 hc 成为任意标量函数芽。由此 Λ 消灭每个 b(x)η⊗η。常协向量的平方张成全部对称矩阵，有限线性组合便包含每个光滑对称张量场芽。这与 Λ≠0 矛盾。因此每对 u,v 在该点都给出 c=0。结论逐点成立，得到 T 正交。

剩余常数性可直接使用 two-variations.md 的三行极化。它只用到 Tf_i=g_i、Tf_ij=g_ij 和 h_f 满射。从而在 n<q<n(n+1)/2 的全部范围，此步无须挑选两个频率、计算最高次系数或求解标量 Hessian 方程。第一次变分中为获得 H_g⊆H_f 所使用的符号检测仍是本推导的依赖。
