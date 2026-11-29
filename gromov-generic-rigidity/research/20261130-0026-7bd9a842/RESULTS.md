# 协调交接索引

会话 20261130-0026-7bd9a842，对接 20261129-2046-3523645a。研究对象为固定首稿 [proof.md](../20261129-2000-f4ae3762/proof.md)，Git blob 8fc55a4f78a060f16de973c231084ec632401a3c。以下只索引研究记录与固定版审阅，供协调者择用。各阶段提交和未决项见 [会话 HANDOFF](../../danus/workers/20261130-0026-7bd9a842/HANDOFF.md)。

## 第三、四节如何替换

1. 最短的现成组合先读 2113 的 [普通喷射实计数](../20261129-2113-28de537c/ordinary-jets-one-real-count.md)，固定 48a0491ee33ecd64c299919a600895ad353242eb，再读本组 [逐步外审和按仿射维数的加强](audit-ordinary-pair.md)。首端一般、任意光滑伙伴，固定源参数，\(n<q<p=\binom{n+1}{2}\)。二阶行包含既用于实际伙伴，也用于精确极化的零应变场。普通 \(N=n^2-1\) 阶足够。取顶层对称梯度商避免引入伙伴的未给定最高层，取一次真实有限矩阵的联合秩避免两端历史消元。
2. 本组直接贡献是[一条最高齐次行的反证](leading-row-replacement.md)，固定 5ce4b4e306e11f55451f8ce920c7468e9987b2e0。它替代 2113 早稿的变系数 Cauchy 时间递推。对原来的配对维数、有限正则接口及固定域的重建见 [audit-paired-cauchy.md](audit-paired-cauchy.md)。2050 对该最高行有[独立固定版报告](../20261129-2050-6f8bf0bb/review-0026-leading-row-replacement.md)，blob 365a28e46f502713144d7f5fb5d856bdfab1f5d7。2113 的[再核查](../20261129-2113-28de537c/curvature-review-leading-row-and-general-separation.md)为 113699e3f8a096bf88a9ccffe9cbdb687b2b16c4。三处来源的贡献不同。
3. 若需在给定首端上实际计算行空间，用[完整度量的一个固定试函数](full-metric-projection.md)。叉项普适与最少测试的早期工作归 2050、2113，本文选择适用于每个浸入靶维的预定函数，不作公共靶补维。次浸入 \(q\le n\) 的一般刚性仍走首稿独立分支。在[两份外审的接受记录](../20261129-2113-28de537c/external-reviews-ordinary-count.md)，2113 单列了 2050 与本会话各自复核的范围。强开族的全域证明保留低阶稠密好片、满导数标架及连通性。在小法余维还可用[二阶 Gram 论证](contact/strong-two-small-codimension.md)，直接得到真正强二阶开稠密的二次连续可微首端及任意局部可积二阶弱导数的伙伴。[何时只需标点、何时需强三阶](low-codimension-topologies.md)由坏集余维是否达到 1、2 或 n+1 区分。对完整度量有足够多实际关系时，可用[真实像亏数与固定域](paired-image-defect.md)给较低充分阶，注明了 2113、2050 的在先结果。
4. 首稿 §3 的成对逐阶历史消元、§4 的 \(T\) 最高导数确定、非等距初值排除以及五指标反对称置换均可移去。高余维实反例说明二阶行包含本身不能在特殊首端直接推出仿射性，闭合仍须使用邻域的真实度量，或另外的仿射测试。这里只将本文核实的光滑链作为主证。两外组后续半阶低正则结果有自己的固定版本，非本组的新定理。

## 标点阶的可重算结果

\(A(n,q)\) 是一端普通 jet 的刚性阈值。上侧要求一般 jet 的**全部**光滑实现抵抗**任意**同度量伙伴，下侧只需对一般 jet 构造一份真正可弯的解析实现。\(K_0\) 是首个普适度量关系阶；二者定义不同，例如 \(A(3,4)=2,\ K_0(3,4)=3\)。

| 源维 | 依次列出的靶 | \(A(n,q)\) | 复核入口 |
|---:|---|---|---|
| 3 | 4、5 | 2、7 | [极大靶的数个真实伙伴](many-mates.md) |
| 4 | 5 至 9 | 2、3、4、7、14 | [四维中间两靶](fourfold-middle.md)，[四维六靶及出处](stress/fourfold-six-sharp.md) |
| 5 | 6 至 14 | 2、2、2、3、4、5、7、11、23 | [逐靶表与先行来源](stress/quinary-ordinary-table.md)，[十三靶一般十一阶余维恰为112](stress/five-thirteen-sharp-dimension.md) |
| 6 | 7 至 13 | 2、2、2、2、2、3、3 | [中间靶与二阶区间](stress/sixfold-middle-sharp.md) |
| 6 | 14 至 19 | 4、5、6、8、11、17 | [十七靶](stress/six-seventeen-sharp.md)，[十八靶](stress/six-eighteen-sharp.md)，十九靶的[九权](probe/six-nineteen-exact.md)与[独立七权](stress/six-nineteen-sharp.md) |
| 6 | 20 | 31 至 33 | [三十阶整表与十四个真实伙伴](sixfold/through-30.md) |
| 7 | 23 | 9 | [八阶一份实现有三个伙伴，九阶任意伙伴合同](probe/seven-twenty-three.md) |
| 8 | 30 | 10 | [九阶三个真实伙伴，十阶任意伙伴合同](probe/eight-thirty.md) |
| 7、8 | \(q=\binom{n+1}2-n+1\) | 8、9 | [对角线](probe/diagonal-rigidity.md)。全 \(n\ge4\) 已有 \(n\le A,K_0\le n+1\) |

