# 2026-12-25 Bipartite two-step supports in the size-six branch

Start with SIXLINK.md and 3048541. If almost every endpoint in an
external row has at most six active triples, an odd cycle in the
two-step support on positive measure forces a parity cut. Otherwise
sample only 76 involutions, with 3 to 7 perfect matchings present.
Replayed 4852 integer certificates. The seven-matching search leaves
540 labelled sets. Lake build passed 100 jobs, with five arithmetic
and structural lemmas in SixLink811. The enumeration is external.

Next use the masks with fixed points in the same symmetric tag test.
For each proposed assignment of families to perfect matchings, retain
a partial involution q only if some family on q has reciprocal tags
with every assigned matching. Check the remaining masks can realize
each pair mean and one expected fixed point as in ROWSIX.md. For
exactly three perfect matchings they must be disjoint and all other
masks must have exactly two fixed points. Do not assume seven active
triples yet. OneThreshold remains open. Local commits only. Preserve
untracked cayley.py.

# 2026-12-24 Six active triples per endpoint on a positive fraction

Read ROWSIX.md and df529f2. The all-five exception from FIVEPAIR.md
is closed. For every external root a positive fraction of endpoints
have at least six active triples, uniformly with a positive threshold
by compactness. This applies to every vertex of large finite balanced
counterexamples. No numerical threshold. OneThreshold remains open.

Full replay from original certificates gave 1761 anchored maximal
covers, 247 starting pools, 108241 branch visits, 13140 exact pools
and 8283 terminal mask branches. These are search diagnostics. Lake
build passed 98 jobs. Independent logic review and Lean checks cover
parts of the argument only. The original standalone script had an
initialization error fixed before full replay.

Next classify the 2070 size-six supports by permutation and test their
partners among sizes four through six. Start with one anchor orbit
and use the two-direction mass inclusions before expensive branching.
A size-six support need not be minimal. Local commits only. Leave
cayley.py alone.

# 2026-12-24 Size-five alternative

Start at FIVEPAIR.md. Positive size-four mass forces at least 1/6
mass on size six or larger. If almost all endpoints have size five
there must be at least seven labelled types. The last six-type leaf
uses binary two-step matrices and 480 tables. Discard the preliminary
saturation budget idea in f8346f8: the three neighbourhoods need not
cover. The replacement uses only individual pair integrals. Python
replay and lake build (96 jobs) passed. Next test seven or more types
with a shared permutation law, enforcing the three-step means across
endpoint classes. Search leaves are subcovers, not necessarily the
entire row. OneThreshold open. Local commits only, preserve cayley.py.

# 2026-12-23 Common-root transport at arbitrary energy

Read COUPLED.md and code commit 4dfe81a. Minimal families alone cannot
fill a row. For a typical root a positive fraction of endpoints must
have a strict extension of a TENSOR.md configuration. The external-root
proof yields a uniform qualitative threshold and applies at each vertex
of large finite counterexamples. The 607 exact certificates concern
only pairs of exact minimal supports. Lean checks the final table
obstruction and a zero-score lemma. Lake build passed 94 jobs.
The graphon argument and enumeration remain external.

Next include the size-five extensions of A. Try proving a row needs
some support of size at least six, by the same union of compatible
partners. Use only families allowed by TENSOR.md. For a stronger
test demand a single common distribution of permutation masks across
all partners at the root. Pairwise witnesses need not glue. No
OneThreshold proof yet. Local commits only. Preserve cayley.py.

# 2026-12-23 Arbitrary energy, exact single-pair support test

Read TENSOR.md and code commit 236b21e. Balance and zero rainbow
density suffice. At almost every pair and separately at typical roots
the active family contains one of four minimal configurations. A
missed-pair graph is a matching or a star. Both complementary triples
may vanish. Of 59049 supports, 20858 satisfy the stated array constraints.
Each survivor admits a strict array witness, so further single-pair
elimination requires additional information. Two enumeration passes
agree. Lake build passed 92 jobs. Seven scaled exclusions use propext
and Quot.sound. The graphon and enumeration steps are external.

