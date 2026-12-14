# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Courtiel, Melczer, Mishna and Raschel’s Conjecture Twenty-One on central weights for lattice walks

## Original statement

    Let $Q_a(x_1,\ldots,x_d;t)$ be the formal generating series of walks from the origin in the nonnegative orthant. Each walk of length $n$ ending at $\mathbf i=(i_1,\ldots,i_d)$ contributes its weight times $x_1^{i_1}\cdots x_d^{i_d}t^n$. Let $Q$ be the series for the same walks with every step weight equal to one.
    
    Suppose the real scaling constants $\alpha_1,\ldots,\alpha_d,\beta$ satisfy
    $$
    Q_a(x_1,\ldots,x_d;t)=Q(\alpha_1x_1,\ldots,\alpha_dx_d;\beta t).
    $$
    Must the weighting be central, and must the same scaling constants satisfy
    $$
    a_s=\beta\prod_{k=1}^d\alpha_k^{\pi_k(s)}\qquad (s\in S),
    $$
    where $\pi_k(s)$ is the $k$th coordinate of the step $s$?

## Source or original work

    J. Courtiel, S. Melczer, M. Mishna and K. Raschel. Weighted Lattice Walks and Universality Classes. arXiv version two, 2017. Conjecture Twenty-One on page thirty, in the first subsection on conjectures about the converse.

## Definitions and assumptions

    The dimension $d$ is arbitrary, $S$ is a finite subset of $\mathbb Z^d$, and every step weight $a_s$ is a positive real number. A legal walk uses steps from $S$ and all its vertices, including its initial and final vertices, lie in $\mathbb Z_{\ge 0}^d$. The weight of a walk is the product of its step weights, with the empty product equal to one. A weighting is central if any two legal walks with the same length, starting point and endpoint have equal weights. The common starting point may be any point in the orthant. Equality of the formal series is coefficientwise at every nonnegative endpoint exponent and time degree, including zero and unreachable indices.
