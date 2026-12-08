# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sheppard’s OEIS A381737 Conjecture 3 on the Hermite tie generating function

## Original statement

    For the increasing one-based enumeration $a(1),a(2),\ldots$ of the qualifying Hermite orders below, Sheppard conjectured the ordinary generating function identity
    $$
    \sum_{n\ge 1}a(n)X^n=\frac{8X+5X^2+5X^3-X^4-X^5}{(1-X)^3(1+X)^2}\quad\text{in }\mathbb{Q}[[X]].
    $$
    The series has coefficient $0$ at $X^0$ and coefficient $a(n)$ at every $X^n$ with $n\ge 1$. The denominator has constant coefficient $1$, and the quotient uses its inverse in $\mathbb{Q}[[X]]$.

## Source or original work

    OEIS A381737, revision 28 (16 March 2025), FORMULA (%F), Conjecture 3. NAME (%N), EXAMPLE (%e), and OFFSET (%O) specify the coefficient condition and one-based indexing.

## Definitions and assumptions

    For each order $k\in\mathbb{N}=\{0,1,2,\ldots\}$, let $H_k$ be the physicists’ Hermite polynomial
    $$
    H_k(t)=\sum_{r=0}^{\lfloor k/2\rfloor}\frac{(-1)^r k!}{r!(k-2r)!}(2t)^{k-2r}.
    $$
    An order qualifies exactly when precisely two distinct exponents in $\{0,\ldots,k\}$ attain the maximum of $|[t^j]H_k(t)|$ over that entire set, including the zero coefficients of the other parity. The terms $a(n)$ are positive and strictly increasing for $n\ge1$. Every qualifying order occurs at exactly one such index.
