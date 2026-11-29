# 一次乘积法则同时给出正交性和常数性

会话 20261129-2113-28de537c。以 principal-relations.md（076441eb22c521681d48cddfa77c5e3ed0729c55）的第一变分结论为输入。以下是同度量光滑伙伴在一个好邻域上的局部比较，n<q<n(n+1)/2，固定源参数。只要求 f 的有限 jet 一般。

记 m 为公共度量，H=H_f 为 f 的标量法向形式之空间。第一变分已经给出 H_g⊆H 及 H⊗R(ξ)∩{ξ⊙v}=0。对每个通用度量多项式 P_I 和输出投影 π_I，令 Λ_I 为其在公共度量处的一阶微分，作用于一个光滑对称张量的 jet。还需要第一变分结论的一种方便用法：

> 若对称张量场 B 满足 Λ_I(aB)=0，对每个标量函数芽 a 和每个 I 都成立，则 B(0)∈H。

确实，取 a=(ξ·x)^s/s!，其中 s 是该 P_I 的最高微分阶，得到 L_I(ξ)π_I B(0)=0。对所有 I 合用正是 principal-relations.md 给出的 H 的核刻画。各坐标均以考察点为原点。

如 two-variations.md（27b13152462b738ef048b07382aedd1d0d36de8e），用 H_g⊆H 构造光滑方阵 T，使 Tf_i=g_i、Tf_ij=g_ij。因此 (∂_jT)f_i=0；在 f、g 两端分别用 TᵗU 和 U 作变化，所得的一阶度量变化处处相等。比较各自度量恒等式的混合二次变分，得到
\[
   \Lambda_I\big( B(T^\top U,T^\top V)-B(U,V)\big)=0,\qquad
 B(U,V)_{ij}=\langle\partial_iU,\partial_jV\rangle+
              \langle\partial_jU,\partial_iV\rangle
\]
对任意场 U,V 成立。该等式建立时没有使用 T 可逆。P_I 的 Hessian 项因两匹配变分的一阶度量变化相同而消去。

令 ω(U,V)=⟨U,dV⟩−⟨dU,V⟩ 为一形式，c(U,V)=ω(TᵗU,TᵗV)−ω(U,V)。乘积法则为
\[
 B(aU,V)-B(U,aV)=da\odot\omega(U,V).
\]
这里 ⊙ 是不除以二的对称积。代入刚才的混合变分等式，得 Λ_I(da⊙c(U,V))=0。注意 c(hU,hV)=h²c(U,V)：含 dh 的两项完全相同，符号相反。任意光滑标量 b 都是两个光滑函数平方之差，因而可进一步在 da⊙c 前乘以任意 b。取 a(x)=δ·x。由上面的核刻画，对每个常协向量 δ 都有 δ⊙c(U,V)(0)∈H。若 c(U,V)(0)≠0，则在有理函数域上 ξ⊙c(U,V)(0) 将是 H 与 ξ⊙T* 的非零公共元素，矛盾。于是 c(U,V)=0，且对一切 U,V 在好邻域内处处成立。

取常向量 u,v 和任意函数 b。等式
\[
  c(u,bv)=b c(u,v)+
     \big(\langle T^\top u,T^\top v\rangle-\langle u,v\rangle\big)db=0
\]
给出 TTᵗ=I。再将 c(u,v)=0 与 d(TTᵗ)=0 相加：前者给出 T dTᵗ−dT Tᵗ=0，后者给出 T dTᵗ+dT Tᵗ=0。故 T dTᵗ=0，T 可逆即得 dT=0。最后由 dg=Tdf 得 g=Tf+b₀。

这条证明对伙伴的法向秩未作先验假设。第一次变分识别 H，第二次变分的同一个乘积法则从 H 的横截性推出 T 为常正交矩阵。全程不需要计算第二基本形式的 Gauss 或 Codazzi 方程、五指标对称性、标量解空间或振荡极限。仍需开稠密有限 jet 条件及独立的固定域整体化。
