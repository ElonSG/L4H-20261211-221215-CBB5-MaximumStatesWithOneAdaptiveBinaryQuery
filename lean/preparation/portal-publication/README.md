# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum number of quantum states distinguishable with one adaptive binary query

## Original statement

    For each positive integer $d$, determine the largest $n$ for which there exist $n$ pairwise distinct density operators on $\mathbb{C}^d$ that can be perfectly distinguished using a single adaptive binary query after measurement. First the receiver performs a finite positive operator-valued measurement. The measurement outcome then determines a partition of the state labels into two cells. The sender truthfully reports which cell contains the true label, and the receiver uses that bit and the outcome to guess the label.
    
    The exact-value target is $\left\lfloor 3d/2\right\rfloor$. Establish attainability and prove that every ensemble admitting such a strategy has at most this many states.

## Source or original work

    Hanwool Lee and Teiko Heinosaari, Perfect Discrimination of Non-Orthogonal Quantum States via Adaptive Post-Measurement Queries, August 2026 preprint, version one. See page five, the final paragraph of Maximal Number of Perfectly Distinguishable States immediately before Discussion.

## Definitions and assumptions

    The state operators satisfy $\rho_i\succeq 0$ and $\operatorname{tr}(\rho_i)=1$, with $\rho_i\ne\rho_j$ for distinct labels $i$ and $j$. Perfect discrimination requires correct identification with probability one conditional on every label. Equivalently, the average success probability is one for a prior assigning strictly positive probability to every label.
    
    In the formal target a finite measurement has effects $M_z\succeq 0$ with $\sum_z M_z=I_d$. At every outcome $z$, there is a candidate set $S_z$ of at most two labels such that $\operatorname{tr}(\rho_i M_z)=0$ for every $i\notin S_z$. A binary answer can separate the two candidates whenever both are present.
