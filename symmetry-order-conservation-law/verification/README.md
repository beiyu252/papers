# 形式验证与复现 · Verification and reproduction

进入本目录中的 `formal/`。需要 [Lean 4.24.0](https://lean-lang.org/install/) 和 Lake。依赖的 mathlib 修订固定在 [f897ebcf](https://github.com/leanprover-community/mathlib4/commit/f897ebcf72cd16f89ab4577d0c826cd14afaafc7)。首次运行需联网取得依赖及缓存。无需改动仓库的其他论文。

From the `formal/` directory use Lean 4.24.0 and the bundled Lake. The dependency manifest pins mathlib. The first run needs network access for dependencies and cached artifacts. No other paper in the repository is needed.

```sh
lake exe cache get
lake build
lake env lean -DwarningAsError=true --run Audit.lean
```

[核验器](formal/Audit.lean)从编译后的项目中按模块提取声明，在仅导入外部依赖的环境里用 Lean 内核重放项目，检查所有传递公理和指定根定理。它拒绝项目自行引入的公理、未经重放的部分或不安全声明，以及标准三项以外的公理依赖。在 [重放记录](REPLAY.txt) 中，声明数包括定义和自动生成的辅助项。

The [audit](formal/Audit.lean) replays the compiled project declarations in a fresh kernel environment containing only external dependencies. It rejects project axioms, unsafe or partial declarations, missing roots and transitive axiom dependencies outside `propext`, `Classical.choice` and `Quot.sound`. Counts in the [replay log](REPLAY.txt) include definitions and compiler-generated auxiliary declarations.

第 1.1 版共 33 个模块，源码中有 247 条以 `theorem` 声明的命题。模块文件合计有 492 条记录。两个模块各自生成了等式引理 `SymmetryOrderLaw.reading.eq_1`。核验器检查两份的宇宙参数、类型和证明项都相同，按名称计一次，共 491 个不同声明。50 个指定结论供逐项查阅。

Version 1.1 contains 33 modules and 247 explicit theorem statements. Of 492 module entries, two are copies of the generated equation lemma `SymmetryOrderLaw.reading.eq_1`. The audit checks their universe parameters, types and proof terms for equality before counting the name once. It replays 491 distinct declarations, with 50 named conclusions listed separately.

## 直接核查主要结论 · Start with the main results

| 形式命题 | 输入和结论 · Assumptions and conclusions |
| --- | --- |
| [`law_from_full_rank`](formal/SymmetryOrderLaw/FullRank.lean) | 完整历史族、导数唯一、一张满秩态、非均匀满秩输入的近似最低重叠和平均配对，推出全部谱重数与称序和不变。Given the history hypotheses, one full-rank state, approximate minimum trials on the nonuniform full-rank states and moment matching, it proves preservation of every spectral multiplicity and of their information sum. |
| [`actual_spectral_branches`](formal/SymmetryOrderLaw/ActualBranches.lean) | 若实际域还闭合，则得到两条属于原有历史族的条件历史，忽略结果时还原整条原历史，并有导数等式。For a closed actual domain, the two actual histories reconstruct the original trajectory and its derivative. |
| [`drift_iff_spectrum`](formal/SymmetryOrderLaw/Equivalence.lean) | 对任意有限维可微厄米曲线，逐时刻冻结谱块的零漂移与等谱等价。Vanishing of all frozen spectral drifts at every instant is equivalent to isospectrality. |
| [`whole_counterexample`](formal/SymmetryOrderLaw/Whole.lean) | 任意非空有限辅助与固定整体换基下，实际域含全部符合整台方程的可微密度矩阵历史。存在满秩整态历史，其最高谱投影无确定条件输入，称序和严格上升。A full-rank history in the joint model lacks determinate branches for its top spectral projection and has a strict gain. The family contains all differentiable state histories obeying the joint equation. |
| [`correlated_bound`](formal/SymmetryOrderLaw/Evolution.lean) | 给出二时刻正性对任意相关整态的限制。Two positive states at a single offset suffice for the bound in Section 3.8. |
| [`positive_margin`](formal/SymmetryOrderLaw/Stability.lean) | 指定延迟的正号概率容许 0.02 误差，起点投影概率与两个端点的距离仍严格大于 1/300。An absolute probability error of at most 0.02 leaves both margins strictly larger than 1/300. |
| [`plane_counterexample`](formal/SymmetryOrderLaw/Plane.lean) | 同一组历史假设下，实椭圆模型有全程正定、非等谱、称序和严格增加的历史。The ellipse satisfies the same history assumptions and exhibits a full-rank trajectory with a strict increase. |
| [`minimum_not_approximable`](formal/SymmetryOrderLaw/Plane.lean) | 证明该模型不满足近似最低重叠，防止将充分条件误读为背景公理。This model fails the extra minimum condition even with arbitrary approximation. |

`HistoryData` 只涉及实时间曲线、密度矩阵切片、混合和起点导数唯一。`MinimumApprox` 要求每张非均匀正定输入和每个正误差都有一张实际准备，其重叠不超过最低本征值加上误差。两项信息按 `MomentMatch` 和 `Twirl.lean` 的谱公式解释。在共同支撑上应用定理，嵌回完整空间时添上固定零重数。若物理维数较大，熵亏损只增加一个不变的常数。

`HistoryData` specifies real-time histories, density matrix slices, mixing and a single derivative at equal states. `MinimumApprox` requires a response to each nonuniform positive definite trial and every positive tolerance with overlap at most the least eigenvalue plus that tolerance. Apply the result on the common support. Embedding it back adds fixed zero multiplicities and a constant to the entropy deficit. For the physical twirl use the moment identity in the physical dimension.

## 推导顺序 · Derivation order

- [Mixing](formal/SymmetryOrderLaw/Mixing.lean) 从历史凸混合和同态同导数导出共同实线性方程。The convex graph of velocities gives a common linear operator on the actual span.
- [StateSpace](formal/SymmetryOrderLaw/StateSpace.lean) 用希尔伯特–施密特范数界和闭性证明密度矩阵空间紧。The state space is compact by the Hilbert–Schmidt bound and closedness.
- [Histories](formal/SymmetryOrderLaw/Histories.lean) 用指数算子和常微分方程唯一性构造流。`law_from_histories` 对稠密试验集成立。The flow is derived by exponentiation and ODE uniqueness. Its off-domain extension need not preserve positivity.
- [FullRank](formal/SymmetryOrderLaw/FullRank.lean) 验证满秩试验稠密，并单独处理标量输入。Positive definite trials are dense, and scalar inputs are automatic.
- [ActualBranches](formal/SymmetryOrderLaw/ActualBranches.lean) 处理任意比较时刻。The positive branch at the chosen time is the normalized spectral block. A zero-weight outcome requires no canonical conditional interpretation.
- [Plane](formal/SymmetryOrderLaw/Plane.lean) 在整族实平面信号上检验与主定理相同的 `HistoryData`。It verifies the entire family of eligible planar signal histories, including the mixing rule and derivative uniqueness.

## 整台反例 · Joint counterexample

以下模块位于 `SymmetryOrderLaw.Device` 名字空间。The results below are in the `SymmetryOrderLaw.Device` namespace.

- [Wired](formal/SymmetryOrderLaw/Wired.lean) 和 [Device](formal/SymmetryOrderLaw/Device.lean) 处理任意有限维乘积、整体幺正换基、熵可加性、逻辑边缘和历史嵌入。Spectral moments give every multiplicity and the entropy of a wired product. The partial trace identity for the logical signal holds on correlated inputs.
- [Upper](formal/SymmetryOrderLaw/Upper.lean) 与 [Joint](formal/SymmetryOrderLaw/Joint.lean) 确定整台最高谱投影、导数及称序和增量。The top block is recovered from the affine projection formula. The increment is independent of the fixed auxiliary state, even when it has a kernel.
- [Delay](formal/SymmetryOrderLaw/Delay.lean) 与 [Evolution](formal/SymmetryOrderLaw/Evolution.lean) 从第 3.7 节的分块作用推导正延迟的精确必要条件。The full block action implies the required component equation on arbitrary inputs with positive states at both ends. The auxiliary unitary cancels under the partial trace.
- [Stability](formal/SymmetryOrderLaw/Stability.lean) 验证精确的符号等式、误差界和达到端点的完整历史。The tolerated error concerns a binary probability. The corresponding signed expectation has twice that tolerance.
- [Complete](formal/SymmetryOrderLaw/Complete.lean) 的 `complete_data` 在全部实际解上证明 `HistoryData`。[Whole](formal/SymmetryOrderLaw/Whole.lean) 的 `whole_counterexample` 合并整台结论。Every real offset must satisfy the given joint action. For the paper take the prescribed one-parameter clock unitaries. The proof allows any such individual unitaries and verifies that the full-rank trajectory follows all the offsets.

这里的参数包括固定接线幺正和每个时差对应的辅助幺正。将接线具体分解为写入、控制、传送、读取与复位操作，构造有限环和无限格点网络，仍由论文第 3.1 至 3.3 节说明。

The wiring unitary and the auxiliary unitaries at each offset are parameters. The actual gate sequence, program choices, readout, resetting and spatial assembly of the network in Sections 3.1–3.3 are mathematical arguments in the article.

## 紧凸集上的中间定理 · Compact intermediate theorem

[紧凸定理 `law_from_minimum`](formal/SymmetryOrderLaw/Recovery.lean) 从紧凸密度矩阵集、稠密试验、同一线性方程的完整历史和平均态幂迹配对推出全部谱重数相同及称序和相同。`LowTrials K D` 要求每个试验输入对任意数学态的重叠都可由某张集内态达到或改进，等价于最低本征值可在紧集上达到。若取闭包，所恢复的分支属于闭包，精确可用性须另证。

The compact result `law_from_minimum` proves preservation of every eigenvalue multiplicity and of the sum. Its assumptions specify a compact convex set of density matrices, dense trials, complete histories with the same linear equation and trace moment matching for the averages. For each trial the overlap with any mathematical state must be matched or improved by some state in the compact set. If the set is a closure, the recovered branches are in the closure.

The [opposite witness](formal/SymmetryOrderLaw/Witness.lean) proves `minimum_unavailable` and `strict_twirl_gain` for the two-dimensional signal. Both statements use actual matrices. 反例使用两项幺正共轭的等权平均，并严格证明称序和上升。

## 阅读顺序 · Reading order

- [Branches](formal/SymmetryOrderLaw/Branches.lean) 与 [Mechanism](formal/SymmetryOrderLaw/Mechanism.lean) 从双侧确定结果和单侧比较推到零导数，并给出同一生成元下的充分条件。Two-sided extremality, a one-sided comparison, and a sufficient common-generator hypothesis.
- [Spectral](formal/SymmetryOrderLaw/Spectral.lean)、[Moments](formal/SymmetryOrderLaw/Moments.lean) 和 [Conservation](formal/SymmetryOrderLaw/Conservation.lean) 对任意有限维复厄米矩阵证明整态等谱与熵不变。Hermitian spectral blocks, finite interpolation, multiplicities and entropy.
- [Twirl](formal/SymmetryOrderLaw/Twirl.lean) 通过幂迹配对验证群平均分解。给出有限加权平均的充分条件。紧群积分的解释见论文。Trace pairing, the information identity and a sufficient finite weighted twirl. The article treats Haar integration.
- [Minimum](formal/SymmetryOrderLaw/Minimum.lean) 验证实内积空间中紧凸集的最低面恢复。[Refinement](formal/SymmetryOrderLaw/Refinement.lean) 验证正交细分的询问上界和终止性。矩阵询问的构造见正文。Compact exposed-face recovery and rank accounting. The matrix realization of each refinement step is justified in the article.
- [Density](formal/SymmetryOrderLaw/Density.lean)、[Lowest](formal/SymmetryOrderLaw/Lowest.lean) 和 [Recovery](formal/SymmetryOrderLaw/Recovery.lean) 将紧凸引理用于复密度矩阵，逐层提升已知谱块，恢复各规范分支并完成条件守恒证明。Hilbert–Schmidt embedding, spectral induction by lifting lower blocks, binary reconstruction and conservation.
- [Ellipse](formal/SymmetryOrderLaw/Ellipse.lean) 和 [Qubit](formal/SymmetryOrderLaw/Qubit.lean) 验证反例的解析信号、正定性、固定投影的导数及严格熵降。Analytic signal, positive definiteness, nonzero fixed-projection derivative and strict entropy loss.

- [Equivalence](formal/SymmetryOrderLaw/Equivalence.lean) 在任意有限维可微厄米轨道上证明逐时刻零谱漂移与重数不变等价。An all-time equivalence for differentiable Hermitian paths, including degenerate blocks.
- [Approximation](formal/SymmetryOrderLaw/Approximation.lean) 的 `law_from_approximation` 允许原始稠密试验只在任意误差内达到重叠下确界。It obtains the compact trial property on the closure and transfers the continuous flow to it. All matrices in this file are finite dimensional.
- [Rigidity](formal/SymmetryOrderLaw/Rigidity.lean) 验证定理 18 最后一步的实代数论证。The final logarithmic pairing is checked. The analytic continuation and the derivation of the period constraints are in the paper.

内核证明有前提。局域装置组装、实际干预的物理范围、有限与无限嵌入和实验解释需要阅读正文。核验通过没有把四项物理要求变成普遍守恒的证明。

The proofs have hypotheses. The device construction, interpretation of physical interventions and finite–infinite embeddings require the article. Kernel acceptance does not imply unconditional conservation from the four physical requirements.

## 计算检验 · Computational tests

在 `verification/` 运行。需要 Python 3.10 或以上和 NumPy 1.24 或以上。已在 Python 3.12.16 与 NumPy 2.6.0 上复验。测试不访问网络，不写文件。

From `verification/`, use Python 3.10+ and NumPy 1.24+. Tested with Python 3.12.16 and NumPy 2.6.0. These two programs run offline and do not write to disk.

```sh
python -B -W error experiments.py
python -B -W error exact.py
```

- [experiments.py](experiments.py) 执行 21 组检验。内容包括最低谱层的询问次数、信号和时钟、共同等待、局域跃迁、六个方向、两张实配对、相关副本和含纠缠的单延迟输入。第 21 项只检验两时刻正性，不假定纠缠样例有完整前史。固定随机种子 271228。浮点检验使用显式容差。Test 21 compares the block law with the tensor action and includes an entangled two-time input. Positivity at these two times does not assert a complete history for that input. These checks illustrate the formulas and test the examples at stated tolerances. They cannot replace a general proof.
- [exact.py](exact.py) 实现推论 7。将厄米矩阵实化为两倍维数，用整数与有理数精确计算谱矩的导数多项式。输入为一组厄米系数矩阵、生成元及可选的起始坐标。程序不判断全实轴上轨道是否为密度矩阵。It works in rational coordinates and returns the first nonzero derivative in order of moment and derivative degree, or `None` on success. Completeness of each trajectory is an independent hypothesis. The ellipse uses its phase angle as time. 此程序也核查定理 20 的两种次序检验，穷举长度 4 至 9 的 46,230 个循环次序。It also verifies both ordering tests from Theorem 20 on all 46,230 cyclic orders of lengths four through nine.
- [RESULTS.txt](RESULTS.txt) 为两项程序的逐行预期输出。Expected output, including the fifth moment of the correlated pair.
- [figures.py](figures.py) 用 Python 标准库重新生成三幅 SVG。运行它会改写本论文目录的 `figures/` 中的三幅图。This separate script regenerates the three SVG files in place using the Python standard library.

## 整体核查 · Package checks

从本目录运行 `python -B check.py` 即可核对文件哈希、两版目录与独立公式块、计算输出、模块清单。首次使用 Lean 先在 `formal/` 取得缓存。PDF 检查另需 PyMuPDF。完整命令如下。

From this directory run `python -B check.py` for hashes, bilingual section and displayed-equation agreement, computational output and module inventory. For a full independent check after populating the Lean cache, install PyMuPDF as well and run

~~~sh
python -B check.py --pdf --lean
~~~

PDF 检查比较页码、书签、页边距以及链接目标。仅指定 `--lean` 也可以重放内核。选择 `--pdf` 或基础检查不会替代 Lean。

The PDF check compares page numbers, outlines, margins and link targets. Use `--lean` to build and replay the proofs. A source inventory or the PDF check alone does not run the Lean kernel.

[SHA256SUMS](../SHA256SUMS) 覆盖本论文的文件，清单自身除外。为兼容 Git 自动换行转换，检查器把文本的 CRLF 还原为 LF。PDF 使用原始字节。The manifest hashes the files of this paper except itself. Text uses LF normalization for Git checkouts. The two PDF digests use raw bytes.