Next couple endpoints at a common root. Record the 15 two-step
reachability bits at z. On a simultaneous missing matching at y,
no two corresponding bits can occur together at z. For a missing star,
two such bits force a unique yz colour. Combine this with the exact
1/6 row masses and the two-level D_st identity in WEIGHTED.md.
Keep a common diagonal array rather than choosing separate weights
for each neighbour. OneThreshold remains open. Local commits only.
Preserve untracked cayley.py.

# 2026-12-23 Minimum-energy rigidity

Start with WEIGHTED.md and code commit c558f0b. At zero rainbow density,
E=1 forces a parity cut, including arbitrary mixtures of diagonal labels.
All regular orbits died (2164 -> 125 -> 8 -> 0). Replayed weighted.txt
without the weight search, compared rooted.txt unchanged, checked the
final masks and built 90 Lake jobs. Weighted811.separate has no axioms,
emptyRow uses propext. The computation and analysis are external to Lean.
Compactness plus NEAR.md gives a nonexplicit positive energy gap for
large finite counterexamples. OneThreshold is still open.

Next target arbitrary energy. The D_st identities and two-level convex
hull work without the energy equality. In each group of 20 coordinates
the target becomes the actual H values. Complementary entries cannot
both be positive, but both may vanish. The codegree cap, mandatory
coverage of ten triples, and fixed target 2 on selected triples all
need fresh justification or replacement. Start by using sum_k H_ijk=6
and a common diagonal vector across all states at x. Test dual bounds
on a whole feasible set of targets before deleting states. Never feed
arbitrary-energy families directly to the equality-only enumerator.
Local commits only per user. Preserve untracked cayley.py.

# 2026-12-22 Rooted dichotomy at E=1

Start with ROOTED.md and commit 3c62696. This supersedes the common
labelling requirement of CLASS3.md. Zero rainbow density and E=1
force either a global parity cut or regular diagonal families almost
everywhere. The latter case may still mix all twelve labellings.
The full six-orbit replay passed, as did lake build (88 jobs).
Rooted811 sweep_sound and anchored_sound are axiom free, cut uses
Classical.choice only. The executable and graphon proof remain external.
The older redundant uncompressed trial was stopped after replay.

Next focus on root 0 in rooted.py, 125178 states in 2164 orbits.
Avoid the dense square matrix here. Try a weighted necessary test
at fixed xy, with R_st = 6 integral W_s(x,z) W_t(y,z) dz and
D_st = 6 integral W_s(x,z) W_t(y,z) M_xz dz. R is doubly stochastic,
D_st has every row sum R_st and support inside poss(a,j,s,t).
The D_st sum to the all-ones matrix. For each distinct triple in F
sum D_st(i,j) over its three choices of singled-out s and all t,
where i,j are the two remaining letters. The result is one, by
splitting H=2 at its last edge. Likewise for B with t singled out.
Search for separating integer scores using permutations at both
levels and verify exactly. These tests are proposed, not run.
Do not infer regularity off the diagonal. OneThreshold stays open.
Leave pre-existing untracked cayley.py alone.

# 2026-12-22 全局 Class 3 在 E=1 下排除

接续 CLASS3.md 与 313f07c。假定平衡、零彩虹六环密度、对称化能量 E=1、所有正彩虹三角形共用一套 P5 家族 F，则矛盾。用连续行剖面单独延拓到对角，得到 B(x,x)=F。对称两步矩阵支撑、三角形和第四点筛选留下 696 种边状态。345 三角形要求颜色 3 的边能经 45 到达，该边仅剩 50、85、115 三类，45 维零均值列的整数分离下界为 4、2、1。另有紧性推论 |E-1|+rho+B_F 有正下界，未给出数值。

按 CLASS3.md 重放 emit_class3.py --check 已通过，完整 lake build 86 jobs。ClassThree811 的 3 条终局正性定理仅用 propext。独立源码审查通过。C/Python 搜索、与图核对应及紧性论证仍为计算与纸面证明。没有声称排除混合根或所有能量的 Class 3，OneThreshold 仍开。

