# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The leading coefficient of the size Ramsey number of complete bipartite graphs with one fixed part

## Original statement

    Determine the asymptotic size Ramsey number of $K_{s,t}$ for each fixed positive integer $s$ as the positive integer $t$ tends to infinity, as asked in the complete bipartite part of Problem B. Pikhurko's formula gives
    $$\widehat r(K_{s,t})=c_s t+O_s(1)\qquad(t\to\infty),$$
    where the minimum below is attained.
    $$c_s=\min_{\substack{a\in\mathbb N\\a\ge2s-1}}
    \frac{2a\binom{a}{s}}{\binom{\lfloor a/2\rfloor}{s}+\binom{\lceil a/2\rceil}{s}}.$$
    
    Here $O_s(1)$ means that for each fixed $s$ the absolute error is bounded for all sufficiently large $t$ by a constant that may depend on $s$. In particular, $\widehat r(K_{s,t})/t$ tends to $c_s$.

## Source or original work

    Erdős, Faudree, Rousseau and Schelp, The Size Ramsey Number, Section 3, Problem B. Oleg Pikhurko, Asymptotic Size Ramsey Results for Bipartite Graphs, Section 4, Theorem 10, two-color specialization.

## Definitions and assumptions

    Let $K_{s,t}$ be the complete bipartite graph with parts of sizes $s$ and $t$. Its two-color size Ramsey number $\widehat r(K_{s,t})$ is the minimum number of edges in a finite simple graph $H$ such that every red–blue coloring of the edges of $H$ contains a monochromatic copy of $K_{s,t}$ as a subgraph. If $0\le b<s$, set $\binom{b}{s}=0$.
