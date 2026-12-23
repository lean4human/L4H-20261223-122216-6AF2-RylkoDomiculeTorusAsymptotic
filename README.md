# Does the toroidal domicule count have leading factor two?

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Domicule tilings on even square tori and their asymptotic count

https://raw.githubusercontent.com/oeis/oeisdata/e5277e3ed4f00bb85f057accdfec21bb3509ec1c/seq/A401/A401670.seq

Paper 6b2b750c5291bc5a93a9394a / 5 / root

SHA-256: a82cf04755da14057822c6cc28471c05dc47ad9adfde505a8c101ce910f382b8

OEIS A401670, revision nine, lines five and six and the conjecture in the second formula on line ten. The entropy is specified by the linked sequence A401669.

%N A401670 Number of domicule tilings of a 2n X 2n toroidal grid.
%C A401670 For n > 1, a(n) is the number of perfect matchings of the strong product C_2n X C_2n, which is the king's graph on the 2n X 2n torus. For n = 1 the torus has multiple edges, and each of them counts as a separate piece, as in A335586.
%C A401670 Terms a(0)-a(6) agree between two transfer-matrix programs, one by rows in exact integers and one by cells modulo primes. Only the modular program computed a(7) and a(8). It checks them with one more prime than the Chinese remainder theorem needs.
%H A401670 Dawid Ryłko, <a href="https://dawidrylko.github.io/lattice-dimers/notes/domicules/tori.html">Domicules: tilings of tori</a>.
%F A401670 a(n) = trace(M_{2n}^(2n)), where M_w is the row transfer matrix of domicule tilings of the cylinder of circumference w (see PARI program).
%F A401670 Conjecture: a(n) ~ 2*exp(4*s*n^2), where s = A401669; log(a(8)/2)/256 - s = 4.5*10^-10.