下一步尝试去掉全局标号条件。先将 B(x,x) 作为顶点类型，两个端点的 good 约束分别施加，并保留对角三角形计数。原 345 证书依赖统一标号，不可直接套用。也可检查其余固定对角族，优先对称度数 (5,5,5,5,5,5)。勿动原有未跟踪 cayley.py。

# 2026-12-22 单对谱条件、显式七块间隙与有限三角形接口

接续 EXPLICIT_SEVEN.md，配合 LOCAL_SEVEN.md 和 TWO_TABLES.md。c01e2b6 重放 six.py 并核实终局六组均只有两个目标（2、4），单对已矛盾。413c490 对任一互补对证明 tau=1-||K_S||op+||H_S+H_R-2J||HS ≤ 10^-10 则 D≤93 tau。4a484e3 将七块间隙显式化。L0=10，L(j+1)=(10^9 L(j))^600，xi=1/L7。无割零彩虹且 E≤1+xi^4/20 时，至多七块平均后的十对互补核各自重叠至少 xi^12。分离一对后按一步邻域细分，任意七块外质量至少 xi^12/(12·6^6)。七块平均还保持零密度则 E>1+xi^4/2。常数极小，未证明有七块逼近。

b9cf45e 的 CutTriangle811.lean 把任意三色并图有向内部边界接到 OneThreshold 的三角形数值结论，tau≤10^-36 足够，谱前提仍开。Lean 4.36 构建 84 jobs，三个新模块共 15 条定理仅标准公理或无公理。谱分析、两表迁移、行列式修正和枚举非全链 Lean。独立复核过三个主引理，七块外质量与三角形接口为后续补充。原有未跟踪 cayley.py 未动。

下轮优先研究单对条件失效时的替代路线。低 E 时十对均有谱隙和显式重叠下界，可尝试用不同对共享同一组 T_i 及每点六色和为一的约束限制谱隙同时出现。注意有序能量 R 与 E 不同，不能直接套用 STABILITY。一般 OneThreshold 仍开。

# 2026-12-22 七块排除及近等号统一间隙

优先读 SEVEN.md 和 GAPSEVEN.md。b330f63 的七块搜索含 10 类复制一行、11 类七行互异，15434 组覆盖中 18 组留下，逐色上界均可合并回六块并排除。无割、零密度、E=1 下保持零密度的有限矩形平均至少八块。六块分离双严格一对时，按邻域指标细分至少八块，一次二分不够。单纯分离一对的下界仍是六。

176b1dc 进一步给出紧性间隙。对远离整块奇偶割的平衡图核及任意至多七块平均 Q，rho(Q)+20(E(W)-1+6^6 rho(Q)^(1/6)) 有统一正下界。由 NEAR 可用于无割零密度情形。无数值常数，不控制任意精细的模型。检查条件密度幂不等式、极限零质量块处理及只需支持行半质量的有限引理。下一步优先寻找从小能量到可用至多七块近似的桥梁，或用有限多项式约束给出可核验的间隙下界，避免直接扩大枚举规模。

Windows 已重新编译 seven.c，Python 3.14 整数重放与 seven.txt 完全一致。最初未去重的锥切割试算因内存增长已停止，最终采用整数单纯形表，另以精简射线法交叉核对。Lean 4.36 lake build 78 jobs，八个新辅助定理仅标准公理或无公理，未形式化整个枚举及分析论证。OneThreshold 仍开。勿动原有 cayley.py。

# 2026-12-22 六块平均必产生新路径

接续 SIX.md。61aaf90 枚举六块半质量行与三色支持，de62f27 加入等大情形的定量校验及证明。在 E=1、零彩虹密度、无奇偶割时，任何保持零密度的有限矩形平均至少需要七个正块。更具体地，分离一对双严格三步核的六块分区，平均后必为这对创造原来禁止的三步路径。不能据此把单对分离本身的下界改写为七。

