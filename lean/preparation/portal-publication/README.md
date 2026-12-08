# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Peter Bala’s conjecture that OEIS A363412 has no type 1 primes

## Original statement

    For each nonnegative integer $n$, define the integer coordinates $x(n)$ and $a(n)$ by
    
    $$
    P_n=\prod_{k=0}^{n}(1+k\sqrt{-3})=x(n)+a(n)\sqrt{-3}\in\mathbb Z[\sqrt{-3}].
    $$
    
    The coefficient $a(n)$ is the imaginary part of $P_n$ divided by $\sqrt{3}$ and is the term of OEIS A363412. A prime is of type 1 if it divides no term of this sequence. Peter Bala conjectured that there are no type 1 primes. In the wording of the entry, every prime divides some term.
    
    $$
    \forall p\in\mathbb N,\quad p\text{ prime}\ \Longrightarrow\
    \exists n\in\mathbb N,\quad p\mid a(n).
    $$

## Source or original work

    Peter Bala’s June 1, 2023 conjecture in OEIS A363412. Revision #19, %C paragraphs beginning “Type 1” and “We conjecture that in this case”. The product is in %N, the initial zero is in %S and %F, and the offset is in %O 0,3.

## Definitions and assumptions

    $\mathbb N=\{0,1,2,\ldots\}$. The offset is $0$ and $a(0)=0$, so the literal assertion has the common witness $n=0$. The type 1 paragraphs give no restriction to positive indices or nonzero terms. Whether such a restriction was intended is unconfirmed.
