# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tsuchiya’s Question 4.6 on a uniform volume bound for lattice polytopes

## Original statement

    Does there exist an absolute real constant $c>0$ such that every lattice polytope $P$ with Ehrhart $h^*$-polynomial $h_P^*(t)=1+at^k+bt^{2k}$, where $a,b,k$ are integers satisfying $a\ge 1$, $b\ge 2$ and $k\ge 2$, has normalized volume $\operatorname{vol}(P)\le c(b+1)$?

## Source or original work

    Akiyoshi Tsuchiya, “Scott-type inequalities for trinomial h*-polynomials,” arXiv:2610.35287v1 (26 October 2026). §4, Question 4.6, p. 16 (printed and PDF page). §1, p. 1 defines the Ehrhart numerator and normalized volume.

## Definitions and assumptions

    In its affine-lattice coordinates, a $d$-dimensional lattice polytope $P$ is the full-dimensional convex hull of finitely many points in $\mathbb{Z}^d$. Its Ehrhart $h^*$-polynomial is the numerator of $\sum_{m\ge 0}|mP\cap\mathbb{Z}^d|t^m=h_P^*(t)/(1-t)^{d+1}$. Its normalized volume is $d!$ times its Euclidean volume in these coordinates. The same $c$ must work for every $d,P,a,b,k$.
