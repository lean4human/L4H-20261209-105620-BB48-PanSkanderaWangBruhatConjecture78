# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bruhat comparison for the Pan–Skandera–Wang bijection (Conjecture 7.8)

## Original statement

    For an integer $n\ge4$, set $t=\lfloor n/2\rfloor$. Let $A_n$ be the set of permutations $w\in S_n$ whose first $t$ entries permute $\{1,\ldots,t\}$ and whose remaining entries permute $\{t+1,\ldots,n\}$. Let $B_n$ consist of the permutations $u\in S_n$ for which $u_i$ and $i$ have the same parity. Take $f_n:A_n\to B_n$ to be the map defined by Algorithm 7.5. Prove that for every $n\ge4$ and every $w\in A_n$, $w\le f_n(w)$ in the strong Bruhat order.

## Source or original work

    Sihong Pan, Mark Skandera and Jiayuan Wang, Permanental Inequalities and Unit Interval Orders, EPTCS 445 (2026), pp. 139–147, DOI 10.4204/EPTCS.445.17, arXiv:2606.13162v1. arXiv:2606.13162v1, §7, Conjecture 7.8, printed p. 146 (PDF p. 8). Algorithm 7.5 and (7.7) are on the same page. See (7.3)–(7.6), pp. 144–145, for the domain, codomain and auxiliary maps.

## Definitions and assumptions

    Positions and values are numbered from $1$. The four base values of $f_4$ are $1234\mapsto1234$, $1243\mapsto1432$, $2134\mapsto3214$, and $2143\mapsto3412$.
    
    At size $n>4$, write $r$ for the position of $n$ in $w$, and let $a$ be the word obtained by deleting $n$. The operator $\operatorname{inss}_s$ inserts the new maximum in position $s$ and swaps successive pairs in the suffix of old entries after it. For odd $n$ with $n-1=2k$, the algorithm sets $f_n(w)=\operatorname{inss}_{2(r-k)-1}(f_{n-1}(a))$. For even $n$ with $n-1=2k+1$, it sets $f_n(w)=\operatorname{inss}_{2(r-k-1)}((f_{n-1}(a^{RU}))^{RU})$. Here $RU$ on words of size $m$ reverses the positions and replaces every value $v$ by $m+1-v$.
    
    Equivalently, for each $1\le p,q\le n$, the first $p$ entries of $w$ contain at most as many values at least $q$ as the first $p$ entries of $f_n(w)$.
