# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact Binary Symmetric Channel Optimality Near Independence

## Original statement

    Prove that for every $(C_u,C_v)\in[0,1]^2$ there is a threshold $\theta(C_u,C_v)\in[0,1/2)$ such that for every $p\in(\theta(C_u,C_v),1/2]$, the two binary symmetric channels from $X$ to $U$ and from $Y$ to $V$ with crossover probabilities
    $$
    \alpha=h_b^{-1}(1-C_u),\qquad \beta=h_b^{-1}(1-C_v).
    $$
    satisfy the respective rate constraints and attain $R(C_u,C_v,p)$.

## Source or original work

    Michael Dikshtein, Or Ordentlich and Shlomo Shamai (Shitz), The Double-Sided Information Bottleneck Function, Entropy 24(9), article 1321 (2022). Section 3.1, Conjecture 3, printed page 11. DOI 10.3390/e24091321.

## Definitions and assumptions

    Let $(X,Y)$ be a doubly symmetric binary source with crossover probability $p\in[0,1/2]$. For $x,y\in\{0,1\}$ its joint mass function is
    $$
    P_{XY}(x,y)=\frac12\begin{cases}1-p & x=y,\\ p & x\ne y.\end{cases}
    $$
    Allow arbitrary finite output alphabets for $U$ and $V$. The test channels have joint law
    $$
    P_{XYUV}(x,y,u,v)=P_{XY}(x,y)P_{U\mid X}(u\mid x)P_{V\mid Y}(v\mid y).
    $$
    The double-sided information bottleneck value is
    $$
    R(C_u,C_v,p)=\sup\bigl\{I(U;V)\ \bigm|\ I(X;U)\le C_u,\ I(Y;V)\le C_v\bigr\},
    $$
    where the supremum ranges over those test channels. Entropy and mutual information are measured in bits. Here $h_b(t)=-t\log_2t-(1-t)\log_2(1-t)$ with the continuous endpoint convention, and $h_b^{-1}$ inverts the restriction of $h_b$ to $[0,1/2]$. A binary symmetric channel flips its input bit with the same crossover probability for either input.
