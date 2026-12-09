# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Quesne’s coefficient conjecture for quasi-exactly solvable Kepler–Coulomb extensions on the sphere

## Original statement

    For the $m$-th quasi-exactly solvable extension of the Kepler–Coulomb potential on a sphere, let $m\ge2$ be an integer, $Q>0$ the rescaled coupling, and $\kappa>0$ the curvature. Set $\mu=\lfloor m/2\rfloor$. In Quesne’s generating-function construction the real coefficients $a_0,\ldots,a_m$ satisfy equations (4.13)–(4.17), in order.
    
    $$
    \begin{aligned}
    (m+1)a_0-a_1&=1,\\
    mQa_0-Qa_1-\sum_{k=1}^{\mu}a_{2k}&=0,\\
    (m-2k)a_{2k}-Qa_{2k+1}-\sum_{\ell=k+1}^{\mu}a_{2\ell}&=0
       && (1\le k\le\lfloor(m-1)/2\rfloor),\\
    \kappa(m+1-2k)(a_{2k-1}-a_{2k+1})-Qa_{2k}&=0
       && (1\le k\le\mu-1),\\
    \begin{cases}
    2\kappa a_{m-2}-Qa_{m-1}-2\kappa a_m,& m\equiv 1\pmod 2,\\
    \kappa a_{m-1}-Qa_m,& m\equiv 0\pmod 2
    \end{cases}&=0.
    \end{aligned}
    $$
    
    Prove that for each $m\ge2$ there are positive constants $b=(b_1,\ldots,b_\mu)$ and $c^{(k)}=(c_j^{(k)})_{1\le j\le\lfloor(m-1)/2\rfloor-k}$ for $0\le k\le\lfloor(m-1)/2\rfloor$, independent of $Q$ and $\kappa$, such that the system has a unique solution $(a_0,\ldots,a_m)$ for every $Q,\kappa>0$, and its coordinates have the following forms. Use the notation below, with empty products equal to $1$ and empty sums equal to $0$.
    
    $$
    \begin{aligned}
    S_n(d)&=Q^{2n}+\sum_{j=1}^{n}d_j\kappa^j Q^{2(n-j)},
    & D_\mu&=S_\mu(b),\\
    P_n^{\mathrm{odd}}&=\prod_{r=1}^{n}(Q^2+4r^2\kappa),
    & P_n^{\mathrm{even}}&=\prod_{r=1}^{n}(Q^2+(2r-1)^2\kappa).
    \end{aligned}
    $$
    
    For $m=2\mu+1$, equations (4.19)–(4.21) give
    
    $$
    \begin{aligned}
    a_0&=\frac{P_\mu^{\mathrm{odd}}}{D_\mu},\\
    a_{2k}&=\frac{(2\mu+1)!}{(2\mu-2k+1)!}
    \frac{\kappa^k QP_{\mu-k}^{\mathrm{odd}}}{D_\mu}
    && (1\le k\le\mu),\\
    a_{2k+1}&=\frac{(2\mu+1)!}{(2\mu-2k)!}
    \frac{\kappa^k S_{\mu-k}(c^{(k)})}{D_\mu}
    && (0\le k\le\mu).
    \end{aligned}
    $$
    
    For $m=2\mu$, equations (4.22)–(4.24) give
    
    $$
    \begin{aligned}
    a_0&=\frac{P_\mu^{\mathrm{even}}}{D_\mu},\\
    a_{2k}&=\frac{(2\mu)!}{(2\mu-2k)!}
    \frac{\kappa^k QP_{\mu-k}^{\mathrm{even}}}{D_\mu}
    && (1\le k\le\mu),\\
    a_{2k+1}&=\frac{(2\mu)!}{(2\mu-2k-1)!}
    \frac{\kappa^k Q^2 S_{\mu-k-1}(c^{(k)})}{D_\mu}
    && (0\le k\le\mu-1).
    \end{aligned}
    $$
    
    In §5 Quesne asks to prove the conjecture by finding explicit values of the constants $b_j$ and $c_j^{(k)}$.

## Source or original work

    C. Quesne, Quasi-exactly solvable extensions of the Kepler–Coulomb potential on the sphere, Annals of Physics 451 (2023), 169265. DOI 10.1016/j.aop.2023.169265. arXiv:2206.01033v3 (14 March 2023). §4.2, pp. 18–19, system (4.13)–(4.17) and the unnumbered Conjecture with formulas (4.19)–(4.24). §5, p. 22, asks for a proof by finding the constants explicitly. Printed and PDF page numbers coincide.

## Definitions and assumptions

    $m\ge2$ is an integer. The rescaled coupling $Q$ and the spherical curvature $\kappa$ are positive reals. The positive constants $b_j$ and $c_j^{(k)}$ depend on the discrete indices and $m$ alone. The unknowns and the uniqueness assertion concern the real coordinates $a_0,\ldots,a_m$.
