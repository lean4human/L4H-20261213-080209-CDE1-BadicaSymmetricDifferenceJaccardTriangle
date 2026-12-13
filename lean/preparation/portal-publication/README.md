# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The symmetric-difference Jaccard triangle inequality on arbitrary lattices

## Original statement

    For an admissible complement assignment with upper-bound-independent differences, take any $U\ge A\vee B$ and define
    $$
    D_U(A,B)=A\wedge\kappa_U(B),\qquad A\mathbin{\Delta}B=D_U(A,B)\vee D_U(B,A).
    $$
    
    The symmetric-difference Jaccard formula is
    $$
    d_{f,\Delta}(A,B)=
    \begin{cases}
    0 & \text{if } A=B=\bot,\\
    \dfrac{f(A\mathbin{\Delta}B)}{f(A\vee B)} & \text{otherwise}.
    \end{cases}
    $$
    
    Whenever there is an admissible assignment with upper-bound-independent differences, does there exist such an assignment for which
    $$
    d_{f,\Delta}(A,C)\le d_{f,\Delta}(A,B)+d_{f,\Delta}(B,C)
    $$
    for every $A,B,C\in L$ and every allowed upper bound on each of the three pairs?

## Source or original work

    Costin Bădică and Amelia Bădică, On the Triangle Inequality for the Jaccard Distance in Arbitrary Lattices, arXiv 2608.18194 version one, 18 August 2026. Page 12, Section Eight, third bullet, Arbitrary lattices for submodular valuations.

## Definitions and assumptions

    Let $L$ be a lattice with bottom $\bot$, with meet $\wedge$ and join $\vee$. Let $f\colon L\to\mathbb{R}$ be nonnegative, monotone and submodular, with $f(\bot)=0$ and $f(X)>0$ for $X\ne\bot$. Submodularity means
    $$
    f(X\vee Y)+f(X\wedge Y)\le f(X)+f(Y)\qquad(X,Y\in L).
    $$
    Strict positivity away from the bottom makes the quotient defined on every pair other than the bottom pair.
    
    An admissible family chooses a complement $\kappa_U(X)$ of $X$ in $[\bot,U]$ for every $X\le U$. The chosen element obeys
    $$
    \kappa_U(X)\le U,\qquad X\wedge\kappa_U(X)=\bot,\qquad X\vee\kappa_U(X)=U.
    $$
    Require the ordered difference to be independent of the ambient upper bound. For all $A,B,U,V\in L$ with $A\vee B\le U$ and $A\vee B\le V$, require
    $$
    A\wedge\kappa_U(B)=A\wedge\kappa_V(B).
    $$
    The choice hypothesis makes the formula meaningful where complements can be nonunique.
