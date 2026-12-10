# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chen–He–Lai–Li Conjecture 6.1 on the local average order of dominating sets at a stem

## Original statement

    Let $G$ be a finite simple undirected graph on $n\ge 2$ vertices with no isolated vertices. For any vertex $v$ of $G$ with exactly $\ell\ge 1$ leaf neighbours, the local average order of dominating sets containing $v$ satisfies
    $$
    \operatorname{avd}_v(G)\le \frac{4n+1}{6}.
    $$
    Equality holds if and only if $\ell=1$ and $G$ is star-like.

## Source or original work

    Tingyun Chen, Weihua He, Hong-Jian Lai and Jianping Li, “On the local average order of dominating sets”, arXiv:2610.11446v1 (8 October 2026). DOI 10.48550/arXiv.2610.11446. Conjecture 6.1 in §6, printed p. 12 (PDF p. 12).

## Definitions and assumptions

    A leaf is a vertex of degree one. An $\ell$-stem has exactly $\ell$ leaf neighbours. A graph is star-like if every vertex is a leaf or a stem with one or two leaf neighbours. A set $S\subseteq V(G)$ is dominating if every vertex outside $S$ has a neighbour in $S$. With $\mathcal D_v(G)$ the family of dominating sets that contain $v$, the local average order is
    $$
    \operatorname{avd}_v(G)=\frac{\sum_{S\in\mathcal D_v(G)}|S|}{|\mathcal D_v(G)|}.
    $$
    The full vertex set belongs to $\mathcal D_v(G)$.