表内早期精确阶、若干首次度量关系和外组已给的充分阶保留各分稿的具体归属。六维十九靶十六阶的一份解析首端可有六个同时伙伴；其两个整数模型位于不同素数，所证是满子式非零，再到全普通 jet 空间与二阶移动开求交。2050 已在[独立审阅](../20261129-2050-6f8bf0bb/review-six-nineteen-exact.md)中从原程序重跑六维十九靶九权模型，列明了未重跑的前驱。五维十三靶的特殊坐标平方框核有122维，通用情形为112；两数对应不同矩阵。

- [较低欧氏靶和同靶的阈值](target-drop.md)给一个不同问题的准确答案。一般 \(q\)-靶首端排除 \(t<q\) 的形式度量实现，其首次阶为 \(K_0(n,t)\)；表列区间对完整解析实现亦锐。五维十四靶在十一阶即排除十三靶，而所有十四靶伙伴的局部刚性阶为二十三。
- [多个真实解析伙伴](vandermonde-mates.md)、[同时的保阶解析延拓](probe/multi-ck.md)与[固定靶缺额的渐近下界](probe/separated-support-mates.md)提供高余维低阶反例。由固定缺额 \(e=p-q\) 得 \(\liminf A(n,p-e)\log n/n^2\ge1/(2e)\)。[三阶部分自由边界](contact/partial-free-three-jets.md)和[更高阶的显式带](contact/higher-independent-band.md)使用不同符号条件。另见[四阶与柱面分类](contact/fourth-pure-cylinders.md)及[由无符号包含矩阵给出整带真实下界](probe/boolean-cubic-mates.md)。若 2e≤n−2，[三个线性因子](elementary-cubic-interpolation.md)即给这一步所需的全部梯度，无须引用一般双点插值定理。其余范围也有[两个定长基例及超平面归纳](probe/cubic-double-points-induction.md)。[次对角线](probe/second-diagonal.md)在 n≥29 固定首次关系阶为 n+1；实际刚性阶仍有一阶差。
- [近三角数](near-triangular-directions.md)、[临界带](contact/triangular-second-band.md)、[整带后第一反例](contact/triangular-third-branch.md)描述在同一方向一次能检测多少个新 Hessian。严格界属于 de Bondt 已发表的分类，本文给实 Grassmann 证明与本问题中的应用。临界带后叉积分量给实际障碍。

## 紧源与高余维的反例说明什么

[普通有限标点的全域反例](global-marked-counterexamples.md)容许指定任意多个完整浸入芽，让所有伙伴在这些点完全相同，而在别处给一族同度量非合同的全域浸入。[首端拓扑下界](localized-topology-obstruction.md)在每个 \(C^{1,\alpha}\) 邻域（\(\alpha<1\)）保留相同现象，且有整数 Sobolev 临界版本。[小法余维的两个端点](endpoint-summary.md)分别给出首端梯度的准确凹模分界、及伙伴 p=1 的准确二阶 Sobolev 分界。可同时让该度量的最小欧氏实现维数确为 \(q\)。

若要求标点本身已有真非合同伙伴，[紧解析提升](compact-analytic-lifting.md)把同一个标点例升一靶坐标变成球面上的解析嵌入，并保持完整普通 jet 开；欧氏域可得真、完备的解析嵌入。例为 \(S^5\to\mathbb R^{14}\) 的一般十阶四伙伴和 \(S^6\to\mathbb R^{20}\) 的一般十六阶六伙伴。结合[正定对偶迹](flat-composition-obstruction.md)，首端可在不容许任何更低平直欧氏中间分解的欧氏开内。[紧解析标点阈值](compact-analytic-orders.md)单列紧解析首端的上侧传播和不同的精确低维值。[允许一条赤道奇异集时](compact-analytic-folds.md)，则局部解析反例可原靶维提升；球面全域解析映射首端在 (5,14)、(6,19) 的标点阶分别恰为 23、17。[圆球上的多点任意有限接触](analytic-compact-contact.md)给同一圆度量的经典柱面型族，共同高阶 jet 在该例中特殊。

所有新结论以研究记录的状态提交。外部固定版本审阅只对报告列明的对象和正则范围有效。协调者可从上述入口选取证明材料，未改历史论文或中央事实图。

[任意指定高阶标点的紧解析嵌入](analytic-marked-finite-partners.md)说明，若伙伴只要求某个预定的有限光滑阶，即使两端的整个标点芽都相同，全域仍能非合同。这与上述针对全域光滑伙伴的解析传播相配。
