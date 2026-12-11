# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mehrdad’s minimum hull conjecture for planar lattice cores

## Original statement

    For an integer $n\ge 3$, let $G_{2,n}$ have vertex set $\mathbb{Z}^2$, with two distinct vertices adjacent when their sup-norm distance is at most $n$. A core is a finite nonempty set of vertices in which every vertex has at least as many neighbors inside the set as outside it. Equivalently, a finite nonempty $S\subseteq\mathbb{Z}^2$ is a core if and only if for each $p\in S$,
    $$
    \lvert S\cap (p+[-n,n]^2)\rvert \ge 2n^2+2n+1.
    $$
    
    Let $D_n$ contain one vector from each opposite pair of primitive vectors $d=(a,b)\in\mathbb{Z}^2$ with $0<\lVert d\rVert_\infty\le n$, where primitive means $\gcd(|a|,|b|)=1$. Put $k_d=\lfloor n/\lVert d\rVert_\infty\rfloor$ and let
    $$
    H_n=\sum_{d\in D_n}[0,k_d d]
    $$
    be the Minkowski sum of these real line segments.
    
    Mehrdad conjectures that for every integer $n\ge 3$ there exist a core $S$ of $G_{2,n}$ and a lattice vector $t\in\mathbb{Z}^2$ such that
    $$
    \operatorname{conv}_{\mathbb{R}}(S)=t+H_n
    \qquad\text{and}\qquad
    |S|\le |T| \quad\text{for every core }T\text{ of }G_{2,n}.
    $$

## Source or original work

    Navid Mehrdad, Minimum cores in lattice graphs: zonotope structure and quartic growth, arXiv 2611.18633v1, dated October sixth, 2026. Conjecture Seven dot Four, titled A minimum hull suffices, on page seventeen in Section Seven, subsection Two.

## Definitions and assumptions

    The closed-square count includes the center $p$. The convex hull is taken in $\mathbb{R}^2$. Reversing a generator representative translates $H_n$ by a lattice vector, so the conjecture is independent of the choice of representatives. The Lean target chooses $a>0$ or $a=0<b$.
