# 双图实现、低维界与先例核查

会话 20261129-2052-1f1fdee7。基线 `09dc41a4235ca3ca547b0608a288a805266e4a31`；随后按协调记录比较了 `3e7e76c4553d98a2d566e8adccddcee18103d4a5`。本会话作者推导，**unverified**。所有正面构造在固定参数的实光滑标点芽上，两端实际为多项式，没有源重参数化或远近要求。底域可取连通开球；没有对闭流形、全空间一般性或拓扑作新结论。以下 n≥2, p=n(n+1)/2，正余维 r，q=n+r<p。

## 给定 H 时的一对真实图

令 H:Sym²T→W 满射，T=ℝⁿ，W=ℝʳ，均配欧氏内积。取非零自伴 S，使 A(u,v,z,w)=⟨SH(u,v),H(z,w)⟩ 完全对称。缩放 S 令 I+S 正定，取 B=(I+S)^{1/2}，F=H(x,x)/2，P=A(x,x,x,x)/48。设

    f(x)=(x+grad P,F),       g(x)=(x−grad P,BF).

这里 f(0)=g(0)=0 且 df₀=dg₀ 为标准嵌入，各自在零点附近是切平面上的图。由对称性，D²P(x)(u,v)=A(x,x,u,v)/4，而 ⟨S dF(u),dF(v)⟩=A(x,u,x,v)。于是 Df−Dg（这里 D 表示诱导度量）为 4D²P−(dF)*S dF=0。原点处 f 的 II 正是给定 H，g 的 II 是 BH：grad P 三次，零点二阶导数消失。若 g=Qf+b，常数项给 b=0，一阶给 Q=I_T⊕O，二阶给 OH=BH，满射强迫 O=B，矛盾于 S≠0。这是同一源点比较下的真实非全等，不需要无穷小到光滑解的存在定理。

同跨度在整个邻域成立。定义 (L_x w)_k=⟨S H(x,e_k),w⟩/2，则 (grad P)_{,ij}=L_x H_{ij}。两端普通二阶导数是 (L_x H_{ij},H_{ij}) 与 (−L_x H_{ij},B H_{ij})。再作各自法向投影，这两种关于 H_{ij} 的线性变换在 x=0 均可逆到法空间，可缩球保持可逆。共用 x 坐标时，两端法形式的行空间处处等于 H 的行空间。共同源坐标不能误解为移去一端切图时另行重新配对另一端源点。

另有一个以**固定的二次图**作为中心的完全显式无穷小场。在 f₀=(x,F) 上，Z=(grad P,−S F/4) 满足 L_{f₀}Z=2D²P−(dF)*S dF/2=0。它不是环境 Killing 场，因为 grad P 有非零三次部分，而 f₀ 的环境仿射函数最高二次。A 非零来自 H 满射及 S 非零。于是 f₀±tZ 的共同度量是 Df₀+t²DZ，对固定 |t| 两端相同，但一般随 |t| 改变；这不构成 f₀ 的固定度量连续变形。原先两图则确保**一端** II 固定为 H。对每次给定 H 构造特定高阶补全，不能据此断言任意具有该 H 的既定图可变形。

## 哪种意义下最早为 (7,20)

若仅要求某个特殊 H，最低正余维的严格次临界维数即 (n,r)=(3,1)，可取 H=dx₁²、S=1。此时 F=x₁²/2，P=x₁⁴/48，B=√2，前述公式已给出非全等图。n=2 时没有正余维次临界目标。曲线乘平直因子的连续固定度量例同样存在：以弧长 s 作参数，在第一与末一坐标平面取曲率 a 的圆弧 (sin(as)/a,(1−cos(as))/a)，其余 x₂,…,xₙ 保持不动。所有 a>0 给同一平直度量，且零点固定、导数相同；|a| 是标点曲率不变量。这个低维例属于特殊 H。对于 r=1，若非零标量 S 有上述性质，Gauss 条件等价于标量 H 的所有二阶子式消失，即 rank H≤1，说明这个例子的特殊性。

若要求**每一个满射 H**，则 (7,20) 是按先 n 后 r 排列的首个维数对，在此 q=27、p=28。维数公式给 d=n²(n²−1)/12 个曲率分量，r(r+1)/2 个自伴状态未知。n=3,4,5,6 的最大次临界 r 分别为 2,5,9,14，对应未知数 3,15,45,105，而 d=6,20,50,105。n=7 时 r=19 有 190≤196，r=20 有 210>196。严格大于保证非零核；小于等于本身不能排除核。下面给低于该阈值的实反见证，使最小性具有实质而非只说明某个维数估计失效。

令 E=H*W*⊂Sym²T*，J=E^⊥⊂Sym²T，取自然完美配对。映射 S↦A 识别所有自伴形式与 Sym²E，完全对称部分为 Sym⁴T*∩Sym²E。完全对称 A 的二阶收缩杀掉 J，当且仅当其 catalecticant 两边均经 Sym²T/J 因子化，等价于 A 属于该交。又当且仅当 A 在 Sym⁴T 中湮灭 J·Sym²T。故交的维数等于多项式环按 J 的二次元取商后的四次分量维数。构造使它为零的实 J，就得到一个且通常开稠密多个满射 H，其核为零。

