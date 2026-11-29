# 三、四维指数差树的真实低阶应力

接 tree-exponential-stress.md。三维的三个 p_e 为基，用它们作源坐标。切方程的 T 按逆合同变换，公共 A 的平移变为 e_i，故 T_ii=A(ξ−e_i)。非对角三槽的切方阵行列式为 −2ξ₁ξ₂ξ₃。在 ξ_i=0，其余两行的相容式为 ξ_j² A(ξ−e_j)=ξ_k² A(ξ−e_k)。这迫使 A 在 ξ_i=0 上同时被 ξ_j²、ξ_k² 整除，因为其中一个平移不动另一坐标。若 deg A≤3，A 须被三轴乘积整除。反过来 A=ξ₁ξ₂ξ₃ 在每一坐标面满足相容式，所以伴随矩阵的分子各被三个不同线性因子整除，给出三次多项式应力。因此这个真实树端点的首亏恰为3，并非一般首端结论。

四维记 s=Σξ_i。令 Q 为三种二加二划分的线性式 (ξ_i+ξ_j−ξ_k−ξ_l) 的乘积（每划分取任一符号）。由树模型 det B=const·sQ。对 A=QH，三张划分面上的余式自动为零：在 d_i=4ξ_i−s 非零的一般点，左核为 (ξ_i/d_i)_i；一条边 e=ij 的系数为 ξ_iξ_j(d_i+d_j)/(d_i d_j a_e²)。同侧时 d_i+d_j=0，跨侧时 p_e 平行于该面，故 A(ξ−p_e)=0。在余下的 s=0 面左核为常数向量。对 e=ij，在 s=0 时 Q 的三个因子中，两个不受该平移影响，一个原值为 ±2(ξ_i+ξ_j)，平移后为 ±2(ξ_i+ξ_j−a_e)。故余式等价于三变量恒等式
\[
 \sum_{i<j}a_{ij}^{-2}(\xi_i+\xi_j-a_{ij}) H(\xi-p_{ij})=0,\qquad s=0 .
\]
四因子互素，此一恒等式已足以给真实应力。

边权全相同时 H=s+2a 就足够，故有四次应力。对字典序边权 (2,3,5,7,11,13)，有真实五次应力：取 H 的系数按 1；ξ₁,…,ξ₄；以及 i≤j 的 ξ_iξ_j 字典序排列为
\[
 (-517633716600,\ -22974751800,-45127041960,-58485887460,-72187014900,\
 8981154689,13435288802,8213244877,5134995053,4454134113,3686224301,607974477,
 -767909812,-4614069448,-3846159636).
\]
可在 ξ₄=−ξ₁−ξ₂−ξ₃ 后展开核验，或在前三个变量各取 0,1,2,3 的 64 点检查上式；各变量次数≤3，后者即严格证书。

对应次阶下界可用四张面的左余法样本计算。以下脚本在素数1009下运算；行所用标点来自四张整数线性面，且 d_i 非零才能作除法。故满列秩是清分母后有理矩阵满列秩的证书。

~~~python
import itertools as it
import math
p=1009
edges=list(it.combinations(range(4),2))
weights=[2,3,5,7,11,13]
exps=[e for e in it.product(range(5),repeat=4) if sum(e)<=4]
piv={}
for x in it.product(range(1,8),repeat=3):
    for a in [-sum(x)]+[sum(x)-2*v for v in x]:
        X=x+(a,)
        ds=[(4*v-sum(X))%p for v in X]
        if 0 in ds: continue
        l=[v*pow(d,-1,p)%p for v,d in zip(X,ds)]
        row=[0]*len(exps)
        for (i,j),w in zip(edges,weights):
            Y=list(X)
            Y[i]-=w
            Y[j]-=w
            c=(l[i]*X[j]+l[j]*X[i])*pow(w,-2,p)%p
            for k,e in enumerate(exps):
                row[k]=(row[k]+c*math.prod(pow(z,b,p) for z,b in zip(Y,e)))%p
        for k in range(len(exps)):
            if not row[k]: continue
            if k not in piv:
                piv[k]=[v*pow(row[k],-1,p)%p for v in row]
                break
            r=row[k]
            row=[(v-r*t)%p for v,t in zip(row,piv[k])]
    if len(piv)==70: break
assert len(piv)==70
~~~

因此这个不等权四维树的首亏恰为5。低阶应力限制了这一特定指数模型，不能用来约束其他首端。
