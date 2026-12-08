# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Asgarli–Ghioca Conjecture 9.2 on irreducible factors of parameter iterates

## Original statement

    For $\alpha,\beta\in\mathbb F_q$ and $\lambda\in\overline{\mathbb F}_p$, let $f_\lambda(z)=z^d+\lambda$. The compositional iterate $P_{n,\alpha}(\lambda)=f_\lambda^{\circ n}(\alpha)$ is a polynomial in $\mathbb F_q[\lambda]$, defined by
    
    $$
    P_{0,\alpha}(\lambda)=\alpha,\qquad
    P_{n+1,\alpha}(\lambda)=P_{n,\alpha}(\lambda)^d+\lambda.
    $$
    
    Prove that for every positive integer $M$, there exist a positive integer $n$ and an irreducible $g(\lambda)\in\mathbb F_q[\lambda]$ such that
    
    $$
    g(\lambda)\mid P_{n,\alpha}(\lambda)-\beta,\qquad
    k=\deg g>M,\qquad
    \gcd(d,q^k-1)=1.
    $$

## Source or original work

    Conjecture 9.2 in §9.2, p. 31 of arXiv:2508.06279v2 (1 April 2026). The same conjecture appears in v1 (8 August 2025) and in Mathematische Zeitschrift 313, article 29 (2026). [Conjecture 9.2](https://arxiv.org/html/2508.06279v2#S9.Thmtheorem2)

## Definitions and assumptions

    Let $p$ be any prime and $q=p^r$ for a positive integer $r$. In the setting of §9, $d\ge 2$ is an integer that is not a power of $p$. Assume $\gcd(d,q-1)=1$.
