# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counts through order twenty seven for permutations with prime tests on adjacent products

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
