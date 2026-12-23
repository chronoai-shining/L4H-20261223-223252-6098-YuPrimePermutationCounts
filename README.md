# Counts through order twenty seven for permutations with prime tests on adjacent products

## Original statement

Let $a(n)$ count the permutations $(p_1,\ldots,p_n)$ of $1,\ldots,n$ such that
$$p_i p_{i+1}+1\ \text{is prime for every }1\le i<n.$$
Only consecutive entries are tested. Count a permutation and its reversal separately if they differ. Include the empty permutation when $n=0$.

The counts $a(0)$ through $a(27)$, in order across the rows, are

$1,1,2,2$

$8,4,40,40$

$56,88,1288,1040$

$18200,17600,158194,173100$

$2218366,817516$

$45303282,4998932$

$51800326,59441320$

$3931035158,1206962488$

$57085150898,25000385878$

$1011984855438,696555511396$

At $n=5$ the valid orders are $(5,2,1,4,3)$ and $(5,2,3,4,1)$ and their reversals. The four tests on the first order give $11,3,5,13$.

## Source or original work

Ethan Yu provided the counts through order twenty, the example and Java program. Alois P. Heinz added orders twenty one through twenty three and Andre Ruiz Loera added orders twenty four through twenty seven. James C. McMahon supplied the Mathematica program. Formal Conjectures verifies counts through order five.

## Definitions and assumptions

The first entry gives $a(0)$. The example at $n=5$ specifies every valid order.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Permutations with each adjacent product one less than a prime

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A397/A397619.seq

Paper 6b2bac1fca2843b0b399677b / 4 / root

SHA-256: 1195b86ea33071a52a089b0151da8a6ea8c845a71463c8d40f84faf02fcb52c9

Ethan Yu, OEIS A397619, revision twenty five, lines two through seven and thirty five through thirty eight, the table and the complete example of order five.

%S A397619 1,1,2,2,8,4,40,40,56,88,1288,1040,18200,17600,158194,173100,2218366,
%T A397619 817516,45303282,4998932,51800326,59441320,3931035158,1206962488,
%U A397619 57085150898,25000385878,1011984855438,696555511396
%N A397619 Number of permutations p of [n] such that p(i)*p(i+1) + 1 is prime for all 1 <= i <= n-1.
%C A397619 Since reversals are counted separately, a(n) is even for n>=2. No two odd numbers can be adjacent, as odd * odd + 1 is even and greater than 2. Therefore for odd n the permutation alternates parity. Conjecture: a(n)>0 for all n. Verified up to n = 27. For n>=2, a(n) > 0 implies a prime == 1 mod n, not exceeding n^2 - n + 1.
%e A397619 For n = 5, a(5) = 4. The valid permutations are (5,2,1,4,3) and (5,2,3,4,1) plus their reversals. For the permutation (5,2,1,4,3), the adjacent products plus one are 11,3,5, and 13, all prime.
