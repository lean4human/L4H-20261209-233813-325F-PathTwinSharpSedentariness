# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Monterde’s conjecture on sharp sedentariness of a path with a twin end vertex

## Original statement

    For each odd integer $n\ge 5$, let $P_n$ be the simple unweighted path on vertices $1,2,\ldots,n$. Form $P'_n$ by adjoining vertex $n+1$ and the edge $\{2,n+1\}$. Put $u=1$, and let $A=A(P'_n)$ be its ordinary adjacency matrix. The continuous-time quantum walk is $U(t)=e^{itA}$.
    
    Is $u$ sharply $(1/n)$-sedentary in $P'_n$ for every such $n$? Equivalently, does
    $$\inf_{t>0}|U(t)_{u,u}|=\frac{1}{n}$$
    hold for all odd $n\ge 5$?

## Source or original work

    Hermie Monterde, New results in vertex sedentariness, arXiv:2401.00362v1 (31 December 2023, manuscript dated 2 January 2024). §4, Example 18, printed and PDF p. 7, final sentence.

## Definitions and assumptions

    The vertices $1$ and $n+1$ are nonadjacent twins, and the graph has $n+1$ vertices. Time $t$ ranges over positive real numbers. For $0<C\le 1$, a vertex $u$ is sharply $C$-sedentary if $\inf_{t>0}|U(t)_{u,u}|=C$.
