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

## Source attribution

Authors: Glenn Bruda

Location: Section Four, subsection Four, second paragraph, first sentence, printed page nineteen

Glenn Bruda proposed computing the cardinality of the contributing index set and gave its definition and the containing-set upper bound. The explicit recurrence in the statement is introduced for this entry to specify an exact calculation of the requested cardinality. The supplied fixed materials contain no established formal proof of this recurrence.

Previous manuscript commit: `24f506b85a6935e945731f8b9224568dcb9af2d5`

## 中文题面

二进制模式词 \(p\) 在二进制宿主词 \(w\) 中的一次出现，是指在 \(w\) 中严格递增地选取一组位置，使其上的字母依次组成 \(p\)。将非空模式词写成极大游程分解 \(p=x_1^{u_1}\cdots x_r^{u_r}\)，其中 \(r\ge1\)，每个 \(u_i\ge1\)，且游程的二进制位交替。删除 \(w\) 的可忽略边界游程，即二进制位不同于 \(p\) 首位的首游程和二进制位不同于 \(p\) 末位的末游程。同一个游程若符合两项删除条件，只删除一次。将所得宿主词记为 \(w'\)，其 \(R'\) 个游程的正长度依次为 \(v_1',\ldots,v_{R'}'\)。

令 \(\mathcal C_{r,\mathrm{odd}}^{\le R'}\) 为所有分量均为正奇数且满足 \(\sum_{i=1}^{r}c_i\le R'\) 的元组 \(C=(c_1,\ldots,c_r)\) 构成的集合。置 \(s_0=0\) 及 \(s_i=\sum_{h=1}^{i}c_h\)。Bruda 的计数公式中的游程索引集合为
\[
A_i(C)=\{j\in\mathbb Z:s_{i-1}<j\le s_i,\ j\equiv i\pmod 2\}.
\]
有贡献的元组构成集合
\[
S_{p,w}=\left\{C\in\mathcal C_{r,\mathrm{odd}}^{\le R'}:
\sum_{j\in A_i(C)}v_j'\ge u_i,\ 1\le i\le r\right\}.
\]
这些元组恰好对应 Bruda 子序列计数公式中二项式系数差的乘积为正的项。论文已证上界 \(|S_{p,w}|\le|\mathcal C_{r,\mathrm{odd}}^{\le R'}|\)。当 \(R'\ge r\) 时，右端集合的基数为 \(\binom{\lfloor(R'-r)/2\rfloor+r}{r}\)，其余情形的基数为零。

**问题。** 对所有上述二进制模式词与宿主词求出 \(|S_{p,w}|\)。这是 Bruda 关于改进上界的未来研究小节第二段中提出的问题。为将其中精确求值的分支落实为确定的数学命题，本题给出如下直接使用游程长度的候选求值公式。

对 \(0\le a\le b\le R'\) 定义
\[
W(a,b)=\sum_{\substack{a<j\le b\\j\equiv a+1\pmod 2}}v_j'.
\]
置 \(D_0(0)=1\)，并对 \(1\le b\le R'\) 置 \(D_0(b)=0\)。对 \(1\le i\le r\) 及 \(0\le b\le R'\)，递推定义
\[
D_i(b)=\sum_{\substack{0\le a<b\\b-a\equiv 1\pmod 2\\W(a,b)\ge u_i}}D_{i-1}(a).
\]
证明对所有上述模式词与宿主词成立的精确计数公式
\[
\boxed{|S_{p,w}|=\sum_{b=0}^{R'}D_r(b)}.
\]
这一计算只依赖各游程的长度和对齐后的游程索引。本递推由本题引入，用以精确表达原作者提出的基数计算问题。
