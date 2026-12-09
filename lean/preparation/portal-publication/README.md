# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Benjamini–Kozma–Tzalik Conjecture 6 on the d−1 polynomial prefactor for counting tiles

## Original statement

    For each integer dimension $d\ge 1$, let $t_{n,d}$ count the subsets of $[n]^d=\{1,\ldots,n\}^d$ that tile $\mathbb{Z}^d$ by translations. Do there exist a real $K_d>0$ and an integer $N_d\ge 1$ such that for every integer $n\ge N_d$,
    
    $$t_{n,d}\le K_d\,n^{d-1}\,(3^{1/3})^{n^d}\,?$$

## Source or original work

    Itai Benjamini, Gady Kozma, and Elad Tzalik, The number of tiles of ℤᵈ, arXiv:2303.07956v2 (July 2026), §3, PDF p. 5, Conjecture 6, second sentence. The tile, tile count and box volume are defined in §1 on PDF p. 1.

## Definitions and assumptions

    A set $S\subseteq\mathbb{Z}^d$ tiles $\mathbb{Z}^d$ by translations if there exists $T\subseteq\mathbb{Z}^d$ such that $\mathbb{Z}^d$ is the disjoint union of $S+z$ over $z\in T$. Each eligible subset of $[n]^d$ is counted once. The constants $K_d$ and $N_d$ may depend on $d$.
