# 用实广义相位恢复的已知界判定连续等度量族机制

令 m_R(n) 为在 Rⁿ 中用实对称二次测量 xᵀA_j x 全局辨识 x 到符号 ± 所需的最小数目。相关等价性及数值界是 Wang 与 Xu 的既有结果。以下新用途是选择任意一般欧氏二阶法行以实现同一完整度量的多参数族。设 H⊂Sym²V* 为法形行空间，p=n(n+1)/2，r=dim H，e=p−n−r≥1。

**精确的单块判别。** 商映射 A:Sym²V*→R^(n+e) 是否消去非零实 ξ⊙η，等价于实二次测量是否可能混淆一对不相差符号的向量。这由 (u+v)⊙(u−v)=u²−v² 直接得出。因此在 n+e<m_R(n) 时，每个 H 都有实分解形；一般 H 避复平方，所以它不定且秩二。反之 n+e≥m_R(n) 时，取最少成功测量（其行必独立），再添加独立测量到 n+e 个。双线性测量在非零单位双球上范数有正的最小值，给出一个非空普通实开，其中所有 H 都没有实分解形。故“一个普通实 Zariski 非空开中的每个 H 有不定 rank-two 形”的充要界正是 n+e<m_R(n)。当达到或者越过这个界时，不排除其余几何机制产生可弯补全。

**多块。** 依次在已取法单位轴的正交补里应用上述判别。contact/continuous-k-parameters.md 的同一度量 k 个独立相位及多项式实现于是对每个满足 n+e+k−1<m_R(n) 的 k≥1 成立。这里用既有 n−2 实普通开界的维数背景，即 r≥3k−1；普遍 m_R(n)≤2n−1 自动给 k≤n−1−e。最少测量界对单块的必要性没有升级为找到 k 个正交实法轴的必要性。

**可直接代入的数值。** Wang–Xu 定理 5.1 给 n=2^j+1 时 m_R(n)=2n−1，n=2^j+2 时 m_R(n)=2n−2（j≥1）。例如 n=4,e=1 对一般实二阶 jet 的连续族存在，n=4,e=2 已有无不定法形的实开。对 n≥5，一般下界为

    m_R(n) ≥ 2n−6 floor(log₂(n−1))+6    （n 奇）
    m_R(n) ≥ 2n−6 floor(log₂(n−2))+4    （n 偶）。

因此 n−O(log n) 的全部缺额都可获得一般实连续族。原稿由最高法 Stiefel–Whitney 类得到的初等带可以与这些数值取并。直接引用时应将双线性无零因子、归一化射影嵌入及相位恢复测量界归给前人；这里添加的是实测量数与一般同度量多项式族的对应。Wang–Xu 证明还使用 Davis 的非浸入定理。若要具体固定 n，可直接把 RP^(n−1) 的任一已证非嵌入界换成测量数界。

来源：Yang Wang and Zhiqiang Xu, Generalized phase retrieval: measurement number, matrix recovery and beyond, Applied and Computational Harmonic Analysis 47 (2019), 423–446，尤其 Thms. 2.1、5.1。期刊页 https://www.sciencedirect.com/science/article/pii/S106352031730101X ，作者稿 https://archive.ymsc.tsinghua.edu.cn/pacm_download/360/9155-PR-min_rev_17.pdf 。Donald M. Davis, A strong non-immersion theorem for real projective spaces, Annals of Mathematics 120 (1984), 517–528，https://annals.math.princeton.edu/1984/120-3/p05 。
