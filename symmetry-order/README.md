# 称序守恒定律的量子判据与引力质量的尺度极限

*A three-state test for symmetry–order conservation and a scale limit for gravitational mass*

[原始目标复查](REVIEW.md) · [Review of the original questions](REVIEW.en.md) · [复查记录 · Checks](verification/REVIEW.txt) · [运动度规复算 · Moving metrics](verification/MOVING.txt)

第 2.1 版中英文预印本，2026 年 12 月 26 日。每种语言 54 页，未经同行评议。

Version 2.1, 26 December 2026. Two complete, page-aligned preprints of 54 pages each. Not peer reviewed.

| 版本 · Edition | 论文 · Article | 排版源文件 · Source | 证明索引 · Proofs | 复验指南 · Guide |
| --- | --- | --- | --- | --- |
| 中文 | [PDF](paper.pdf) · [在线阅读](paper.md) | [Typst](paper.typ) | [173 项对照](verification/PROOFS.md) | [中文说明](verification/README.md) |
| English | [PDF](paper.en.pdf) · [Read online](paper.en.md) | [Typst](paper.en.typ) | [173 entries](verification/PROOFS.en.md) | [English guide](verification/README.en.md) |

[四组离线交互示例 · Four offline experiments](verification/explore.html)　下载后用浏览器打开，可切换中英文。比较量子比特的两种制备、有限尺度的引力质量估计、伸缩外层与闭合宇宙。Download and open locally to compare qubit preparations, gravitational mass estimates, moving ends and closed slices. No network access is needed.

### 从称序守恒到含引力的能量守恒

“称”和“序”分别度量群平均后保留的结构与正交余项。在第 12 节的球对称爱因斯坦星团中，由局部实验、场方程和尺度极限，先在各时刻分别证明下式。$D_t(s)$ 是两条空间曲率响应之和，$q_t$ 是面积半径对固有距离的导数，$\epsilon_t$ 是局部物质能量密度。

$$
E_t=\int_{\Sigma_t}q_t\epsilon_t\,dV_t
=\frac{3}{2\sqrt{2}\,\pi^2G}\lim_{s\to\infty}sD_t(s).
$$

逐尺度守恒使右端与时刻无关。若基准时刻的 $sD_t(s)$ 在大尺度有界，仪器给出唯一有限实数，等于物质固有能量减去引力结合能的大小。此时一个指定正尺度的非零读数等价于能量严格为正。第 15.5 节把比较放宽到任意趋于无穷的尺度序列，并证明最优误差系数。

证明没有预设时间平移对称性。它依赖球对称、物质条件、独立标定与径向延拓规则。非紧正密度解、平直真空和闭合无边界宇宙分别说明，信息守恒本身不能保证普遍的有限性、严格正性或标定唯一性。量子与经典引力部分各有物理前提。

### From the conserved sum to gravitational energy

The two terms measure the component preserved by group averaging and its orthogonal remainder. In the spherical Einstein clusters of Section 12, local experiments, the field equations and a scale limit give the identity above at each time. Here $D_t(s)$ is the summed curvature response, $q_t$ is the derivative of areal radius with respect to proper distance and $\epsilon_t$ is the local matter energy density.

Conservation at every scale makes the right-hand side constant. A bounded scaled tail at the reference time is necessary and sufficient for a unique real instrument reading. It equals proper matter energy minus the magnitude of gravitational binding. One nonzero reading at a positive scale then tests strict positivity. Section 15.5 proves an optimal error bound for arbitrary sequences of scales tending to infinity.

No time-translation symmetry is assumed. The result depends on spherical geometry, matter conditions, calibration and a radial extension rule. A noncompact solution of positive density, flat vacuum and a closed universe without boundary show why finiteness, strict positivity and uniqueness do not follow universally. Quantum and classical gravitational results have separate physical premises.

### 原始问题在第 2.1 版中的答案 · Findings in version 2.1

