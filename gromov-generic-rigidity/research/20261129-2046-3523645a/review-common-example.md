# 两项固定版本的交叉核查

协调者整理本会话两位 Astra 6.2 分工审阅者的返回记录。被审文本均可从提交 `5c5aa0cdd93f149fe7ce3ed21db752907ae089e9` 重取。本记录限定在两项推论，不替代整条新证明链的会话外复核。

## 共用图像

审阅者为 global.md 的作者，审阅 common-witness.md 的完整 blob `4d3516eddc308f73dff844ed2746c66abf053f44`。结论 correct，critical_errors 和 gaps 均为空。审阅者逐一核算，所选边 2i 的权重为零，三角形 1ij 的总权重为零；由权重非零的星形边保证每个顶点被覆盖。对角线解出 v 之后，Laurent 单项式的指数 e_j−e_i 按有序对彼此不同，所有常数对角系数因此为零。一般秩是一条 q 次子式系数的非零条件；增广子式的各项系数对 b 线性，其秩在见证处为 p−r，因为核恰为 H。在同一图像处，嵌套分支标量矩阵也达到满秩（依赖单列的 nested.md 固定版）。由此可以用同一张图验证两个开条件；没有在这张图上断言原 §3 的坏投影也为空。

## 标量刚性仍容许非包含伙伴

审阅者为 symbol.md 的作者，审阅 noncontainment-example.md 的完整 blob `c165fdc4609675b1e9adda390bea03a7c9acf902`。结论 correct，critical_errors 和 gaps 均为空。其核对了复多项式在零点的前两阶导数、Cauchy–Riemann 给出的两个 Gram 矩阵、乘积平直因子的维数，以及两个不同的法向形式。对 D 阶截断，用一个非零 Hessian 条目可求出 b 的 D−2 阶 jet。第三混合偏导给出的线性系统在 Hessian 秩至少二时对 db 单射。依次求导，直至 D−2 阶的 b 导数都为零，包含最后一层。对任意非零直线 H 和 n≥3，可同时消去 u、v 的非零协向量处，h(u,u)≠0 确保秩不降，故增广子式专门化有效。这个例子仅反驳两项测试本身足以排除异跨度伙伴的推论。

三份其他交叉报告为 [nested](review-nested.md)、[global](review-global.md) 和 [symbol 与 assembly](review-symbol-assembly.md)。所有报告均是本轮同团队分工审阅。历史论文和先前完整证明的审阅记录均独立保存。
