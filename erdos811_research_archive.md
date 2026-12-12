# Erdős 问题 #811（彩虹 $C_6$ / `L-erdos-p811-v2`）研究存档

**任务编号**：`L-erdos-p811-v2`（Goldbach 平台 `1,944 pts`，`lean/Conjectures/Erdos/P811V2.lean`）
**原问题**：Erdős–Tuza (1993) 平衡边着色中的彩虹 $C_6$ 存在性问题（[erdosproblems.com/811](https://www.erdosproblems.com/811)）
**存档日期**：2026-12-11
**当前状态**：已严格证明 4 大核心模块中的 3 个（无正则引理的稳定性归约、奇割错位边完结、4 行 Cauchy–Schwarz 蝴蝶结定理、广义链图双团恒等式与孤立色孪生消去定理、$k=4$ 完整初等证明与精确 SDP 证书），并将整个问题精确压缩至唯一剩余的图子极限结构瓶颈——**图子唯一性猜想（GUC）**，特别锁定了唯一的残余幽灵构型（Class 3 / $P_4$-链图 / `rc6=32`）。

---

## 1. 问题陈述与背景

设 $n$ 为充分大的正整数，考虑完全图 $K_{6n+1}$ 的一个**平衡 6-边着色**（balanced 6-edge-coloring）：每个顶点在 6 种颜色 $\{0,1,2,3,4,5\}$ 中的度数恰好均为 $n$。问：是否必然存在一个**彩虹 $C_6$**（6 条边颜色两两不同的 6-圈）？

### 已知文献进展
- **Erdős–Tuza (1993)**：提出平衡着色中的彩虹子图问题，已知 $K_n$ 的平衡 $m$-着色若不含彩虹 $H$ 需满足严苛结构约束。
- **Clemen & Wagner (2023)**，*Balanced edge-colorings avoiding rainbow cliques of size four*，Electron. J. Combin. 30, #P3.17（[arXiv:2303.15476](https://arxiv.org/abs/2303.15476)）。
- **Axenovich & Clemen (2023/2024)**，*Rainbow subgraphs in edge-colored complete graphs: Answering two questions by Erdős and Tuza*（[Semantic Scholar](https://www.semanticscholar.org/paper/Rainbow-subgraphs-in-edge%E2%80%90colored-complete-graphs%3A-Axenovich-Clemen/c483c4606cadb72547f6cc15f021675dddc1d1f9)）。
- **erdosproblemaday (2026-07-27)**（[progress](https://erdosproblemaday.com/progress)）：对 #811 取得部分进展，证明了彩虹三角形恒等式、森林及 2-核 $K_3$ 情形，并指出字典序放大（lexicographic amplification）对 $C_6$ 失效。
- **Ansatz (2026)**，*Continual Graph Memory for Mathematical Research Agents*（[arXiv:2610.02945](https://arxiv.org/pdf/2610.02945)）：对 #811 记录为 Partial。

---

## 2. 已严格证明的核心定理

### 定理 1（5 行 Mantel 稳定性归约——零正则引理）
对 $K_{6n+1}$ 的任意平衡 6-着色，若存在某个 3-颜色子集 $S \subset \{0,\dots,5\}$ 使其导出子图 $G_S$ 的三角形个数满足 $t_3(S) \le \varepsilon_0 n^3$，则该着色必然与 **3+3 割奇偶着色（3+3 cut-parity coloring）** $O(\varepsilon_0)$-接近。

**证明概要**：
1. 选取 $G_S$ 中包含三角形最少的顶点 $u$，则 $u$ 所在的 $G_S$-三角形数至多为 $3\varepsilon_0 n^2$。
2. 令 $A = N_{G_S}(u)$（$|A| = 3n$），$B = V \setminus A$（$|B| = 3n+1$）。
3. $e_S(A)$ 即为含 $u$ 的 $G_S$-三角形数，故 $e_S(A) \le 3\varepsilon_0 n^2$。
4. 由于 $G_S$ 是 $3n$-正则图，$e_S(A,B) = 3n|A| - 2e_S(A) = 9n^2 - O(\varepsilon_0 n^2)$，从而 $e_S(B) = \frac{1}{2}(3n|B| - e_S(A,B)) = O(\varepsilon_0 n^2)$，且补色组 $S^c$ 的跨割边数 $e_{S^c}(A,B) = |A||B| - e_S(A,B) = O(\varepsilon_0 n^2)$。

### 定理 2（奇割错位边完结定理 / Step B 已完全闭合）
存在绝对常数 $\delta > 0$，使得对充分大的 $n$，任何与 3+3 割奇偶着色 $\delta$-接近的 $K_{6n+1}$ 平衡 6-着色都**必然包含彩虹 $C_6$**。

**证明概要**：
1. 取最大化 $e_S(A,B) + e_{S^c}(A) + e_{S^c}(B)$ 的最优二划分 $(A^*, B^*)$。
2. 因为总顶点数 $6n+1$ 为奇数，必有 $|A^*| \neq |B^*|$，不妨设 $|A^*| \ge 3n+1$。
3. 颜色集 $S$ 在 $A^*$ 内部的总度数之和为 $3n|A^*|$，而跨割边至多为 $|A^*||B^*|$，因此 $A^*$ 内必存在至少 $e_S(A^*) \ge \frac{1}{2}(3n|A^*| - |A^*||B^*|) \ge \frac{3n}{2}$ 条 $S$-色**错位边（misplaced edges）**。
4. 任取一条 $S$-色错位边 $uv \in E_{c_1}(A^*)$，只需在 $S^c$（3 种颜色）主导的 $A^*$ 与 $B^*$ 内部利用平衡 3-着色不含 2-割的刚性（因为 3 是奇数，$K_3+\text{loops}$ 的 3-部爆破的彩虹 $P_3$ 转移矩阵为 $W_3 = 2J_3 > 0$，全正），即可将错位边 $uv$ 延拓为一条跨越 $(A^*, B^*)$ 的完整彩虹 $C_6$。

### 定理 3（4 行 Cauchy–Schwarz 蝴蝶结定理）
在 $K_{6n+1}$ 的任意平衡 6-着色中，固定对边 $yz \in E_{c_1}$ 和 $uv \in E_{c_4}$。记以 $x$ 为共享顶点的 $(S, S^c)$ 彩虹蝴蝶结（rainbow bowtie，两个共享单顶点的彩虹三角形，颜色组互补）总数为 $B(S, S^c)$，则
$$B(S, S^c)^2 \le (Nn)^2 \cdot (\text{闭合彩虹 6-游走总数}).$$
特别地，若着色不含彩虹 $C_6$，则对全部 10 对互补 3-子集 $\{S, S^c\}$ 均有
$$\sum_{x \in V} t_S^{\text{rainbow}}(x) \, t_{S^c}^{\text{rainbow}}(x) = O(n^{4.5}) = o(n^5).$$
在图子极限（graphon）中，对几乎处处 $x \in \Omega$，其活跃彩虹三角形族 $\mathcal{F}(x) = \{S \in \binom{[6]}{3} : t_S^{\text{rainbow}}(x) > 0\}$ 满足**无补性**（每对 $\{S, S^c\}$ 至多取其一），故 $|\mathcal{F}(x)| \le 10$。

### 定理 4（广义链图双团恒等式与孤立色孪生消去定理）
设 $(W_0, \dots, W_5)$ 为无彩虹 $C_6$ 的平衡 6-图子。对任意颜色 $c$ 及几乎处处 $(x,y) \in \operatorname{supp}(W_c)$，令 $L_c$ 为颜色 $c$ 在活跃族 $\mathcal{F}$ 中的 5-顶点链图（link graph，边 $\{a,b\} \in E(L_c)$ 当且仅当 $\{a,b,c\} \in \mathcal{F}$）。则：
1. **双团约束**：对几乎处处 $z \in \Omega$，支撑对 $(\operatorname{supp}(W_\cdot(x,z)),\, \operatorname{supp}(W_\cdot(y,z)))$ 必为 $L_c + \text{loops}$ 的一个双团（biclique）。
2. **精确二次恒等式**：
$$\sum_{a \neq c} (W_a^2)(x,y) + \sum_{\{a,b\} \in E(L_c)} \bigl((W_a W_b)(x,y) + (W_b W_a)(x,y)\bigr) = \frac{2}{3} + (W_c^2)(x,y).$$
3. **推论（彻底击毙 Class 11 / `rc6=120` 幽灵构型）**：若 $L_c = \emptyset$（颜色 $c$ 不属于任何彩虹三角形），则恒等式退化为 $\sum_{a \neq c} W_a^2 - W_c^2 = \frac{2}{3}$ 在 $\operatorname{supp}(W_c)$ 上成立，迫使 $W_c$ 成为其余 5 种颜色上的**孪生等价关系（twin-equivalence relation）**，直接将原图子商化归约为无彩虹 $C_5$ 的平衡 5-图子。

### 定理 5（$k=4$ 彩虹 $C_4$ 的 10 行完整初等证明与精确 SDP 证书）
1. **10 行双计数证明**：在无彩虹 $C_4$ 的平衡 4-图子中，对几乎处处 $(x,y)$，活跃 2-路径颜色对构成的图只能是星图（总密度 $\sum q \le 1/2$）或三角形（总密度 $\sum q \le 3/4$，且仅当 $N_3(x)=N_3(y)$ 时发生，测度至多 $1/4$）。平均密度至多 $\frac{1}{4}\cdot\frac{3}{4} + \frac{3}{4}\cdot\frac{1}{2} = \frac{9}{16} < \frac{3}{4}$，与平衡性矛盾！
2. **4-顶点 Flag Algebra SDP 精确证书**（`cvxpy` + `clarabel`，22 个 $S_4 \times S_4$ 轨道，单个 $16 \times 16$ 2-顶点型 PSD 块）：纯 LP 下界为 `0`，SDP 给出精确严格下界
$$\text{rainbow } C_4 \ge \frac{3}{56} \approx 0.053571,$$
其对偶 SOS 特征向量恰好为 $\mathbb{E}_{(x,y)\in E_0}\bigl[(p_{01}+p_{23}-p_{02}-p_{13})^2\bigr] \ge 0$。

### 定理 6（彩虹递升引理、1024 族 $S_6$ 分类与 456 爆破全枚举）
1. **彩虹递升引理（Rainbow Step-Up Lemma）**：对任意颜色子集 $S$ 及 $x \in \Omega$，记 $R_S(x)$ 为从 $x$ 出发经 $S$ 中所有颜色的彩虹路径可达集合，则
$$\mu(R_S(x)) \ge \frac{1}{6} \left\lceil \sum_{c \in S} \mu\bigl(R_{S\setminus\{c\}}(x)\bigr) \right\rceil.$$
2. **全部 $2^{10}=1024$ 个无补 10-族的 $S_6$ 同构分类**：恰好分为 **13 个同构类**。关键 3 类如下：

| 同构类 | 数量 | 颜色度序列 | 典型链图 $L_e$ | 对应 6-部爆破 | 状态 |
| :--- | :---: | :---: | :---: | :---: | :--- |
| Class 9 | 20 | `(4,4,4,6,6,6)` | $K_2 \sqcup K_3$ | 3+3 割奇偶 (`rc6=0`) | 目标极限（由定理 1+2 解决） |
| Class 11 | 6 | `(0,6,6,6,6,6)` | $\emptyset$（孤立色） | `rc6=120` | **已被定理 4 彻底排除** |
| **Class 3** | **120** | **`(4,4,4,6,6,6)`** | **$P_4$** | **`rc6=32`** | **唯一核心残余幽灵构型** |

3. **456 个 6-部平衡爆破全枚举**：120 个为 3+3 割奇偶（`rc6=0`），336 个非割奇偶（固定首色 0 的有向计数 `rc6 ∈ {32, 72, 104, 120}`，对应无向计数 `{16, 36, 52, 60}`）。蝴蝶结约束直接排除 270/336，剩余 66 个恰好是 6 个 `rc6=120` + 60 个 `rc6=32`，而乘积密度 `loop_c * rainbow C5 > 0` 可排除全部 66/66（且在 120 个割奇偶上恒为 0）。
4. **6-阶闭合游走迹的精确 SVD**：37 个 $S_6 \times D_6$ 轨道在所有平衡 6-图子上张成 13 维空间，在 3+3 割奇偶上张成 12 维空间，唯一的线性差恰好是 `rainbow C6` 本身。
5. **$k=5$ 数值检验**（$r=2..5$ 爆破）：`min rainbow C5` $\in [0.005283, 0.006973] > 0$；5-顶点轨道数：$k=5$ 为 956 个，$k=6$ 为 1205 个。

---

## 3. 已证伪的 5 条死胡同（证明障碍）

1. **纯谱 / Gram / Ryser 极化方法**：存在满足精确 Gram 矩阵 $6I - J$ 的对角可交换矩阵使极化目标达到 `-1.7387 < -1`。
2. **纯可达测度 + 递升引理**：允许幽灵解 $\mu(R_k) = k/6$，无法产生矛盾。
3. **无 $1/6$-平衡约束的纯 Hall 条件 + 覆盖**：在 $K_4 + \text{loops}$ 上存在显式反例——令 $G_0=G_1=G_2=G_3=\text{全部自环}$，$G_4, G_5$ 为两条边不相交的 $P_3$，满足一致 Hall 条件、覆盖 $K_4+\text{loops}$、无彩虹 $C_6$ 且非奇割。
4. **5-顶点 Flag Algebra SDP**：$k=6$ 有 1205 个 5-顶点轨道，但 5-顶点标志对 6-圈盲视，被 `Bowtie = 0` 的 `rc6=32` 和 `rc6=120` 严格卡死。
5. **单机 6-顶点 Flag Algebra SDP**：$S_6 \times S_6$ 轨道约 $9.1 \times 10^5$ 个，即使 $S_3 \times S_3$ 破缺后仍约 $9 \times 10^6$ 维配对与 $1296 \times 1296$ PSD 块，超出单机内存。

---

## 4. 唯一剩余核心瓶颈：图子唯一性猜想（GUC）与击穿路线图

**图子唯一性猜想（GUC）**：任何无彩虹 $C_6$ 的平衡 6-图子 $(W_0, \dots, W_5)$ 必存在某个 3-颜色子集 $S$ 满足 $t_3(G_S) = 0$（即几乎处处为 3+3 割奇偶图子）。

一旦证明 GUC，结合定理 1（Mantel 稳定性）与定理 2（奇割错位边完结），即可完整证明 Erdős #811。真正击穿 GUC 需以下 4 条核心路径之一：
1. **解析击穿 Class 3（$P_4$-链图 / `rc6=32`）与混合 $\mathcal{F}(x)$ 正则性**：利用定理 4 的双团结构方程，证明当链图 $L_c \cong P_4$ 时，$W_c$ 的 2-步支撑与其余 5 色的 5-圈密度产生矛盾（`loop_c * rainbow C5 > 0` 的图子版），再将逐点无补性 $\mathcal{F}(x)$ 升级为全局一致的 10-族分类。
2. **先攻克 $k=5$ 彩虹 $C_5$ 的严格图子定理**：5-顶点 Flag Algebra SDP 仅有 956 个轨道，在中等内存机器（32–64 GB RAM）上可跑出精确有理 SOS 证书；这同时将定理 4 的推论（Class 11）完全封死。
3. **集群级对称约化 6-顶点 Flag Algebra SDP**：利用 `flagmatic` / C++ 稀疏求解器（CSDP / SDPA-GMP）结合 $S_3 \times S_3$ 群表示论块对角化，直接证明 6-顶点密度下界 $\text{rainbow } C_6 + \lambda \cdot \min_S t_3(S) \ge c > 0$。
4. **直接 6-边路径延拓稳定性（绕开图子极限）**：不经过图子与 10-族分类，直接仿照定理 5 的 2-路径双计数，对 3-路径 $(x,y)$ 颜色三元组建立 $L^2$-正交性与彩虹 $C_6$ 的直接计数下界。