四类矩阵，2848 组覆盖候选，2209+621 被单条或两条容量不等式排除。18 组强迫等大，12 组空行，6 组强迫彩虹闭游走。终局置换匹配复核一致。六块等大时新路径三条边平均值均至少 1/120，某中间块至少 1/240 的点对相应外侧目标的该色行质量为零。中间边损失须计六个源块。python -B six.py 已与 six.txt 比对，额外检查定量断言。Lean 4.36 lake build 74 jobs 成功，Six811 七条辅助定理仅标准公理或无公理，枚举和测度推导见正文。

下一步追踪上述零行集合在其余互补对中的传播，特别检验七块平均中仅拆一个块能否维持零密度。一般能量、OneThreshold 均开。既有 cayley.py 未动。

# 2026-12-22 互补路径四块排除及能量等号下的六块下界

从 PROFILES.md 接续。6225f48 的 profiles.py 在总质量 6 下覆盖任意正四块，要求互补路径只允许端点自环，每组三步核至少有一处正块内返回。若四块大小都在 (1,2) 内可免返回条件。已修正大块重复分裂，中心大小达到 2 时允许重复。187 类仅第 42 类留下八个轨道，代表等大，实际覆盖 (x,3-x,3-x,x)，由伴随纯色饱和及路径自同构排除。此前等大端点情形的缺口已关闭。

在对称化能量 E=1 时，双严格互补对的每个分离分区至少六块。四块必为上述端点情形，五块由 12fa48c 的 Five811.noFive 排除。无切割时至少两对双严格。Lean 4.36 的 lake build 72 jobs 成功，Profile811 与 Five811 仅用标准公理或无公理。四块枚举用 Python 整数，测度和程序对应论证见正文，尚非全链 Lean 证明。

下一步优先分析 E=1 六个互异半质量行，按对称矩阵和正权重分类，注意分离仅针对一对时不能直接平均全部颜色。一般能量另查缺端点环且互补内部有环的路径，此时邻域可能有三元组，不能沿用唯一中心规则。OneThreshold 仍开。勿改既有未跟踪 cayley.py。

# 2026-12-22 三块与四块亏损的分配限制

承接 REVERSE 的至少三个亏损目标，仍限等大四块、互补路径及端点自环。以总质量 6 计，亏损指某色到该目标的纯色区小于 1。G、H 表示仅相应组三色有缺口，星号表示两组都有。按 G 路径 a,b,d,e 标号，三块情形选唯一无缺口目标为 a，并选在那里带环的组三色为 G。

* 恰有三块亏损，按 b,d,e 顺序，27 种标记仅余 GGH、GHG、HHG、`*GH`、`*HG`。
* 四块亏损，按 a,b,d,e 顺序，81 种标记仅余 GHHG、HGGH。每组独占一对相反目标。

这是必要条件，标记既不保证存在，也不确定内部颜色与流量。证明顺序为 [INCIDENCE.md](INCIDENCE.md) 的分流事件总质量下界，再看 [ONECLEAN.md](ONECLEAN.md) 或 [FOURDEF.md](FOURDEF.md) 与 [EXCLUSIVE.md](EXCLUSIVE.md)。新增主要纸面论证经独立复核，ONECLEAN 末段传播分类在复核后补写。Incidence811.lean 和 Assignment811.lean 核验部分算术与分类（12 项），不含连续图极限证明。Lean 4.36 构建 68 项通过。

下一步可先研究 GHHG。G 的 U,V 以及 H 的 X,Y 各至多一色能分流；对每个目标，独占组的分流事件质量和至少 3，若该目标有正测度的点无纯色到达则严格大于 3。HGGH 则是 G 限制 X,Y 且 H 限制 U,V，须按表分别核对。一般四块和 OneThreshold 尚未解决。

# 2026-12-22 至少三个不同目标块有缺口

四个等大分块、互补路径且自环在各自端点的条件下，至少三个目标块各有一种颜色的纯色区域小于 1/6。颜色可重复。第三处只有严格存在性。此结论不需要 SPREAD 或 TARGET 的定量舍入，不能直接推广到不等块。

