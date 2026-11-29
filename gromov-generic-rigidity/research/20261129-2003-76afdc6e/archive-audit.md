# 历史输入、量词及本轮证明的依赖

输入为 fbf21edf44d99590bc382dd973868248a8798c29。原始资料位于 danus/legacy/2026-11-29。检索了原文 pp. 129、132，旧论文 PDF 与同版 TeX 的摘要、定理 1.2 及 §§4–7，对照 PROJECT_BRIEF、VERIFY_LEDGER、PENDING_REVISION_NOTES、.provenance.json 与历史验证运行。这里是范围与依赖核查，没有给旧论文作独立全文通过判定。

* 原文取全体光滑映射，允许诱导二次型退化。只模掉目标空间刚体变换。正式命题比较同一开稠密集中的两个元素。随后关于双点的解释若指坏端点投影无处稠密，则是任意伙伴结论。原文未在猜想段规定非紧源的弱或强拓扑。相关页的扫描件与原 PDF blob 为 d0a2677c95591f2044701a27a9eb3268e2139385。
* 旧稿 §4 排除无穷小变形中横向的第二基本形式变分；§5 消去同 span 的线性化正规数据；§6 的中点极化只在中点仍是浸入并处在刚性好区时才适用。旧文取闭球上的 C^k 控制保障这一点。§7 将有限 jet 条件提升到原始浸入 jet，并证明固定标点的映射空间局部结论。任意两个相距很远的端点没有这样的中点保证。即使全等的 f 与 −f 也可有常值中点，说明中点机制本身要求额外假设。圆周平方例只用于否定一般逻辑蕴含。
* 归档的三次整文运行依次记录 wrong、wrong、correct，最终 must_fix=0。文献专项记录是 operator 人工核查。历史旧主定理为 f5ab815815ce43e8，旧 TeX blob 3bcf79bdb8ec69223084eaab46f719dbcd16265e。此次新证明不调用该定理或这些历史回执；它重新建立非线性两端的符号秩、曲率方程、导数框架和映射空间拓扑。
* 撤销表与 _revoked 共识别 18fb27653646c539、b83055c97be9d2da、20dc36e279ce6fb2，主要涉及 OCR 将附近其他定理的非严格端点误读为严格端点。下表所列 28 个活节点的前驱闭包不含它们。这是版本和依赖检查，不提供数学正确性推论。
* 已检索七个旧 worker 的 TASK、notes、events 和共享分类日志。high 追溯原始文献，high2/high3 核查 BBG 和完整加权符号，xhigh/xhigh2/xhigh3 分析横向历史、退化边界与同 span 消去，xhigh4 处理原始 jet、光滑拓扑与最终总装。全局 obstacles、dead_end、counterexample 中尤其相关的是错误延拓射影边界、只靠一个低阶代数 Gauss 条件、未跟踪完整历史。此轮只按真实可构造集合估计维数，再取投影闭包，不将新边界方程当作真实历史。旧 verification.jsonl 中有孤立的非 JSON 行；历史原件及三次整文运行记录保持原样。

## 各环节

|旧输入或尚缺环节|本轮所用的独立论证|
|---|---|
|旧无穷小横向历史|transverse.md 同时计入两个实际端点的符号，不假设第二端点一般|
|第二端点支配的法空间不足|transverse.md 对常秩开片微分外幂消失式，逐阶排除；不在单个秩降点擅自微分|
|旧同 span 微分方程为线性化|same-span.md 推导正定传输度量和非线性 Ricci 方程，逐阶更新真状态的维数|
|从标点到全域，包含秩降|assembly.md 用原始半代数 jet 条件的分层横截及所有点的一二阶导数框架|
|其他会话推导|review-2000.md 单独审阅另一会话的 Taylor/环境线性映射证明；非本会话核心证明的前驱|

## 固定节点闭包

所有路径是同一历史快照 fact_graph/facts/<ID>.md。无前驱写作 ∅。

