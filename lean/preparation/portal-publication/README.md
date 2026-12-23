# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the toroidal domicule count have leading factor two?

## Original statement

    On a labelled $2n\times 2n$ square grid, identify opposite edges. From each cell take one undirected edge to each of its right, lower left, lower and lower right neighbours, with coordinates read modulo $2n$. Retain each edge separately, even if its endpoints duplicate those of another edge. A domicule tiling selects edges so that every cell belongs to exactly one selected edge. Diagonals may cross. Write $a(n)$ for the number of tilings, with $a(0)=1$ for the empty board.
    
    Let $b(n)$ count the same tilings of the square before its edges are identified, so no piece may wrap around. Define the entropy per cell by the free square limit
    $$s=\lim_{n\to\infty}\frac{\log b(n)}{4n^2}.$$
    Does the free square limit exist with the following asymptotic relation for the torus?
    $$\lim_{n\to\infty}\frac{a(n)}{2\exp(4sn^2)}=1.$$
    The free limit is already known to exist. The question concerns the exact factor $2$.

## Source or original work

    Dawid Ryłko proposed the leading factor. The Open Math Agents contributor qingzhumengxiao proved existence of the free entropy and agreement of the exponential growth rates. Deldor14 split the remaining doubling condition into two parts. On December 23 the finite count by sashaMSU was merged. The limiting estimate remains open.

## Definitions and assumptions

    The size parameter is a nonnegative integer. Count each set of edges once. Rotations and reflections do not identify tilings. On the board of side two the horizontal and vertical neighbours each have two connecting edges and the diagonal neighbour has four.