1. [PAIR.md](PAIR.md) 用 SPLIT 的强制行和 EMPTY 的缺口存在结论，证明每对相反块均有缺口。若仅有两个亏损目标，只可能相邻。
2. [ADJACENT.md](ADJACENT.md) 对相邻情形固定重标号和 U,V,X,Y，把同一组三色在两个目标都有缺口的情况排除。
3. [ORIENT.md](ORIENT.md) 排除 G 在 d、H 在 e 的方向。
4. [REVERSE.md](REVERSE.md) 以互相约束的两条流量上界排除反方向，完成三目标推论。

四段新增纸面论证均经另一代理独立复核，未重审上游全部依赖。Pair811.lean 和 Adjacent811.lean 核验 18 个局部算术、分类和收尾步骤，Lean 4.36 的 lake build 共 64 项通过。尚未将图极限主链整体形式化。

下一步优先研究只剩一个无缺口目标 z 时的两种分流支持。对每个颜色，含 z 的两个支持向 z 合计提供 1/2 单位（总质量 6），若一个支持被禁，另一个至少占一个单位。需注意只有该支持的中心本身也是无缺口目标，或能另证某个同组伴随纯集质量至多一，才可直接推等号。四个目标都有缺口、一般不等块以及 OneThreshold 均未解决。

# 2026-12-22 至少两个不同目标块亏损

[TARGET.md](TARGET.md) 在等大四块和互补路径带端点自环条件下，去掉任意目标块的全部六项，其余 18 项正缺口之和仍大于 1/7200000。结合 GAP，最大缺口大于 1/24000，另一目标块至少一项大于 1/129600000。关键是单孔平行分流中带搭档的那一色，其超半流量受对侧质量约束。共同搭档不假定唯一，使用相邻事件互斥后求和。Target811.lean 核验局部质量与汇总不等式，lake build 60 项通过。图极限论证依赖 SPREAD 的误差传递，尚未独立复审。

下一步研究两处亏损若同属一对相反目标，双孔点上四种分流的配对能否迫使另一对也亏损。等大四块尚未排除，OneThreshold 仍开放。

# 2026-12-22 容量缺口至少分布在两个组合

[SPREAD.md](SPREAD.md) 在等大四块、互补路径及端点自环条件下，对任意一组三色 G 和目标块 c，删去该组三种颜色指向 c 的三项后，其余 21 项的正缺口之和仍大于 1/2400000。结合 GAP，最大缺口大于 1/24000，另一组合中至少一项大于 1/50400000。未要求两处同时改变三色组和目标。证明利用单个目标没有纯色到达时的平行分流、两对相反块间的有符号流量以及只改变分类的误差控制。Spread811.lean 核验局部和汇总算术，lake build 58 项通过。分析部分是待独立复核的纸面推导，暂未推广到不等块。

下一步区分第二处缺口是否与第一处指向同一块。优先检查缺口集中于同一目标的两组三色时，两条平行分流可否同时保持近半分配。一般四块路径与 OneThreshold 仍开放。

# 2026-12-22 四块路径的显式缺口及不等块推广

[GAP.md](GAP.md) 在互补路径且端点有自环的分支，将纯色区域的严格上界从 1/6 改为 3999/24000，允许每块与 1/4 的差至多 1/4800。四等分时相应目标收到的分流大于 2001/24000，轻微不等时大于 1996/24000。以 24000 为总质量，先控制异常点，再选共同间隔，按分流质量分类，保留反向流量误差。Gap811.lean 核验选阈值所用抽屉原理及缩放整数算术，lake build 56 项通过。完整图极限推导为纸面证明，尚未独立复核。

下一步优先研究真正亏损的 P(i,c) 怎样限制另外两色。新界仅排除了接近饱和的结构，不排除大缺口，亦未解决一般四块路径或 OneThreshold。

# 2026-12-22 空中心情形下仍有严格缺口

