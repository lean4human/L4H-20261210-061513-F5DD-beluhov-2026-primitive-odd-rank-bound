# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beluhov’s Conjecture 2 on the half-diamond rank of primitive odd-order Gale–Robinson sequences

## Original statement

    Let $m$ be a nonnegative integer and let $(n_1,n_2,n_3)$ be a triple of positive integers with $\gcd(n_1,n_2,n_3)=1$ and $n=n_1+n_2+n_3=2m+3$. Let $s$ be a sequence of nonzero complex numbers indexed by a finite or infinite integer interval $I$ containing $\{0,\ldots,n-1\}$. Suppose there are fixed complex coefficients $a_1,a_2,a_3$ such that, whenever $i,i+n\in I$,
    $$
    s_i s_{i+n}
    = a_1s_{i+n_1}s_{i+n_2+n_3}
    + a_2s_{i+n_2}s_{i+n_3+n_1}
    + a_3s_{i+n_3}s_{i+n_1+n_2}.
    $$
    
    Write $M=s\times s$, so $M_{i,j}=s_i s_j$. To form a $k\times k$ half-diamond submatrix, choose diagonal offsets $d_1,\ldots,d_k$ and anti-diagonal offsets $e_1,\ldots,e_k$. The offsets are integers distinct within each list. The two lists have a common parity, and in at least one list all offsets are congruent modulo $4$. Require each intersection
    $$
    (x_{uv},y_{uv})=\left(\frac{d_u+e_v}{2},\frac{e_v-d_u}{2}\right)
    $$
    to belong to $I\times I$. The associated half-diamond minor is $\det\bigl((M_{x_{uv},y_{uv}})_{1\le u,v\le k}\bigr)$. The half-diamond rank is the smallest nonnegative integer $r$ for which all half-diamond minors of size $(r+1)\times(r+1)$ vanish.
    
    Is the half-diamond rank of $s\times s$ at most $2^m$? Equivalently, must every half-diamond minor of size $(2^m+1)\times(2^m+1)$ vanish?

## Source or original work

    Nikolai Beluhov, Diamond Determinants and Somos Sequences, arXiv:2602.24239v2 (17 June 2026). §1, Conjecture 2, printed and PDF p. 4.

## Definitions and assumptions

    The index set $I$ is a finite or infinite integer interval containing $\{0,\ldots,n-1\}$. The three type entries are positive integers with $\gcd(n_1,n_2,n_3)=1$, and for some nonnegative integer $m$ we have $n=n_1+n_2+n_3=2m+3$. All sequence terms on $I$ are nonzero complex numbers. The same complex coefficients $a_1,a_2,a_3$ apply throughout the sequence, and zero coefficients are allowed.