* **n≤6。** 最大 r 时 dim J=n+1，取 x_i² (1≤i≤n) 和 Q=Σ_{i<j}x_i x_j。模所有平方后只剩无平方单项式。n=6 时，乘 Q 的 2→4 矩阵按四元组的补用二元组编号，是 15×15 的不相交关系矩阵。设其核中的边权为 z_{ij}，全和 t，点和 s_i。每行给出 z_{ij}=s_i+s_j−t。对 j≠i 求和，得 s_i=4s_i−3t，故 s_i=t。再用 Σs_i=2t 得 6t=2t，成为 t=0 且 z=0。该矩阵可逆，四次全被消去。令多余变量为零即下推到 n<6；减小 r 时扩充 J 即可。
* **n=7, r=19。** 此时 dim J=9。取七个 x_i²、同一个 Q，以及 R=Σ j(e)² x_e，其中无序边 e=(i,j) 以 1≤i<j≤7 按字典顺序自 1 至 21 编号。模平方，按字典序取 35 个四元组 U 作行。列依次为所有 21 个 Q x_e 及前 14 个 R x_e。U 不含 e 时条目 0；含时前组为 1，后组为 j(U−e)²。该 35×35 整数行列式为 **47482101040488936539112824832**，模 101 等于 **59**。已分别用有限域高斯消元和整数行列式重算。以下是可单独复算的 Python 代码。满秩消去全部四次；所有更小 r 可扩充 J。核零由最大秩开条件保持。

```python
from itertools import combinations
from sympy import Matrix

edges = list(combinations(range(1, 8), 2))
quads = list(combinations(range(1, 8), 4))
number = {edge: i for i, edge in enumerate(edges, start=1)}
columns = [(edge, False) for edge in edges] + [(edge, True) for edge in edges[:14]]

def entry(quad, edge, weighted):
    if not set(edge) <= set(quad):
        return 0
    complement = tuple(v for v in quad if v not in edge)
    return number[complement] ** 2 if weighted else 1

matrix = Matrix([[entry(quad, edge, weighted) for edge, weighted in columns] for quad in quads])
assert matrix.det(method="domain-ge") == 47482101040488936539112824832
```

这只确定“每个 H 都存在非零 S”这一代数判别的首个维数。它不把核零等同于全局刚性，也没有给 n>7 时的完整分界。

## 先例和研究包差异

* M. Dajczer、L. Rodriguez，*Infinitesimal rigidity of Euclidean submanifolds*，Ann. Inst. Fourier 40 (1990), 939–949，定理 1(a,b)（p.941）已给 f₀±tZ 的精确等度量，及 substantial 中心的全等端点迫使 Z 平凡。论文 §3 定理 7 从已有真正变形出发构造双参数的非刚性浸入。两端对称机制已经有明确先例。其定理没有为给定任意 H 和完全对称 A 写出上述指定二形式与三次切修正，也不将每个无穷小弯曲积分成中心度量固定的变化。[原文](https://www.numdam.org/article/AIF_1990__40_4_939_0.pdf)
* M. Dajczer、L. Florit，*Compositions of isometric immersions in higher codimension*，§1 与定理 1 的证明明确以 (α_f,α_g) 和两法丛之差配对构造平坦双线性形式。在此例上，β=(H,BH) 即因 A 的完全对称性成为这种代数数据。该文的刚性/复合定理带其自身低余维与零度条件，并不单凭 β 平坦宣称任意给定数据能积分。[作者原文](https://luis.impa.br/papers/compos.pdf)
* 归档 fact `00dab675b3b63aaf`，blob `47286f9f4d17605066763839755bd2db83d9972d`，已得到**任意满射 H** 在严格维数不等式下的连续同 Gauss 法度量族，明确把微分可实现性排除在旧结论之外。旧 `c0602d3f78380e28` 证明极化/Cayley 中点粘合。首证明包 `proof.md` blob `8fc55a4f78a060f16de973c231084ec632401a3c`、`affine.md` blob `05483065a4e3f19673048f782b9017bce7e03de4`、`gauss.md` blob `d548f777dc0927118668001e563ed4fc255338b7`，给出高阶一般位置下的排除和低维的点态 Gauss 单射例。协调会话 `nested.md` blob `6519e491fd8ecf458b2a258b945d3ab54afe9be4` 用特殊多仿射图证明一般高阶 jet 的标量 Hessian 刚性；其构造目标是刚性见证。均不与本报告内“为每个 H 选一个特殊高阶坏补全”冲突。
* 对以上固定归档、首证明包、协调笔记及公开文献所作定向检索，未定位到具有同一指定 H、同一四次势公式和同维目标的现成定理；这只是检索范围说明，不能作优先权结论。两类已有理论的具体交集、以及本报告给出的维数边界，均与首证本身的完整审阅分开记录。
