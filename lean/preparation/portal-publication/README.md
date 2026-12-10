# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for OEIS A397356

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n\in\mathbb Z[[x]]$ be the ordinary generating series of OEIS A397356. It is determined by $A(0)=A'(0)=1$ and the following identity for each integer $n\ge 2$:
    $$[x^n]\frac{1}{A(x)^{n^2}}=[x^n]\frac{1}{A(x)^{n^2-1}}.$$
    
    Paul D. Hanna conjectured that for every integer $n\ge 0$,
    $$a(n)\text{ is odd}\quad\Longleftrightarrow\quad\exists\,k\in\mathbb Z_{\ge 0},\ n+1=2^k.$$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A397356, NAME and the first conjecture in COMMENTS. The entry’s AUTHOR field is dated July 3, 2026.

## Definitions and assumptions

    The notation $[x^n]$ extracts the coefficient of $x^n$. In the Lean target, $R(x)A(x)=1$ expresses that $R(x)=1/A(x)$. The initial conditions specify the coefficients of $A$ in degrees $0$ and $1$. The parity statement starts at $n=0$ and allows $2^0=1$.