[EMPTY.md](EMPTY.md) 与 SPARSE 合并，四等分、互补路径及端点自环下，无论有无空中心，总有某个 P(i,c) 严格小于 1/6。该组三色在 c 至多只有 i 能分流。向 c 的 i 色分流总量超过 1/12，注意到达 c 与以 c 为中心是两个概念。Empty811.lean 检查四块容量、遗漏目标与质量关系，lake build 54 项通过。测度论推导尚未独立复审。

下一步只需在这一分支研究真实缺口，不能继续假设各区域等量。空中心本身未被排除。不等块与 OneThreshold 仍开放。

# 2026-12-21 单色分流必须出现的容量缺口

[SPARSE.md](SPARSE.md) 证明四等分、互补路径及端点自环下，若八个组与中心组合均有分流，则某个组合只有一种颜色 i 分流且其 P(i,c) 严格小于 1/6，即 i 的分流向 c 提供超过 1/12 的总流量。证明在反设下恢复饱和，再以单色中心的相对流量和反向边排除。Sparse811.lean 核验三个局部步骤，lake build 52 项通过。分析部分为纸面证明，未独立复核。

下一步处理真实容量缺口或完全没有分流的中心。不能由每点两种分流单独推出各纯色区等量。一般四块路径和 OneThreshold 均未解决。

# 2026-12-21 排除每个中心至少两色分流

[RETURN.md](RETURN.md) 证明四等分、互补路径及端点自环条件下，八个“组、中心”组合中至少一个至多有一种颜色分流。仅用 SPLIT 的前两节，利用相对中心分流等量、两组在两对块上的恒等与交换、反向流量矛盾。无需 24 种类型全部出现。Return811.lean 核验部分离散推理和算术，lake build 50 项通过。测度论部分尚未独立复审。

下一步处理某中心只有一种分流的情形。此时纯色区域未必都达到 1/6，不能直接套用饱和结论。四块一般情形及 OneThreshold 仍开放。

# 2026-12-21 四等分路径的分流限制

见 [SPLIT.md](SPLIT.md)。四等分、互补路径且自环在各自端点时，一色通向两块就强迫同组另两色按任一顺序走两步都到唯一的块。若每组每个中心至少两种分流类型有正测度，则每点恰有四个单块颜色和两个等分颜色。若 24 种类型全部出现，两组的单分流区域同步且落在对侧块。纸面推导待独立复核，Split811.lean 仅核验容量算术，lake build 48 项通过。

下一步检查同步区域上第三种颜色的反向流，另需处理缺失分流类型及不等块。尚未排除四块路径，OneThreshold 仍开放。

# 2026-12-21 互补三步核与有限压缩

[QUOTIENT.md](QUOTIENT.md) 给出保零有限平均的充要条件。若每对互补三色组的两个非中心化三步平均核之和都有正的本质下界，则可精确保零压缩到有限带权模型。对称平均能量等于 1 是特例。压缩只保粗分块路径的正性，不能假定保能量或等权。另据上一轮结果，非奇偶二分模型至少有两对无法用三块分开，若用四块则跨块图为互补的两条四点路径。Quotient811.lean 核验离散提升和边计数，lake build 46 项通过。分析部分为纸面证明，未独立复审。

下轮优先检查四块路径能否同时由原六种颜色实现，尤其利用不同顺序共有的中间边。仍缺一般核下界和有限带权刚性，OneThreshold 未解决。

# 2026-12-21 三色平均的计数判据

见 [TRIPLES.md](TRIPLES.md)。在平衡、零彩虹六圈密度的图极限中，20 个三色组各自取六种顺序乘积的平均，在均值零空间上范数等于 1 的组数只能至多 8 或恰好 20。达到 9 组即由上一阶段四色定理和本轮计数推出奇偶二分。关键为同一颜色对按固定顺序翻转、保持时至多出现两次，否则六等分结构中存在可闭合的四色路径。纸面证明已自查，尚未独立复审。Triple811.lean 核验计数、缩放整数等式和布尔分支，lake build 44 项通过，公理仅为 Lean 标准项。

