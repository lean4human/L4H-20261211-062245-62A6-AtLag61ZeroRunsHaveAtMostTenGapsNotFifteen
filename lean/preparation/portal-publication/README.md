# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    At lag 61, zero-runs have at most ten gaps, not fifteen

## Original statement

    Let $k=61$ and define $(x_n)_{n\ge1}$ in $\mathbb F_3$ by $x_1=\cdots=x_{k-1}=0$, $x_k=1$, and $x_n=x_{n-1}+x_{n-k}^2$ for $n\ge k+1$. A run with $g\ge1$ gaps starts at some $r\ge k+1$ and satisfies $x_{r+i}=0\iff i\equiv0\pmod 4$ for all $0\le i\le 4g$ (the run need not be maximal). Then: (i) the greatest $g$ for which a $g$-gap run exists is $10$; in particular no 15-gap run exists, so the bound $\lfloor(61-1)/4\rfloor=15$ is not attained. (ii) The least $p>0$ such that $x_{n+p}=x_n$ for all sufficiently large $n$ is $8946$. (iii) The least $\mu\ge0$ with $x_{n+8946}=x_n$ for all $n>\mu$ is $739$. (iv) For every $r$, a ten-gap run starts at $r$ if and only if $r=2780+8946m$ for some integer $m\ge0$.

## Source or original work

    The cited manuscript, version 3.

## Definitions and assumptions

    None beyond the definition of the sequence with $k=61$.
