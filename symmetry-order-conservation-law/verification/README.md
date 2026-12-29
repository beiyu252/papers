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

## 从最低层直接到守恒 · From the minimum to the law

[主定理 `law_from_minimum`](formal/SymmetryOrderLaw/Recovery.lean) 从紧凸密度矩阵集、稠密试验、同一线性方程的完整历史和平均态幂迹配对推出全部谱重数相同及称序和相同。`LowTrials K D` 要求每个试验输入对任意数学态的重叠都可由某张集内态达到或改进，等价于最低本征值可在紧集上达到。若取闭包，所恢复的分支属于闭包，精确可用性须另证。

The main result `law_from_minimum` proves preservation of every eigenvalue multiplicity and of the sum. Its assumptions specify a compact convex set of density matrices, dense trials, complete histories with the same linear equation and trace moment matching for the averages. For each trial the overlap with any mathematical state must be matched or improved by some state in the compact set. If the set is a closure the recovered branches are in the closure.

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