仍缺从零密度强迫足够多等号的下界，OneThreshold 未证。下轮优先研究所有三步平均都严格收缩时，互补三步核正交与行容量能否共存。不要把严格收缩当成统一间隙。旧记录如下。

# 当前结论：四色固定子问题的纸面证明

以本节为准，以下历史交接按各阶段保留。[COEXIST.md](COEXIST.md) 消除同一侧纯行和混合行并存，主推导经独立纸面复核。关键是混合根沿剩余两色的两步路径保持两色行质量差的绝对值。由此先排除纯、混合两类一步交换，再用容量及互补三步核排除最后三等分。

**条件结论**：在平衡、零彩虹六圈密度的图子中，只要已有两种颜色全在侧内、两种颜色全跨侧，就存在精确 3+3 奇偶割，最终划分可以改变。依赖顺序为 FOUR → MIXED → ANCHOR 的首个比较引理 → COEXIST；全混合调用 CONNECTED、BLOCKS 及 LIFT 的跨侧提升。无需 ANCHOR 的 2/3 变体。

新推论：对每个四色集合平均其 24 个有序四步乘积。在零密度假设下，十五个平均算子中至少一个在零均值空间上范数为 1，当且仅当是精确割。该推论由主笔推导。下一步应考察能否强制一个这样的范数等号，或直接推出 OneThreshold。一般问题仍未解决。

[Coexist811.lean](../Coexist811.lean) 仅证明整数缩放的局部恒等式、有限求和和两个容量分支。Lean 4.36 构建 42 项通过。不能把这些检查当作完整图子证明的形式化。

---

# Stage B · 2026-12-20 · 当前交接

一般问题尚未解决。此前的独立交接保留在 HANDOFF_20261220.md，其中环境与待验证信息已由本页更新。

已从 Windows 原仓库 850bbdc 核对历史、阶段 B 记录、REVISED、CERTIFICATES 和 Threshold。未跟踪的 cayley.py 保持原样。本目录各文件与上级同名文件独立。

## 已核验的边界

- [Sign811.lean](../Sign811.lean) 在 Lean 4.36 内核中验证五点图的 1024 个符号输入。allMasks 不依赖公理，signBound 仅依赖 propext 和 Quot.sound。lake build 32 项通过。核验的是以边掩码表示的整数不等式，反演公式到核谱的桥接仍属纸面证明。
- Python 3.14.5 重放 check、signs、latin、examples、hyperplanes，五份输出均逐项匹配。Class 3 的 60 个模型为 P5，固定首色 32 条有向闭游走，距最近割族两次互补交换。
- [三步核](THREE.md) → [符号反演](RIGIDITY.md) → [几何平均推广](GEOMETRIC.md) 给出零彩虹图子达到互补柯西等号时的割刚性。[稳定性](STABILITY.md) 处理有序算术平均 R ≤ 1 + 10^(-100000)。[能量区间](WINDOW.md) 解释为何不能直接假定 R ≤ 1。
- [阿贝尔差核](ABELIAN.md) 给出覆盖原 CAYLEY.md 中剩余 6 倍数阶商群的独立纸面证明，另有[紧群扩展](COMPACT.md)。[传递群](TRANSITIVE.md) 结合 [矩阵块界](ODD.md) 得到逐色保色群传递、顶点总数 N > 11664 的有限结论。
- 局部提升可查 [单根模板](ROOT.md)、[支撑饱和](SUPPORT.md)、[四个固定颜色](FOUR.md)。最后一篇给出纯行分支和混合行的必要约束，尚缺混合行消除。

## 下一步

上级 Threshold.lean 的 OneThreshold 要求在充分大的有限反例中找到三色并图，使有序三角形计数满足 10^30 t ≤ n^3，其中顶点总数为 6n+1。该命题仍缺证明。上述 R、G、Q 都不是这个阈值。优先检查中间能量的非割候选，或证明它们至少有一个三色并图的极限三角形密度严格小于 10^(-30)/216。另需继续把算子主链移入 Lean。不要把有限分类或子类结论写成一般解答。

