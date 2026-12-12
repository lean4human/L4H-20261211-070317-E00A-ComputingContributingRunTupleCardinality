# Exact cardinality of Bruda's contributing run-tuples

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Learn how Lean4Human verifies and credits proofs, and see who contributed the first accepted solutions. [Lean4Human Story](https://lean4human.org/en/story) · [Community Honors Leaderboard](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，也可以查看首证贡献者。[Lean4Human 的故事](https://lean4human.org/zh/story) · [社区荣誉榜](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[用户中心](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
