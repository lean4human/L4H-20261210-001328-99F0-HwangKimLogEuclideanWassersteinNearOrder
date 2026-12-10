# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hwang–Kim’s near-order question for the log-Euclidean mean and Wasserstein barycenter

## Original statement

    Let $m\ge 1$ and $n\ge 2$ be integers, $\mathbb P_m$ the cone of complex Hermitian positive definite $m\times m$ matrices, $\mathbb A=(A_1,\ldots,A_n)\in\mathbb P_m^n$, and $\omega=(w_1,\ldots,w_n)$ a positive probability vector. For $X,Y\in\mathbb P_m$, define the metric geometric mean and the near-order relation by
    $$
    X\#Y=X^{1/2}(X^{-1/2}YX^{-1/2})^{1/2}X^{1/2},\qquad
    X\preceq Y\iff I_m\le X^{-1}\#Y,
    $$
    where $\le$ is the Loewner order. Define the log-Euclidean mean by
    $$
    \mathrm{LE}(\omega;\mathbb A)=\exp\!\left(\sum_{j=1}^{n}w_j\log A_j\right).
    $$
    The Wasserstein barycenter is the unique positive definite minimizer
    $$
    \Omega(\omega;\mathbb A)=\operatorname*{arg\,min}_{X\in\mathbb P_m}\sum_{j=1}^{n} w_j d_W(X,A_j)^2,
    $$
    where the Bures–Wasserstein distance is
    $$
    d_W(X,Y)=\left[\operatorname{tr}(X+Y)-2\operatorname{tr}\left((X^{1/2}YX^{1/2})^{1/2}\right)\right]^{1/2}.
    $$
    All matrix powers, logarithms and exponentials are defined by spectral functional calculus.
    
    Is it true for every such $m,n,\mathbb A,\omega$ that
    $$
    \mathrm{LE}(\omega;\mathbb A)\preceq\Omega(\omega;\mathbb A)?
    $$

## Source or original work

    Jinmi Hwang and Sejong Kim, Near-order relation of power means, arXiv:2407.07438v1 (10 July 2024). §6, printed and PDF p. 17, final unnumbered displayed open question and the preceding paragraph beginning “It would be an interesting problem to study whether the weak log-majorization relation generalizes to the near-order or entrywise eigenvalue relation.”

## Definitions and assumptions

    Finite dimensions $m\ge1$, $n\ge2$, complex Hermitian positive definite inputs $A_j$, and real weights $w_j>0$ with $\sum_{j=1}^n w_j=1$.
