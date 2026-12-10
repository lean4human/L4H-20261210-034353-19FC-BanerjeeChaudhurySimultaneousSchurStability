# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Banerjee–Chaudhury Conjecture 1.1 on simultaneous Schur stability of image reconstruction operators

## Original statement

    For matrices satisfying the assumptions below, define
    $$
    P(t)=W(I-tB),\qquad R(t)=I-W+(I+tB)^{-1}(2W-I).
    $$
    For $t>0$, the matrix $I+tB$ is positive definite and hence invertible. The conjecture asserts that for every such choice of $n,W,B,\pi$ and every real $t$ with $0<t<2/\varrho(B)$, both operators are Schur stable.
    $$
    \varrho(P(t))<1\qquad\text{and}\qquad\varrho(R(t))<1.
    $$

## Source or original work

    Debraj Banerjee and Kunal N. Chaudhury, On the Schur Stability of Some Image Reconstruction Operators, arXiv:2509.06715v1 (8 September 2025). §1, p. 4, Conjecture 1.1 and the preceding nonsymmetry convention. The spectral radius, Schur stability, and Eqs. (1)–(2) are on p. 1.

## Definitions and assumptions

    Let $n\ge 1$ be an integer, $I$ the $n\times n$ identity matrix, and $e\in\mathbb R^n$ the all-ones vector. Let $W\in\mathbb R^{n\times n}$ be nonsymmetric and row-stochastic, so $W$ has nonnegative entries and $We=e$. Assume $W$ is primitive, meaning that some positive integer power of $W$ has strictly positive entries. Write $\pi$ for the normalized positive left Perron vector, so $\pi^\top W=\pi^\top$, $\pi_i>0$ for every $i$, and $\pi^\top e=1$.
    
    Let $B\in\mathbb R^{n\times n}$ be nonzero, symmetric, and positive semidefinite. For a square matrix $A$ of order $n$, let $\varrho(A)=\max_{\lambda\in\sigma_{\mathbb C}(A)}|\lambda|$ be its spectral radius, computed from its complex eigenvalues. Assume that $Be\le \varrho(B)e$ componentwise and that $\pi^\top Be>0$.
