# 顶层度量商的显式径向代表

这是对[最高层与有限正则性](ordinary-top-layer-and-regularity.md)中齐次 Saint-Venant 逆的一项简化。对次数 \(k\ge1\) 的对称张量值齐次多项式 \(E_{ij}(x)\)，下式给出它模齐次对称梯度的唯一径向代表，并将有限接触时所需的修正一次写出。\(x\) 是标点处的源切变量；所有多项式系数均在普通坐标中取值。使用未除以二的对称梯度 \(e(v)_{ij}=\partial_i v_j+\partial_jv_i\)。

## 两次微分代替闭一形式积分

令
\[
 W_j=x^a E_{aj},\qquad S=x^a x^b E_{ab},\qquad
 v_j(E)=\frac1k\left(W_j-\frac{\partial_jS}{2(k+1)}\right),\qquad N(E)=E-e(v(E)).
\]
Euler 齐次公式给 \(x\cdot v=S/[2(k+1)]\)，于是
\(x^i e(v)_{ij}=k v_j+\partial_j(x\cdot v)=W_j\)。因此 \(x^iN(E)_{ij}=0\)。反之，若 \(x^ie(u)_{ij}=0\) 且 \(u\) 齐次 \(k+1\) 次，先与 \(x^j\) 收缩得 \(2(k+1)x\cdot u=0\)，再得 \(ku_j=0\)。于是 \(e(u)=0\)。每个等价类恰有这一个径向代表，\(N^2=N,\ \ker N=\mathcal D_k\)。沿齐次对称梯度的修正由唯一的 \(v(E)\) 给出。

将四个二阶导数明确展开以固定符号与收缩次序，有
\[
 \boxed{\displaystyle
 N(E)_{ij}=\frac{x^a x^b}{k(k+1)}
 \big(\partial_{ab}E_{ij}+\partial_{ij}E_{ab}
       -\partial_{aj}E_{ib}-\partial_{ib}E_{aj}\big).}
\]
例如第一项收缩给 \(k(k-1)E_{ij}\)。第二项给 \(\partial_{ij}S+2E_{ij}-2\partial_i W_j-2\partial_j W_i\)。末两项相加、暂不取负号，给 \((k-1)(\partial_iW_j+\partial_j W_i-2E_{ij})\)。代回即得 \(E-e(v(E))\)。四指标按右边的槽位排列；若先取一对反对称槽作径向收缩会恒得零。

## 普通映射的二阶导数直接给全部最高商系数

若 \(m_{ij}=\langle f_i,f_j\rangle\)，用四指标恒等式消去三阶导数后，
\[
 N(m^{[k]})_{ij}=\frac{2}{k(k+1)}
 \left[
   \langle x^a f_{aj},x^b f_{ib}\rangle
   -\langle x^a x^b f_{ab}, f_{ij}\rangle
 \right]_{[k]}.
\]
这里 \([\,]_{[k]}\) 取 Taylor 式的 \(k\) 次齐次项。右边只用 \(j^k f\)。故可直接用
\((j^{k-1}m,\ N(m^{[k]}))\) 作[最高层商](ordinary-top-layer-and-regularity.md)的一套固定坐标。最高层需在径向子空间内选独立线性坐标后再取首次普适关系；若保留全部冗余槽，恒等式 \(x^iN_{ij}=0\) 本身即为线性假关系。径向子空间维数为 \(p\binom{n+k-1}{n-1}-n\binom{n+k}{n-1}\)。这是完整顶层维数减去自由向量多项式 \(v\) 的维数，刚才的唯一性亦证明 \(e\) 在齐次 \(k+1\) 次是单射。

- 对邻域完整度量相同的 \(C^k\) 两端（\(k\ge2\)），四指标恒等式的两个右边到 \(k-2\) 阶一致，所以两个 Taylor 度量顶差 \(E\) 有 \(N(E)=0\)。一次代入 \(v(E)\) 得 \(E=e(v(E))\)，可以删去闭一形式的两次积分与另外的齐次多项式存在性论证。若需光滑代表且标点 \(df\) 满秩，逐槽解 \(\langle f_i(0),Z\rangle=v_i(E)\)，取正确符号加 \(k+1\) 次齐次 \(Z\) 即可。
- 对单点有限数据，低于 \(k\) 的度量层相同，再比较**完整矩阵** \(N(m^{[k]})\)。一般好首端、足够接触阶以及低靶先补到最大靶的要求仍如前述。径向规范对线性换坐标等变。非线性换坐标会把低层混入单个顶层；双方低层相同使这些混项在差中抵消。
- \(k=1\) 时全部线性度量层均可补，故 \(N=0\)。\(k=2\) 时分母为 6。只看 \(W\) 或单个函数 \(S\) 会丢失商数据：二维 \(E=(x_2\,dx_1-x_1\,dx_2)^2\) 具有 \(W=S=0\)，却有 \(N(E)=E\ne0\)。\(k=0\) 的普通零阶度量直接保留。
- 在同一三维五靶整数图上，[径向程序](checks/quotient-ternary/radial.py)直接对上面的二阶导乘积线性化，再同 \(E-e(v(E))\) 逐普通列核对。保留冗余读数，六阶 \(504\times420\) 矩阵的秩为 396，七阶 \(720\times600\) 的秩为 579。两项在 101 和 103 上皆一致；七阶的特征零上界另见[商检验](ordinary-top-layer-and-regularity.md)。[完整输出](checks/quotient-ternary/radial.txt)。

这是一条齐次线性兼容计算。经典的黎曼度量正规坐标 Taylor 展开与曲率喷射之间的对应有更广的非线性内容；此处只固定一个最高齐次层，无需调用完整的喷射同构定理。相关背景见 T. Jentsch, *The Jet Isomorphism Theorem of Riemannian Geometry*, v2 (2026), [原文](https://arxiv.org/abs/1509.08269)。

三维线弹性复形中的直接先例为 S. H. Christiansen、K. Hu、E. Sande, *Poincaré path integrals for elasticity*, J. Math. Pures Appl. 135 (2020), 83–102，[作者稿](https://arxiv.org/pdf/1801.07058)，§3.2, Theorem 4。其三维齐次算子在输入次数 \(r=k-2\) 时分母 \((r+2)(r+3)=k(k+1)\)；四指标的收缩顺序与此处未除二的应变约定已在上式逐项确定。本文不将这一齐次线性投影作为原创定理。

**共同换参的手算。** 平面恒等 \(f(x,y)=(x,y)\) 原有 \(N(m^{[2]})=0\)。取 \(\phi(x,y)=(x+xy,y)\)，\(D\phi(0)=I\)。新度量二次部分 \(E=(y\,dx+x\,dy)^2\)，而 \(\partial_{11}E_{22}+\partial_{22}E_{11}-2\partial_{12}E_{12}=2\)。所以 \(N(E)=(y\,dx-x\,dy)^2/3\ne0\)。与 \(f\) 同度量的平面转动在同一换参下得到相同的非零代表。要同时看非零顶差，可取 \(f_0=(x,y,0),g_0=(x,y,xy)\)；两端的二次径向代表由换参前的 \(0,N(E)\) 变为 \(N(E),2N(E)\)，差始终为 \(N(E)\)，因为共同的零、一阶度量层相同。
