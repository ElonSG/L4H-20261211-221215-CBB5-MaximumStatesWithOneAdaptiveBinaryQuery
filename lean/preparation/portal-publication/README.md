# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum number of quantum states distinguishable with one adaptive binary query

## Original statement

    For each positive integer $d$, determine the largest $n$ for which there exist $n$ pairwise distinct density operators on $\mathbb{C}^d$ that can be perfectly distinguished using a single adaptive binary query after measurement. First the receiver performs a finite positive operator-valued measurement. For each measurement outcome $z$, the receiver chooses a function $b_z$ from the state labels to $\{0,1\}$. The function may be constant. The sender truthfully returns the value of $b_z$ on the true label, and the receiver uses that bit and the outcome to guess the label.
    
    The exact-value target is $\left\lfloor 3d/2\right\rfloor$. Establish attainability and prove that every ensemble admitting such a strategy has at most this many states.

## Source or original work

    Hanwool Lee and Teiko Heinosaari, Perfect Discrimination of Non-Orthogonal Quantum States via Adaptive Post-Measurement Queries, arXiv:2608.01167v1, 2 August 2026. See page 5, right column, “Maximal Number of Perfectly Distinguishable States,” equation (26) and the two questions in the final paragraph before “Discussion.”

## Definitions and assumptions

    The state operators satisfy $\rho_i\succeq 0$ and $\operatorname{tr}(\rho_i)=1$, with $\rho_i\ne\rho_j$ for distinct labels $i$ and $j$. Perfect discrimination requires correct identification with probability one conditional on every label. Equivalently, the average success probability is one for a prior assigning strictly positive probability to every label.
    
    In the formal target a finite measurement has effects $M_z\succeq 0$ with $\sum_z M_z=I_d$. At every outcome $z$, there is a candidate set $S_z$ of at most two labels such that $\operatorname{tr}(\rho_i M_z)=0$ for every $i\notin S_z$. If two labels can give the same outcome with positive probability, the query assigns them different bits. If at most one label can give that outcome, a constant bit function suffices.
    
    In dimension $d=1$, trace one forces the unique density operator to be $[1]$. The single measurement effect $[1]$ and a constant query identify its label with certainty, so the maximum in dimension one is $1$.

## Source attribution

Authors: Hanwool Lee, Teiko Heinosaari

Location: Page 5, right column, “Maximal Number of Perfectly Distinguishable States,” equation (26) and the two questions in the final paragraph before “Discussion.”

Lee and Heinosaari posed the exact maximum question and gave a construction attaining the count in equation (26) in every dimension at least two. Proposition 3 gives the upper bound of the dimension plus one in dimensions at most three. It matches the target count in dimensions two and three.

Previous manuscript commit: `e5240db0736a3e77069700a56f7c6fd85a2df910`

## 中文题名

一次自适应二元查询可完美判别的最大量子态数

## 中文题面

对每个正整数 $d$，确定最大的 $n$，使得 $\mathbb{C}^d$ 上存在 $n$ 个两两不同的密度算子，可通过测量后的一次自适应二元查询实现完美判别。接收方先实施有限结果的正算子值测量。对于每个测量结果 $z$，接收方选定一个从态标签映射到 $\{0,1\}$ 的函数 $b_z$，允许该函数为常量。发送方如实返回 $b_z$ 在真实标签上的值，接收方用这一比特和测量结果猜测标签。

精确值目标为 $\left\lfloor 3d/2\right\rfloor$。既要构造达到该值的系综，也要证明任何能以此方式完美判别的系综至多含这么多个态。

## 中文假设

各态满足 $\rho_i\succeq 0$ 和 $\operatorname{tr}(\rho_i)=1$，且不同标签 $i$ 与 $j$ 对应的态满足 $\rho_i\ne\rho_j$。完美判别要求在给定任一标签时，正确识别的概率均为一。等价地，对每个标签均赋予严格正概率的先验分布，平均成功率为一。

形式化目标中的有限测量由满足 $M_z\succeq 0$ 和 $\sum_z M_z=I_d$ 的效应组成。每个结果 $z$ 都有一个至多包含两个标签的候选集 $S_z$，且对所有 $i\notin S_z$ 都有 $\operatorname{tr}(\rho_i M_z)=0$。若有两个标签都以正概率产生同一个结果，查询为它们分配不同的比特。若至多一个标签能产生该结果，常量比特函数即可。

当 $d=1$ 时，迹为一的条件确定唯一的密度算子 $[1]$。取单个测量效应 $[1]$ 和常量查询即可无误地识别该标签，因此一维的最大态数为 $1$。

## 中文来源说明

Hanwool Lee 和 Teiko Heinosaari，《通过自适应测量后查询完美判别非正交量子态》，arXiv:2608.01167v1，2026 年 8 月 2 日。见第 5 页右栏“可完美判别的最大态数”一节的式（26），以及紧接其后、“讨论”之前最后一段中的两个问题。两位作者提出了精确最大值问题，并给出在每个至少为二的维数达到式（26）所给态数的构造。命题 3 给出维数至多为三时的上界，即维数加一。该上界在二维和三维与目标态数相等。