| 问题 · Question | 结论 · Result |
| --- | --- |
| 一种物理量能否度量两项？ · A single observable? | [量子交换实验](verification/formal/SymmetryOrder/Quantum/Swap.lean#L67)用同一种观测量的两种制备给出纯度和对称分量。作差得到偏离指定对称性的强度。幺正演化保纯度。The same swap observable measures purity and the invariant contribution in different preparations. Their difference quantifies departure from the chosen symmetry. |
| 孤立是否足够？ · Does isolation suffice? | [紧致乘积空间](verification/formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146)中，圆周膨胀使两条几何响应及对数积分同时增长。On a compact product, growth of the circle increases both curvature readings and both logarithmic integrals. |
| 静态能量守恒能否普遍推出？ · Universal energy implication? | [第 23 页的推论](verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58)适用于已标定的球对称星团。信息恒定本身不决定闭合宇宙的唯一总量。The calibrated cluster theorem gives a conditional implication. A constant signal alone does not select a unique total in a closed universe. |
| 能量是否按尺寸变化？ · Does energy scale with size? | [相似制备](verification/formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92)有尺度尾部判据。[运动情形](verification/formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88)还涉及压力功和能流。A tail test compares preparations. On moving slices pressure and flux enter the mass balance. |

**同一系统整体伸缩时。** 选定面积半径趋于无穷的球对称端，以球质量极限为总量。取固有时间及固定空间剖面 $a(t)^2(dx^2+f(x)^2d\Omega^2)$，$f(x)\to\infty$。若初值 $E_0$ 有限，[第 46 页的判据](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L58)为

$$
\lim_{x\to\infty}m(t,x)=E_t
\ \Longleftrightarrow\
\left(\dot a(t)^2=\dot a(t_0)^2\ \land\ E_t=\frac{a(t)}{a(t_0)}E_0\right).
$$

若观测时刻附近的质量极限都有限，在该时刻的正则外层，[径向零能量条件](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L200)给出 $E\le0$，[切向条件](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L251)给出 $E\ge0$。二者同时成立时，[极限为零](verification/formal/SymmetryOrder/Gravity/DilationEnd.lean#L287)，尺度仍可改变。[同一膨胀速度的三种实例](verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113)见第 49 页。该结果使用共用固有时间与指定的球质量极限。[闭合宇宙比较](verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24)和[平直辐射解](verification/formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110)检验了仅用空间读数的限制。

**Uniform dilation of one system.** Fix a profile, a common proper time and an end where the areal radius diverges. Given a finite initial Misner–Sharp limit, the second limit is finite exactly when the squared scale speeds match. For finite limits near an observation time, the radial and tangential null inequalities on a regular exterior give $E\le0$ and $E\ge0$, respectively. Together they force a zero limit while allowing expansion. Page 49 gives [all three mass signs at the same speed](verification/formal/SymmetryOrder/Gravity/DilationExamples.lean#L113). A closed universe has no such end.

| 页码 · Pages | 核心内容 | Main results |
| --- | --- | --- |
| 3–12 | 群平均、三态判据、误差界与反例 | Group averaging, the three-state test, stability and counterexamples |
| 13–18 | 度规、结合修正、陀螺与独立标定 | Geometry, binding, gyroscope and instrument calibration |
| 19–22 | 有限与无界质量的尺度极限 | Scale limits for finite and unbounded mass |
| 23–25 | 守恒推论、整圈检验、稀疏尺度与最优常数 | Conservation, full turns and sharp bounds for sparse scales |
| 26–33 | 衰减、非紧反例、闭合宇宙与观测限制 | Decay, noncompact examples, a closed universe and limits of observation |
| 34–40 | 结论、数值复算、Lean 核心证明、重验结果 | Conclusions, numerical checks, Lean proofs and replay results |
| 41–42 | 交换测量、相似制备与尺寸比例 | Swap measurement and size proportionality |
| 43–45 | 运动切片、局部反演、压力与能流 | Moving slices, local recovery, pressure and flux |
| 46–49 | 整体伸缩、两种零能量条件与显式例子 | Dilation, two null directions and explicit examples |
| 50–52 | 紧致空间、相同读数与不同球质量 | Compact slices, identical readings and unequal sphere masses |
| 53–54 | 参考文献 | References |

### Lean 与复验 · Proofs and reproduction

[Lean 4.24.0](verification/formal/) · [证明版本 · Proof revision](https://github.com/beiyu252/papers/commit/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa) · [运行记录 · Run log](verification/RESULTS.txt) · [证明依赖 · Paths](verification/PATHS.txt) · [回归测试 · Tests](verification/TESTS.txt) · [校验清单 · Checksums](verification/paper.sha256)

- [度规总定理 · Main gravitational theorem](verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) · [极限唯一性 · Uniqueness of limits](verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68)
- [整圈自旋角 · Gyroscope](verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) · [稀疏采样 · Sampling](verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98) · [最优系数 · Sharpness](verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185)
- [三类反例 · Three obstructions](verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) · [群平均 · Operator averaging](verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) · [量子通道 · Quantum channels](verification/formal/SymmetryOrder/Quantum/Choi.lean)

[九个 Lean 调用示例 · Nine Lean applications](verification/Applications.lean) 单独检验第 15、17 节与附录 D 的定理。这些示例均从公开库导入，另查每项公理。The examples import the public library, apply results from Sections 15 and 17 and Appendix D, and print their axiom dependencies separately.

内核重验覆盖 177 个模块、4,545 条声明。3,474 个定理常量包括自动生成的辅助引理。依赖审计从 41 个主要声明出发，核对 332 条证明路径和 38 组排除条件。

Kernel replay covers 177 project modules and 4,545 declarations. The 3,474 theorem constants include generated helpers. The audit checks 332 dependency paths from 41 principal declarations and 38 sets of exclusions.

30 组主体复算含 181 项精确标量残差、56 项断言和 21 次数值比较。两项附录 D 复算另有 11 组、90 项和 9 组、80 项精确残差。The main suite has 30 groups, 181 exact residuals, 56 assertions and 21 numerical comparisons. Two Appendix D supplements report 11 groups with 90 exact residuals and 9 groups with 80.

安装 Git、[elan](https://github.com/leanprover/elan) 与 Python 3.10 或更高版本，从仓库根目录运行以下命令。首次运行需要下载依赖。

Install Git, [elan](https://github.com/leanprover/elan) and Python 3.10 or later. Start at the repository root. The first run downloads dependencies.

```sh
cd symmetry-order/verification
python check_lean.py --fetch
python -m pip install -r requirements.txt
python verify.py --check-files --lean
python check_lean.py --trace
```

仅复算论文文件、代数与附录数值，可在安装 Python 依赖后运行 `python verify.py --check-files`。全部 30 项回归测试在 `formal` 目录执行 `lake env python ../test_check_lean.py --kernel`。

For the paper files, algebra and numerical checks alone, run `python verify.py --check-files` after installing the Python dependencies. Run `lake env python ../test_check_lean.py --kernel` from `formal` for all 30 regression tests.

### 重新排版 · Typesetting

在 `symmetry-order` 目录下使用 Typst 0.15.2 和[六幅共用矢量图](figures/)。替代字体可能改变分页。复验文件哈希时请保留原版 PDF。

From `symmetry-order` use Typst 0.15.2 with the [six shared SVG figures](figures/). Fonts include Libertinus Serif, Segoe UI, Consolas, SimSun and Microsoft YaHei. The sources list alternative fonts, including Noto Serif SC and Noto Sans SC. Substitutions can change pagination. Keep the original PDFs for checksum verification.

```sh
typst compile paper.typ rebuilt.pdf
typst compile paper.en.typ rebuilt-en.pdf
```
