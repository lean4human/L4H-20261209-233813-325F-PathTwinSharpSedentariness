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

## Source attribution

Authors: Hermie Monterde

Location: arXiv:2401.00362v1, §4, Example 18, printed and PDF p. 7, final sentence.

Monterde proves the lower bound given by the reciprocal of the original path order and establishes sharpness for order five in Example Eighteen. Trureturing contributors refute the full conjecture in PathTwinSharpSedentariness.result using an original path on nine vertices. The return-amplitude modulus is at least five eighteenths at every real time.

Previous manuscript commit: `2b77e184305a60d5c143cd0b053f99a759bf4939`

## 中文题面

对每个奇整数 $n\ge 5$，令 $P_n$ 为顶点依次为 $1,2,\ldots,n$ 的简单无权路径图。添加顶点 $n+1$ 及边 $\{2,n+1\}$，得到图 $P'_n$。取 $u=1$，令 $A=A(P'_n)$ 为其普通邻接矩阵，连续时间量子游走为 $U(t)=e^{itA}$。

是否对每个这样的 $n$，顶点 $u$ 都是 $P'_n$ 中的锐 $(1/n)$-久居顶点？等价地，是否对所有奇数 $n\ge 5$ 均有
$$\inf_{t>0}|U(t)_{u,u}|=\frac{1}{n}$$
成立？