|ID|Git blob|直接前驱|
|---|---|---|
|14032ef8276c013d|5300b4761bf1590da7702433ddf4c0e6d9c32032|fbe96eb7e9126753|
|19a9a66f6c67867a|1520c81e35878cac88010bbb37f5e5997ef0525a|28df5170e6fe8563|
|28df5170e6fe8563|2ea302eefda649e924817e2be64912039a8fb7fd|∅|
|325bc620f2ab7581|a905035f98bfb060b084337c95598cb4673e3f56|d6940fd332506373, a2505ed5cacdc0a0, 6942df6e8d8f2afb|
|442fb933624bd538|a6aba0d95f6c77dca7f6b997a4e39ede326e9a28|d1d61629401804e1, cc43163824c377fb|
|46dafb510242359c|b338aa758156a665f0a03a3725df322b2d562a2f|b38b20088526020d, cc43163824c377fb|
|490d61d9329ff7c7|cd0dd4b69a8092856458e056d6f4b136cada0010|46dafb510242359c, b38b20088526020d|
|5ed40ac76a7a6fd9|0a59034174df01a6c544b77553a912fe2f6ed2b0|∅|
|6942df6e8d8f2afb|8555b688dd80a57c53718a8656a1590ac3d37721|d6940fd332506373|
|6d53803e8bff0b1c|e03166692ff374fe4e7b0851234a29f307a179bc|d6940fd332506373, 6942df6e8d8f2afb, a19882bd1d131162|
|7f6a211d3315ae3b|8870e3eeb409e99580fad455dcef4477f77c18ee|442fb933624bd538, cc43163824c377fb|
|83262d07e4a149ea|adc038ae3f64e57db9e4e026bbf39da5e18be07d|6942df6e8d8f2afb, c5b0dc4890fa8b00, 8eb8d93b9c43bcb9, 854baf492632f543|
|854baf492632f543|053e3e133b27a59c08e13bfa29030a5f18c0839d|6942df6e8d8f2afb, a19882bd1d131162|
|8eb8d93b9c43bcb9|1996b25de612ae190e9c882628000bc3743f8f06|∅|
|978faa72037df509|c3540b42360d0d3a27b4342c28dba649f38c72cf|∅|
|a0cdbb36114c6988|053631e4401f157d5e0d9b38fd0b013eee1a9f0e|∅|
|a19882bd1d131162|96b6a7673ba263305795fe6a3f9f69cf4cbcb2f2|∅|
|a2505ed5cacdc0a0|010ecb1511fa35eaa30ff6bad92899c9f448d6b9|442fb933624bd538, 8eb8d93b9c43bcb9|
|b38b20088526020d|6f5fe280fa1e28409a21adbe5dad86c4b19fbe18|978faa72037df509, cc43163824c377fb|
|c017bc991d2305ed|6dda973054d61a5272c7d0c71c17132ab7a43aee|∅|
|c0602d3f78380e28|744b6ad1c6bcb82bf608f25264a188571e761ce6|∅|
|c5b0dc4890fa8b00|9d58324fcca31130915fb679c7f5c1e949637b73|∅|
|cc43163824c377fb|2299401fd631e1ffd2a596bdcc62bb9afb47a3f0|∅|
|d1d61629401804e1|91c5afeb3880100bfffd0f90b8fc6ffbbc0351ef|978faa72037df509, cc43163824c377fb|
|d6940fd332506373|2fd3426b7eb224889e9ad3224e407c253894664c|∅|
|f3d3514fd8278b77|7dfd01515b20ca7e7acf8288c85a2848eb6f5fd6|46dafb510242359c, 490d61d9329ff7c7, 7f6a211d3315ae3b, a2505ed5cacdc0a0, 325bc620f2ab7581|
|f5ab815815ce43e8|59dcc252be0cd0809f940e6de0a73806a22ba06b|f3d3514fd8278b77, 83262d07e4a149ea, 5ed40ac76a7a6fd9, 6d53803e8bff0b1c, 14032ef8276c013d, a0cdbb36114c6988, c017bc991d2305ed|
|fbe96eb7e9126753|a1dbefa86aedab348f00ef0056a51f3671b13a56|c0602d3f78380e28|
