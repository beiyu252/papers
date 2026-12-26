# Papers · 论文

## 称序守恒定律的量子判据与引力质量的尺度极限

*A three-state test for symmetry–order conservation and a scale limit for gravitational mass*

第 2 版中英文预印本，2026 年 12 月 26 日。每种语言 42 页，未经同行评议。

Second edition, 26 December 2026. Two complete, page-aligned preprints of 42 pages each. Not peer reviewed.

| 版本 · Edition | 论文 · Article | 排版源文件 · Source | 证明索引 · Proofs | 复验指南 · Guide |
| --- | --- | --- | --- | --- |
| 中文 | [PDF](symmetry-order/paper.pdf) · [在线阅读](symmetry-order/paper.md) | [Typst](symmetry-order/paper.typ) | [131 项对照](symmetry-order/verification/PROOFS.md) | [中文说明](symmetry-order/verification/README.md) |
| English | [PDF](symmetry-order/paper.en.pdf) · [Read online](symmetry-order/paper.en.md) | [Typst](symmetry-order/paper.en.typ) | [131 entries](symmetry-order/verification/PROOFS.en.md) | [English guide](symmetry-order/verification/README.en.md) |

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

| 页码 · Pages | 核心内容 | Main results |
| --- | --- | --- |
| 3–12 | 群平均、三态判据、误差界与反例 | Group averaging, the three-state test, stability and counterexamples |
| 13–18 | 度规、结合修正、陀螺与独立标定 | Geometry, binding, gyroscope and instrument calibration |
| 19–22 | 有限与无界质量的尺度极限 | Scale limits for finite and unbounded mass |
| 23–25 | 守恒推论、整圈检验、稀疏尺度与最优常数 | Conservation, full turns and sharp bounds for sparse scales |
| 26–33 | 衰减、非紧反例、闭合宇宙与观测限制 | Decay, noncompact examples, a closed universe and limits of observation |
| 34–42 | 结论、数值复算、Lean 核心证明、复验结果和文献 | Conclusions, numerical checks, Lean proofs, replay results and references |

### Lean 与复验 · Proofs and reproduction

[Lean 4.24.0](symmetry-order/verification/formal/) · [证明版本 · Proof revision](https://github.com/beiyu252/papers/commit/5aaeb886364231d45235a37b12be15e029ee5751) · [运行记录 · Run log](symmetry-order/verification/RESULTS.txt) · [证明依赖 · Paths](symmetry-order/verification/PATHS.txt) · [回归测试 · Tests](symmetry-order/verification/TESTS.txt) · [校验清单 · Checksums](symmetry-order/verification/paper.sha256)

- [度规总定理 · Main gravitational theorem](symmetry-order/verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) · [极限唯一性 · Uniqueness of limits](symmetry-order/verification/formal/SymmetryOrder/Gravity/ConservedSignal.lean#L68)
- [整圈自旋角 · Gyroscope](symmetry-order/verification/formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) · [稀疏采样 · Sampling](symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L98) · [最优系数 · Sharpness](symmetry-order/verification/formal/SymmetryOrder/Gravity/SampledScales.lean#L185)
- [三类反例 · Three obstructions](symmetry-order/verification/formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) · [群平均 · Operator averaging](symmetry-order/verification/formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) · [量子通道 · Quantum channels](symmetry-order/verification/formal/SymmetryOrder/Quantum/Choi.lean)

内核重验覆盖 165 个模块、3,992 条声明。3,048 个定理常量包括自动生成的辅助引理。依赖审计从 23 个主要声明出发，核对 201 条证明路径和 20 组排除条件。

Kernel replay covers 165 project modules and 3,992 declarations. The 3,048 theorem constants include generated helpers. The audit checks 201 dependency paths from 23 principal declarations and 20 sets of exclusions.

安装 Git、[elan](https://github.com/leanprover/elan) 与 Python 3.10 或更高版本，从仓库根目录运行以下命令。首次运行需要下载依赖。

Install Git, [elan](https://github.com/leanprover/elan) and Python 3.10 or later. Start at the repository root. The first run downloads dependencies.

```sh
cd symmetry-order/verification
python check_lean.py --fetch
python -m pip install -r requirements.txt
python verify.py --check-files --lean
python check_lean.py --trace
```

仅复算论文文件、代数与附录数值，可在安装 Python 依赖后运行 `python verify.py --check-files`。全部 21 项回归测试在 `formal` 目录执行 `lake env python ../test_check_lean.py --kernel`。

For the paper files, algebra and numerical checks alone, run `python verify.py --check-files` after installing the Python dependencies. Run `lake env python ../test_check_lean.py --kernel` from `formal` for all 21 regression tests.

### 重新排版 · Typesetting

在 `symmetry-order` 目录下使用 Typst 0.15.2 和[五幅共用矢量图](symmetry-order/figures/)。替代字体可能改变分页。复验文件哈希时请保留原版 PDF。

From `symmetry-order` use Typst 0.15.2 with the [five shared SVG figures](symmetry-order/figures/). Fonts include Libertinus Serif, Segoe UI, Consolas, SimSun and Microsoft YaHei. The sources list alternative fonts, including Noto Serif SC and Noto Sans SC. Substitutions can change pagination. Keep the original PDFs for checksum verification.

```sh
typst compile paper.typ rebuilt.pdf
typst compile paper.en.typ rebuilt-en.pdf
```
