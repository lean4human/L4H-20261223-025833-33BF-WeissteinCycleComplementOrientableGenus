# The orientable genus of cycle complements from order eight, with an exception at ten

## Original statement

For $n\ge3$, let $G_n$ be the simple graph on the residues modulo $n$ where two distinct vertices are adjacent if and only if their difference is neither $1$ nor $-1$ modulo $n$. Thus $G_n$ is obtained by deleting a Hamiltonian cycle from $K_n$. Let $a(n)$ be the least genus of a closed connected orientable surface in which $G_n$ embeds without crossings. Put $B(n)=\left\lceil\frac{n^2-9n+12}{12}\right\rceil$.

Is $a(10)=3$, with $a(n)=B(n)$ for every integer $n\ge8$ other than $10$?

## Source or original work

Arthur White’s question in Dan Archdeacon’s collection gives the same ceiling with possible small exceptions. Eric W. Weisstein specified the range from eight and the exception at ten in July 2026. Gross and Alpert and later Timothy Sun treated the two triangular classes. In Open Math Agents, xor2k covers eight, ten and both triangular classes. AlbertYe2 gives twenty further orders. Together these include every order from eight through twenty-seven. The general case remains open in that project.

## Definitions and assumptions

Only simple undirected graphs are used. The order is the number of cycle vertices. Genus $0$ means an embedding in the sphere.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

The orientable genus of the complement of a cycle

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A394/A394083.seq

Paper 6b2b0a145291bc5a93a92f0e / 5 / root

SHA-256: f042691bb268732877a36dd2829cc50786b872960a84579e0eda15aa0e2b3990

OEIS A394083, revision 12, lines 3 through 6, the genus formula from order eight and the exception at ten

%N A394083 Genus of the n-cycle complement graph.
%C A394083 Euler lower bound gives a(n) >= Ceiling[(n^2 - 9 n + 12)/12].
%C A394083 a(n) equals this bound for n = 0 or 9 (mod 12).
%C A394083 It is conjectured that a(n) = ceiling((n^2 - 9*n + 12)/12) for all n >= 8 except a(10) = 3. - _Eric W. Weisstein_, Jul 25 2026
