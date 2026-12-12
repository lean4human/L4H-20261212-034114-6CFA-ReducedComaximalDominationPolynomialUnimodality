# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Unimodality of domination polynomials of reduced comaximal graphs over residue rings

## Original statement

    For every integer $n>1$, let $G_n=\mathcal G(\mathbb Z/n\mathbb Z)$ be the reduced comaximal graph. Its vertices are the nonunits outside the Jacobson radical. Distinct vertices are adjacent if their principal ideals sum to the whole ring. A vertex set is dominating if each vertex outside it has a neighbor in it.
    
    Write $N_n=|V(G_n)|$ and let $d_{n,j}$ count the dominating sets of size $j$. The domination polynomial is
    $$
    D(G_n;x)=\sum_{j=0}^{N_n}d_{n,j}x^j.
    $$
    Is it unimodal for every $n>1$? In other words, does each such $n$ admit an index $0\le m\le N_n$ such that
    $$
    d_{n,0}\le\cdots\le d_{n,m}\ge\cdots\ge d_{n,N_n}?
    $$

## Source or original work

    Elham Mehdi-Nezhad, Domination and maximal intersecting families in comaximal graphs of commutative rings, first arXiv version, 5 November 2026. Section Seven, Problem Seven dot Three, the unimodality question for the domination polynomial in Theorem Five dot Five.

## Definitions and assumptions

    Let $p_1,\ldots,p_k$ be the distinct prime divisors of $n$, and let $\mathcal P_k$ be the family of nonempty proper subsets of $[k]=\{1,\ldots,k\}$. A vertex has type $A$ when the primes indexed by $A$ are exactly the prime divisors of $n$ that divide its representative. For $k\ge 2$, Corollary 5.4 gives the number of vertices of type $A$ as
    $$
    w(A)=\frac{n}{p_1\cdots p_k}\prod_{i\in[k]\setminus A}(p_i-1).
    $$
    For $\mathcal T\subseteq\mathcal P_k$, put $U(\mathcal T)=\{A\in\mathcal P_k:\forall B\in\mathcal T,\ A\cap B\ne\varnothing\}$. Theorem 5.5 gives
    $$
    D(G_n;x)=
    \sum_{U(\mathcal T)\subseteq\mathcal T\subseteq\mathcal P_k}
    \left(\prod_{A\in U(\mathcal T)}x^{w(A)}\right)
    \left(\prod_{A\in\mathcal T\setminus U(\mathcal T)}
    \bigl((1+x)^{w(A)}-1\bigr)\right).
    $$
    When $n$ is a prime power, the graph is empty and $D(G_n;x)=1$ since its empty vertex set is dominating.
