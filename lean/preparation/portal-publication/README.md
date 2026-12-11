# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fiol, Martínez-Montoya and Rios Fukelman’s second Lee–Yang conjecture on sums over trees

## Original statement

    Conjecture Two states, “If we sum the polynomials of all the trees with the same number of edges, the resulting polynomial still has the Lee-Yang property.” The formulation here uses the planar free-energy expansion described at the beginning of Section Two point Two and collects the coefficients of products of odd zeta values in that expansion.
    
    Form the sum over trees
    $$
    S_n(x)=
    \sum_{T\in\mathcal T_m}
    \sum_{\substack{1\le k_i<n_i\\1\le i\le m}}
    \left(\prod_{i=1}^{m}\binom{2n_i}{2k_i}\right)
    \prod_{v=0}^{m} V_v\bigl(1+(-1)^{d_v}x^{M_v}\bigr).
    $$
    
    Up to a nonzero scalar, $S_n$ is the coefficient of the product $\prod_{i=1}^m Z_{2n_i-1}$ in the planar free energy evaluated at $\widetilde\lambda_1=1$ and $\widetilde\lambda_2=x$. Here $Z_{2n_i-1}$ is the formal symbol for the corresponding odd zeta value. The edge labels run over all assignments of the totals to the edges. Counting trees on a named vertex set incorporates the automorphism weights of the unlabelled expansion up to the common scalar.
    
    The conjecture asserts that for every $m,n_1,\ldots,n_m$ as above and every $z\in\mathbb C$, if $S_n(z)=0$ then $|z|=1$.

## Source or original work

    Bartomeu Fiol, Jairo Martínez-Montoya and Alan Rios Fukelman. Journal of High Energy Physics, August 2020, article 161. arXiv 2006.06379, version two, dated 15 June 2020. Conjecture Two in Section Two point Two, on printed page fourteen and PDF page fifteen. The opening of that section on printed page twelve identifies the sum as the sum of planar free-energy tree contributions.

## Definitions and assumptions

    Fix an integer $m\ge 1$ and integers $n_1,\ldots,n_m\ge 2$. Let $\mathcal T_m$ be all directed edge-labelled trees on the vertex set $\{0,\ldots,m\}$ with edges labelled $1,\ldots,m$. Each edge has a chosen direction, and forgetting the directions and edge labels gives a simple undirected tree.
    
    For a tree $T\in\mathcal T_m$, sum over splits $k=(k_1,\ldots,k_m)$ with $1\le k_i<n_i$. Give the source of edge $i$ the part $n_i-k_i$ and its target the part $k_i$. At vertex $v$, let $d_v$ be the degree, $a_{v,1},\ldots,a_{v,d_v}$ the incident parts, and $M_v=\sum_{j=1}^{d_v}a_{v,j}$ their sum. The vertex factor is
    $$
    V_v=\frac{(M_v-1)!}{(M_v-d_v+2)!}
    \prod_{j=1}^{d_v}\frac{(2a_{v,j})!}{(a_{v,j}-1)!\,a_{v,j}!}.
    $$
