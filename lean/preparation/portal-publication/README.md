# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact cardinality of Bruda's contributing run-tuples

## Original statement

    An occurrence of a binary pattern word \(p\) in a binary host word \(w\) is a strictly increasing selection of positions in \(w\) spelling \(p\). Write a nonempty pattern as its maximal runs \(p=x_1^{u_1}\cdots x_r^{u_r}\), where \(r\ge1\), each \(u_i\ge1\), and the bits alternate. Delete the negligible boundary runs of \(w\): a first run with bit different from the first bit of \(p\) and a last run with bit different from the last bit of \(p\). If the same run is deleted twice, remove it only once. Denote the reduced host by \(w'\), with \(R'\) runs of positive lengths \(v_1',\ldots,v_{R'}'\).
    
    Let \(\mathcal C_{r,\mathrm{odd}}^{\le R'}\) be the set of tuples \(C=(c_1,\ldots,c_r)\) of positive odd integers with \(\sum_{i=1}^{r}c_i\le R'\). Put \(s_0=0\) and \(s_i=\sum_{h=1}^{i}c_h\). The run index sets in Bruda's formula are
    \[
    A_i(C)=\{j\in\mathbb Z:s_{i-1}<j\le s_i,\ j\equiv i\pmod 2\}.
    \]
    The set of contributing tuples is
    \[
    S_{p,w}=\left\{C\in\mathcal C_{r,\mathrm{odd}}^{\le R'}:
    \sum_{j\in A_i(C)}v_j'\ge u_i\text{ for every }1\le i\le r\right\}.
    \]
    These are exactly the tuples for which the corresponding product of differences of binomial coefficients in Bruda's subsequence count is positive. The paper proves the upper bound \(|S_{p,w}|\le|\mathcal C_{r,\mathrm{odd}}^{\le R'}|\), where the containing set has size \(\binom{\lfloor(R'-r)/2\rfloor+r}{r}\) if \(R'\ge r\) and size zero otherwise.
    
    **Problem.** Determine \(|S_{p,w}|\) for arbitrary such patterns and hosts, as requested in the second paragraph of Bruda's future research subsection on improving the bound. The exact-calculation branch of this question is made precise here by the following proposed evaluation formula, expressed directly in the run lengths.
    
    For \(0\le a\le b\le R'\) let
    \[
    W(a,b)=\sum_{\substack{a<j\le b\\j\equiv a+1\pmod 2}}v_j'.
    \]
    Set \(D_0(0)=1\), and \(D_0(b)=0\) for \(1\le b\le R'\). For \(1\le i\le r\) and \(0\le b\le R'\), define
    \[
    D_i(b)=\sum_{\substack{0\le a<b\\b-a\ \mathrm{odd}\\W(a,b)\ge u_i}}D_{i-1}(a).
    \]
    Prove the exact enumeration
    \[
    \boxed{|S_{p,w}|=\sum_{b=0}^{R'}D_r(b)}
    \]
    for all these binary patterns and hosts. This computation uses only the run lengths and the aligned run indices. The recurrence is supplied here to specify an exact mathematical target for the original cardinality question.

## Source or original work

    Glenn Bruda, Enumerating binary words restricted by subsequence frequency, arXiv:2607.02578v1, Section Four, subsection Four, second paragraph, first sentence, printed page nineteen. The set is defined in the proof of Theorem One dot Eight on printed page sixteen.

## Definitions and assumptions

    The pattern is nonempty and its number of runs satisfies \(r\ge1\). The host can have any finite length, with any number of runs, and need not contain the pattern. All existing run lengths are positive integers. Maximal runs in binary words have alternating bits. After the negligible boundary runs are removed, the host is either empty or its first and last bits match those of the pattern, so either \(R'=0\) or \(R'\equiv r\pmod 2\). Any positive run length data with this parity condition can be realized by aligned binary words. Empty sums are zero. No assumption that \(r\ge2\), \(R'\ge r\), or \(|S_{p,w}|>0\) is imposed.
