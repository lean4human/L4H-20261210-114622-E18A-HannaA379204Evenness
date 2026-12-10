# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s evenness conjecture for OEIS A379204

## Original statement

    Let $A(x)=\sum_{n\ge 1}a(n)x^n$ be the normalized formal power series with integer coefficients defined by the bilateral Laurent identity
    $$
    \frac{1}{x}=\sum_{m\in\mathbb Z} A(x)^m\bigl(A(x)^m+4\bigr)^{m+1}.
    $$
    Is $a(n)$ even for every integer $n>1$?

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A379204 (entry dated December 20, 2024). COMMENTS (%C), first conjecture, “Conjecture: a(n) is even for n > 1.” The defining equation appears in NAME (%N) and FORMULA (%F), equation (1).

## Definitions and assumptions

    Work in $\mathbb Z[[x]]$, with $A(0)=0$ and $a(1)=1$. Multiply the defining identity by $xA(x)$. The term at $m=-1$ contributes $x$. For the remaining terms, write $A=A(x)$ and set
    $$
    T_m(A)=\begin{cases}
     A^m(A^m+4)^{m+1} & m\ge 0,\\
     0 & m=-1,\\
     A^{(r-1)^2-1}(1+4A^r)^{-(r-1)} & m=-r,\ r\ge 2.
    \end{cases}
    $$
    The negative power in the last branch uses the formal inverse of the unit $1+4A^r$. For each $N\ge 0$, the degree-$N$ equation is
    $$
    [x^N]A=[x^N]\!\left(x+xA\sum_{m=-N-2}^{N}T_m(A)\right).
    $$
    All omitted terms vanish at this degree.