## 追加进展：四色固定后的混合行

- [MIXED.md](MIXED.md) 证明在混合根处，两步像的共同遗漏集严格小于半侧归一化测度的 1/3，四种普通颜色均满足前缀分离。内部有符号核满足混合行上的 VP=PV。
- [LIFT.md](LIFT.md) 证明若仅一侧几乎处处的顶点对有正测度的共同混合邻居（按剩余两色的内部核），即可恢复一个全局奇偶割。它可以不同于初始划分。两个纸面推导经独立审阅。
- [Mixed811.lean](../Mixed811.lean) 只形式化给定符号见证时的同步、三种闭合配对、换侧符号三个离散步骤。Lean 4.36 的 lake build 34 项通过，三条公理检查均为空。未形式化测度推导。
- 重启时研究两侧均有正测度零混合共度对的分支。特别注意一侧完全没有混合点的情况；纯行定理目前要求两侧均纯。一般图子如何产生四个固定颜色以及 OneThreshold 均未解决。

## 追加进展：两步支撑不连通的分支

[BLOCKS.md](BLOCKS.md) 和 [Blocks811.lean](../Blocks811.lean) 对应本轮。假设已有两内两跨四个固定颜色，并且原划分某一侧几乎处处为混合根。在该侧以剩余两色的内部和核 U 作两步连接。如果 U² 的正支撑不连通，则全局存在精确奇偶割。这里不连通指存在正测度的两组，两步核在组间几乎处处为零。另一侧不需要预设混合条件。

纸面证明经独立审阅。三条有限符号引理不依赖公理，整数容量引理用 Lean 标准公理。lake build 36 项通过。算子、分块和测度论推导未形式化。

重启时区分三种情况：一侧全混合且两步核几乎处处正由 LIFT 处理；一侧全混合且两步支撑不连通由 BLOCKS 处理；两步支撑连通但含正测度零对，以及两侧都不能保证全混合的情况仍需处理。一般问题还缺四个固定颜色的来源或通向 OneThreshold 的其他桥接。

## 最新交接：全混合侧分支闭合

[CONNECTED.md](CONNECTED.md) 已补齐一侧全混合时 U² 连通但不处处正的情况。结合 BLOCKS 和 LIFT，只要已经有两内两跨四种固定颜色，且任意一侧几乎处处为混合根，即推出某个全局奇偶割。关键是最短负环上的公共邻居比较，沿路径同步符号，以及把普通颜色分成两个正则核后用支撑容量排除非平凡分裂。独立纸面审阅通过。

[Connected811.lean](../Connected811.lean) 检查任意长度的符号消去、给定端点比较时的环闭合及整数容量矛盾。前两条不依赖公理。lake build 38 项通过。该文件未形式化给出这些比较关系的图子推导。

下一轮只需在四色假设下考虑两侧都存在正测度纯行，且至少一侧也有正测度混合行的情况。若两侧均纯则由 FOUR 完成。应先检查纯行和混合行之间的传播，切勿把仅在混合行已知的 VP=PV 直接套到所有行。任意图子产生四个固定颜色的来源及 OneThreshold 仍缺证明。

## 最新交接：纯行和混合行共存时的单根判据

[ANCHOR.md](ANCHOR.md) 证明纯行也能作为有效中间点。在四色固定假设下，如果某一侧有正测度的混合根各自与同侧几乎每个点存在正测度的共同剩余色邻居，即推出全局割。主判据已独立纸面复核。文末另推导一个允许缺失连接的版本：根的 A+B 支撑满侧，且两步可达集测度严格超过 2/3 即可，依旧要求这类根形成正测度集。该变体为主笔纸面推导。

[Anchor811.lean](../Anchor811.lean) 只验证有限整数质量与符号步骤。lake build 40 项通过。下一步优先处理剩余色在若干边上占满全部权重的情形，以及混合根两步可达集不超过 2/3 的情形。两步缺失集有正测度不代表两步支撑不连通。一般四色来源和 OneThreshold 仍然待证。
