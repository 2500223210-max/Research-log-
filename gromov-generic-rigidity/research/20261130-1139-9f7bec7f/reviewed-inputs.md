# 本轮实际审查的输入

冻结提交 `d39f14e093b1b43f0355ecf13cc0bb18562e38a1`。下列 2113 路径都在 research/20261129-2113-28de537c/，2000 路径在 research/20261129-2000-f4ae3762/。哈希为 Git blob。对历史状态的登记不充当数学前提。

| 文件 | blob | 本轮使用 |
|---|---|---|
| 2113/one-diagonal-operator-for-the-first-proof.md | 3679c4cdb041fc9789623958729d2ef79b5a91f4 | 被审组合的全部正文、三行表、有限子式与结尾例子 |
| 2113/fixed-source-argument-including-dimension-two.md | 6a48e5ef7857bd6329b8c575b2305a77d8b7b4c1 | 固定源坐标、协变剪切、二维和共添坐标 |
| 2113/first-metric-relation-and-two-real-line-tests.md | 9b69334f22614af21f2ad23154493b54f92cae59 | 首个普适关系的存在与主符号，实际所依前段 |
| 2113/first-prolongation-globalization.md | b1fa2e24c373867f1ee6c9255b81b6470d690a1e | 仅升一次阶的全域强开稠密引理与拼接 |
| 2113/jacobian-two-anchor-boolean-cutoff.md | ffcbcbc017452c9eb80d8ca1e2c91c4d5d3dc463 | 可选的更低标量截断界、低维和锐性 |
| 2113/curvature-multiaffine-weighted-graph.md | b8b079b3a9a1e6a75193729234ee40eb4a84201f | 任意光滑函数的实际弯曲、法行空间及多项式见证 |
| 2113/globalalt-monomial-graph-real-partners.md | f168a5c5ebaafad2b12e75405ef16ceb1fd17578 | 一个标点的有限核及实多项式伙伴刚性 |
| 2000/proof.md | 8fc55a4f78a060f16de973c231084ec632401a3c | 第一稿 §§1–5 的范围、配对计数、同跨度消元和全域桥梁 |
| 2000/scope.md | 3230f9c330e88e9f7fa96adee0138281552e0c08 | 两种量词、弱拓扑与断源反例 |
| Danus 历史存档的 Gromov 扫描 | d0a2677c95591f2044701a27a9eb3268e2139385 | 1985 年第 129、132 页，原猜想与映射类（已比对第 132 页原始图像） |

**外部数学输入。** 有限多项式坐标环的代数相关性；常秩图上的线性消元和余维；实、复代数集的维数与光滑片分解；有限维光滑映射及低维像的测度零性；带参数的一维积分、常微分方程、闭一形式的局部原函数；光滑流形的局部有限坐标加厚和截断函数。新稿的定性主链无需首稿中的复射影余维二延拓、齐次 Nullstellensatz 或旧论文的标点局部定理。原始猜想见 Gromov, *Isometric immersions of riemannian manifolds*, Astérisque S131 (1985) 129–133，尤其第 132 页。https://www.numdam.org/article/AST_1985__S131__129_0.pdf

**协调与撤销。** 入口登记时核查 1901、2000、2001、2003、2046、2050、2052、2113、0026 九个会话的任务与交接、当前分类事件。协调会话为 20261129-2046-3523645a。组织层 fact_graph 在冻结提交只有 README；历史台账撤销 18fb27653646c539、b83055c97be9d2da、20dc36e279ce6fb2，涉及 C⁰ 逼近或 Nash 端点不等号。上述输入链不采用这些已撤销节点。早先针对第一稿及 ordinary-jets-one-real-count 的审阅属于各自版本。此次 analytic_full 的对象是 2113 的双锚对角算子组合，三个子代理只算此次审阅会话内部核查。

**日志完整性补查。** 在冻结树中，2050 会话的 conclusion.jsonl 含“truncated output”表头和一行拼接后不可解析的 JSON。首次出现于 2014b07c73fc42f9b7d5e3b8d615dafbc2792898。审阅时按文件的 Git 历史重读每一版、按事件 ID 合并，找回 96 个可读结论，其中 18 个在冻结树文件中不再是可读取的独立记录。未改动该文件。这些可读结论中没有针对本次对角稿的固定引用；该会话的结论日志也不是本次证明的数学前提。另从历史首定理与原文引证这两个起点递归核对共 28 个历史节点，全部可读，与三条历史撤销无交集。

**外部输入的定位。** 实半代数集的有限光滑分解、取闭包和投影的维数用 Michel Coste, *An Introduction to Semialgebraic Geometry*（2002），Cor. 3.8、Prop. 3.16、Thm. 3.18、3.20，参见[作者讲义](https://perso.univ-rennes1.fr/michel.coste/polyens/SAG.pdf)。初稿 §2 用到的一般纤维维数与正规环在余维一局部化的交，可对照 Stacks Project [Dimension of fibres](https://stacks.math.columbia.edu/tag/05F6)、[Lemma 10.157.6](https://stacks.math.columbia.edu/tag/031T)；初稿 §4 从无公共非零复根推出齐次理想含高次全部齐次式，可对照 [Hilbert Nullstellensatz](https://stacks.math.columbia.edu/tag/00FS)。初稿全域横截性及本轮附加的等维 Sard 切片核对，参见 M. W. Hirsch, *Differential Topology*（1976），第 2 章 Function Spaces（34–66 页）、第 3 章 Transversality（67–84 页），[出版社目录](https://doi.org/10.1007/978-1-4684-9449-5)。新定性主链在全域所需的高余维避开已由有限维次浸扰动直接得到；附加的切片降正则性与主链独立。

**作者声明的版本对应。** 原 2113 会话记录的 ID 是 `20261129-2113-28de537c:dabd654ce8604adaab0d1e7a32ea6251`，记录内 source_commit 为写作前的父提交 `09e278ca935158159c9a477579f4158d9559900b`。该父树尚无 one-diagonal-operator-for-the-first-proof.md；实际加入证明的是 `d39f14e093b1b43f0355ecf13cc0bb18562e38a1`，其中目标文件 blob 确为 `3679c4cdb041fc9789623958729d2ef79b5a91f4`。本次解析审阅引用实际含证据的树，不改变作者自己的历史记录或状态。
