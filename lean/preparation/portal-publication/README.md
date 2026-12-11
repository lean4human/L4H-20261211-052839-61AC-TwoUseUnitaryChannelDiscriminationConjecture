# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bavaresco, Murao and Quintino’s conjecture on two-use unitary channel discrimination

## Original statement

    For every positive dimension $d$, every positive finite number $N$ of candidate unitary channels on $\mathbb C^d$, and every prior probability distribution $(p_i)_{i=1}^N$, an unknown label $i$ is drawn from the prior and the same channel is used in both slots. Write $C_i$ for its unnormalized Choi matrix. The success probability of a tester $T=(T_i)_{i=1}^N$ is
    
    $$
    P(T)=\sum_{i=1}^N p_i\,\operatorname{Tr}\bigl[T_i(C_i\otimes C_i)\bigr].
    $$
    
    The authors conjecture that the maximum of $P(T)$ over general two-slot testers equals the maximum over sequential two-slot testers for every such ensemble. Equivalently, for each general tester there exists a sequential tester whose success probability on the same ensemble is at least as large.

## Source or original work

    Bavaresco, Murao and Quintino, Unitary channel discrimination beyond group structures, Section Seven, Conclusion, page nine, right column, in version three of the arXiv preprint.

## Definitions and assumptions

    The two slots have input systems $I_1,I_2$ and output systems $O_1,O_2$, each of dimension $d$. The candidate channels are $X\mapsto U_i X U_i^\dagger$, with $U_i U_i^\dagger=\mathbf 1$. Thus $C_i=|U_i\rangle\langle U_i|$, where
    
    $$
    |U_i\rangle=\sum_{a=1}^d |a\rangle\otimes U_i|a\rangle.
    $$
    
    The prior satisfies $p_i\ge 0$ and $\sum_{i=1}^N p_i=1$. Each tester outcome $T_i$ is a positive semidefinite operator on the ordered systems $I_1,O_1,I_2,O_2$. Write $W=\sum_{i=1}^N T_i$.
    
    A general tester satisfies
    
    $$
    \operatorname{Tr}\bigl[W(D_1\otimes D_2)\bigr]=1
    $$
    
    for every independently chosen pair of Choi matrices $D_j$ of completely positive trace-preserving maps from $I_j$ to $O_j$. These matrices are specified by $D_j\succeq 0$ and $\operatorname{Tr}_{O_j}D_j=\mathbf 1_{I_j}$.
    
    A sequential tester has operators $A$ on $I_1,O_1,I_2$ and $B$ on $I_1$ with
    
    $$
    W=A\otimes\mathbf 1_{O_2},\qquad
    \operatorname{Tr}_{I_2}A=B\otimes\mathbf 1_{O_1},\qquad
    \operatorname{Tr}B=1.
    $$
