# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Four-basis unextendibility of Szöllősi pairs in dimension six

## Original statement

    Show that no set of four pairwise mutually unbiased orthonormal bases of $\mathbb C^6$ contains both the standard basis and the columns of any normalized member $H$ of the Szöllősi two-parameter family.
    
    Equivalently, for every $H$ specified below, show that there do not exist normalized complex Hadamard matrices $K$ and $L$ of order six for which $H^\dagger K$, $H^\dagger L$, and $K^\dagger L$ are all normalized complex Hadamard matrices. The symbol $\dagger$ denotes conjugate transpose.

## Source or original work

    Daniel McNulty and Stefan Weigert, Mutually Unbiased Bases in Composite Dimensions – A Review, arXiv version two, 2026. Subsection Eight dot One, page sixty-one, in the paragraph immediately after Conjecture Eight dot One.

## Definitions and assumptions

    Take complex parameters $x,y,u,v$ with $|x|=|y|=|u|=|v|=1$ and
    \[
    x+y+(xy)^{-1}+u+v+(uv)^{-1}=0.
    \]
    Under the unit-modulus conditions above, the displayed sum is zero if and only if the triples $x,y,(xy)^{-1}$ and $u,v,(uv)^{-1}$ are the full root lists of $f_\alpha$ and $f_{-\alpha}$ for some $\alpha\in\mathbb C$, where $f_a(t)=t^3-at^2+\overline a\,t-1$. Use all such choices, counting repeated roots with multiplicity. The Szöllősi representative is given by
    \[
    X(x,y,u,v)=
    \begin{pmatrix}
    1&1&1&1&1&1\\
    1&x^2y&xy^2&xy/(uv)&uxy&vxy\\
    1&x/y&x^2y&x/u&x/v&uvx\\
    1&uvx&uxy&-1&-uxy&-uvx\\
    1&x/u&vxy&-x/u&-1&-vxy\\
    1&x/v&xy/(uv)&-xy/(uv)&-x/v&-1
    \end{pmatrix},
    \qquad H=\frac{X(x,y,u,v)}{\sqrt{6}}.
    \]
    A normalized complex Hadamard matrix of order six is a unitary matrix all of whose entries have squared modulus $1/6$. Its columns form an orthonormal basis mutually unbiased to the standard basis. Two orthonormal bases are mutually unbiased if every squared cross-basis inner product equals $1/6$.
