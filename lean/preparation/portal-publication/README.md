# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rajchel-Mieldzioć et al., Conjecture 19 on circulant unitary lifts

## Original statement

    For each positive integer $d$, let $C_d$ be the set of real $d\times d$ circulant matrices and $U_d$ the set of unistochastic matrices of order $d$. A matrix $B$ belongs to $U_d$ if there is a complex unitary matrix $U$ with $B_{jk}=|U_{jk}|^2$ for all $j,k$. Let $C_d^2$ be the set of doubly circulant unistochastic matrices, obtained by requiring a circulant complex unitary realization $V$.
    
    Does the equality
    $$
    C_d\cap U_d=C_d^2
    $$
    hold for every $d$? Equivalently, does every $B\in C_d\cap U_d$ admit a circulant complex unitary $V$ with $B_{jk}=|V_{jk}|^2$ for all $j,k$?

## Source or original work

    Grzegorz Rajchel-Mieldzioć, Kamil Korzekwa, Zbigniew Puchała and Karol Życzkowski, “Algebraic and geometric structures inside the Birkhoff polytope,” arXiv:2101.11288v1 (2021). Section IV.B, p. 11, Conjecture 19 and Lemma 18. Definitions 4–6 on pp. 3–4 and equation (7) fix the sets. Section V, p. 13, restates the question beyond the proved range.

## Definitions and assumptions

    The dimension $d$ ranges over the positive integers. For a matrix $M$, circulant means $M_{j+\ell,k}=M_{j,k-\ell}$ for all $j,k,\ell$, with indices modulo $d$. A unitary realization has bistochastic squared moduli since its rows and columns are unit vectors. Entrywise squared moduli also preserve the circulant identities, giving $C_d^2\subseteq C_d\cap U_d$ in every dimension.
