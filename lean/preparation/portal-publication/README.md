# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The OEIS A252505 convolution conjecture for fourth-power-free divisors

## Original statement

    For each positive integer $n$, let $a(n)$ be the number of positive divisors of $n$ that are divisible by no fourth power of a prime. Let $b(n)$ count the positive integer pairs $(x,y)$ with $x\le y$ and
    $$\frac1n=\frac1x+\frac1y$$
    in $\mathbb Q$. The count includes the pair with $x=y$.
    
    Write $\tau(d)$ for the number of positive divisors of $d$, and define
    $$h(n)=\sum_{d\mid n}\left\lceil\frac{\tau(d)}2\right\rceil,\qquad g(n)=h(n)\bmod 2.$$
    Let $c$ be the integer-valued Dirichlet inverse of $g$. Equivalently, $c(1)=1$ and, for $n>1$,
    $$c(n)=-\sum_{\substack{d\mid n\\d<n}} g(n/d)c(d).$$
    
    Prove that for every positive integer $n$,
    $$a(n)=\sum_{d\mid n} b(d)c(n/d).$$

## Source or original work

    Antti Karttunen, The On-Line Encyclopedia of Integer Sequences, A252505, “Number of biquadratefree (4th power free) divisors of n.” A252505, FORMULA, final line of Antti Karttunen’s May 14, 2025 contribution. It gives the convolution of A018892 and A378214 and marks it “[Conjectured]”.

## Definitions and assumptions

    All divisors in the sums are positive. The index runs over the positive integers, including $n=1$.
