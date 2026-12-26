# 称序守恒、引力质量与空间尺度

*Symmetry–order conservation, gravitational mass and spatial scale*

第 3.0 版预印本，2026 年 12 月 26 日。中英文各 85 页，页码对应，未经同行评议。

Preprint 3.0, 26 December 2026. Two page-aligned editions of 85 pages each. Not peer reviewed.

| 版本 · Edition | 正文 · Article | 排版源文件 · Source | 复查 · Review | 证明索引 · Proofs | 复验指南 · Guide |
| --- | --- | --- | --- | --- | --- |
| 中文 | [PDF](paper.pdf) · [在线阅读](paper.md) | [Typst](paper.typ) | [原始问题](REVIEW.md) | [235 项](verification/PROOFS.md) | [中文说明](verification/README.md) |
| English | [PDF](paper.en.pdf) · [Read online](paper.en.md) | [Typst](paper.en.typ) | [Original questions](REVIEW.en.md) | [235 entries](verification/PROOFS.en.md) | [English guide](verification/README.en.md) |

[八组交互实验 · Eight interactive experiments](verification/explore.html)　下载后直接用浏览器打开，页面内可切换中英文。第 7 组可对调同一闭合宇宙的两次膨胀事件。Download and open locally in either language. The seventh experiment compares two expansions in one closed universe. No network is needed.

## 第 3.0 版的三个问题

**称与序能否用同一种量测量？**　第 37 至 42 页把一次制备的标签作为预测目标。称是对称读数能减少的均方损失，序是拟合对称读数之后仍能获得的预测增益。两次优化给出非负数，和等于不限制读数时的最优增益。对于可双向模拟的实验，这个和严格守恒。例子包括幺正演化、可逆的完整引力柯西数据和按经典记录选择的量子操作。仅有物理隔离不能保证选定的读数足以恢复完整记录。

**静态空间能否推出含引力的总能量守恒？**　第 48 页给出球对称爱因斯坦星团的完整推导。所有方向长度固定，使每个球上的实验可以双向模拟。将总增益逐点反解再积分为 $D_t(s)$。用局部轨道、自旋或曲率实验独立标定，结合场方程得到

$$
E_t=\int_{\Sigma_t}q_t\epsilon_t\,dV_t
=\frac{3}{2\sqrt{2}\,\pi^2G}\lim_{s\to\infty}sD_t(s).
$$

这里 $q_t$ 是面积半径对固有径向距离的导数，$\epsilon_t$ 是物质能量密度。逐尺度守恒固定右端。有限时左端等于物质固有能量减去引力结合能的大小。推导不预设时间平移对称性或能量守恒。对给定随动曲面也有霍金质量的静态结果。第 49、61 和 62 页说明，守恒、实数存在、严格正性和闭合宇宙的标定唯一性各有不同条件。

**非静态时，能量能否只由守恒信息和尺度确定？**　第 52 至 56 页给出含形变率、空间梯度或粒子能谱的关系。均匀无碰撞模型在 $a_t\ge a_r$ 时有 $(a_r/a_t)M_r\le M_t\le M_r$。第 57 至 60 页在同一个满足严格主能量条件的标量场解中选出两个事件。完整内禀几何相同，两次都在膨胀，赤道引力质量相差 $1/(256G)$，两半球总变差相差 $1/(128G)$。任意一组沿同一历史守恒的标签都无法单独补足运动信息。这个反例针对论文指定的质量及其齐次汇总规则。

## Three questions in version 3.0

**A common measure.** Pages 37–42 define two optimal improvements in squared prediction loss for a binary preparation label. Symmetric scores give the first. Residual prediction gives the second. Their sum equals the unrestricted gain and is conserved under two-way simulation. This covers unitary evolution, complete reversible gravitational Cauchy data and quantum operations controlled by classical records. Isolation alone does not certify access to a complete record.

**Static energy including gravity.** On the Einstein cluster branch, fixed directional lengths make local experiments equivalent. Decode their gains before integrating. Independent orbital, spin or curvature calibration and the field equations give the displayed identity on page 48. The factor $q_t$ is the proper radial derivative of areal radius and $\epsilon_t$ is matter energy density. Scale-wise conservation fixes the limit. A finite report includes gravitational binding. The proof assumes neither time translation symmetry nor energy conservation. A separate argument treats Hawking mass on fixed comoving surfaces. Pages 49 and 61–62 test the limitations of finiteness, strict positivity and unique calibration on a closed slice.

**Changing size.** Pages 52–56 derive relations using deformation rates, spatial gradients or particle spectra. A homogeneous collisionless model gives $(a_r/a_t)M_r\le M_t\le M_r$ during expansion. Pages 57–60 exhibit two expanding events with identical intrinsic geometry in a single scalar-field solution satisfying strict dominant energy. Their equatorial masses differ by $1/(256G)$ and their two-cap variations by $1/(128G)$. Even an arbitrary array of conserved labels cannot supply the missing motion data. This test covers the specified masses and homogeneous aggregations of their profiles.

## 从论文定位证明 · Reading paths

| 页 · Pages | 问题 · Topic | 源码 · Source | 依赖 · Paths |
| --- | --- | --- | --- |
| 6–11 | 原三态判据与稳定性 · Original three-state test and stability | [通道 · Channels](verification/formal/SymmetryOrder/Core.lean#L751) | [索引 · Index](verification/PROOFS.en.md) |
| 23–25 | 称序守恒到引力能量 · Gravitational implication | [`gravitational_energy`](verification/formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) | [20](verification/PATHS.txt#L348) |
| 37–42 | 预测分解、量子和引力演化 · Prediction and dynamics | [`decompose`](verification/formal/SymmetryOrder/Prediction/Risk.lean#L113) · [`quantum`](verification/formal/SymmetryOrder/Prediction/States.lean#L121) · [`histories`](verification/formal/SymmetryOrder/Prediction/Histories.lean#L22) | [量子 · Quantum](verification/PATHS.txt#L77) · [引力 · Gravity](verification/PATHS.txt#L85) |
| 43–45 | 固定参照量子判据 · Fixed-reference quantum test | [`criterion`](verification/formal/SymmetryOrder/Prediction/ThreeStates.lean#L28) | [路径 · Paths](verification/PATHS.txt#L97) |
| 48–49 | 静态引力能量、发散反例 · Static energy and divergence | [`fixed_prediction`](verification/formal/SymmetryOrder/Gravity/PredictionEnergy.lean#L124) · [`infinite_prediction`](verification/formal/SymmetryOrder/Gravity/PredictionExamples.lean#L40) | [22](verification/PATHS.txt#L114) |
| 50–53 | 非球形曲面与伸缩 · Surfaces and scale | [`family`](verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L35) · [`compare`](verification/formal/SymmetryOrder/Gravity/SurfaceScale.lean#L108) · [`moving_readout`](verification/formal/SymmetryOrder/Gravity/Deformation.lean#L94) | [曲面 · Surfaces](verification/PATHS.txt#L180) |
| 54–56 | 粒子记录到引力质量 · Particle records to gravitational mass | [`particles_to_gravity`](verification/formal/SymmetryOrder/Gravity/GasFromTracks.lean#L43) | [21](verification/PATHS.txt#L196) |
| 57–60 | 同一历史的反例 · Single-history obstruction | [`counterexample`](verification/formal/SymmetryOrder/Gravity/ObservedCycle.lean#L50) · [`error_bound`](verification/formal/SymmetryOrder/Gravity/Return.lean#L73) | [25](verification/PATHS.txt#L227) |
| 61–62 | 静态压力标定 · Pressure-sensitive calibration | [`static_choice`](verification/formal/SymmetryOrder/Gravity/TidalChoice.lean#L140) | [路径 · Paths](verification/PATHS.txt#L144) |
| 65–70 | 证明摘录与结果 · Extracts and audit | [16 项外部应用 · Applications](verification/Applications.lean) | [完整记录 · Full trace](verification/PATHS.txt) |
| 71–82 | 附录 D 的模型复查 · Models in Appendix D | [复查 · Review](REVIEW.md) · [English](REVIEW.en.md) | [复算 · Checks](verification/MOVING.txt) |

## Lean 与复验 · Reproduction

[Lean 4.24.0](verification/formal/) · [证明版本 · Proof revision](https://github.com/beiyu252/papers/commit/c2620f78620c17109688b3318fc2124f30cbd13f) · [运行记录 · Run log](verification/RESULTS.txt) · [预测复算 · Prediction](verification/PREDICTION.txt) · [回归测试 · Tests](verification/TESTS.txt) · [文件清单 · Checksums](verification/paper.sha256)

内核重验覆盖 208 个模块、5,354 条声明，其中 3,997 个定理常量含编译器生成的辅助引理。审计从 59 个入口核对 490 条证明路径及 58 组依赖排除条件。另有 16 项库外调用和 37 项回归测试。计数没有把物理假设当作已证明的事实。

Kernel replay covers 208 modules and 5,354 declarations. The 3,997 theorem constants include generated helpers. The audit checks 490 paths from 59 roots and 58 dependency exclusions. Sixteen outside applications and 37 regression tests run separately. Physical premises remain explicit.

安装 Git、elan 与 Python 3.10 或以上版本，在仓库根目录运行。首次运行需要下载工具链与锁定的依赖。

From the repository root with Git, elan and Python 3.10 or later, run the following. First use downloads the pinned dependencies.

```sh
cd symmetry-order/verification
python -m pip install -r requirements.txt
python check_lean.py --fetch
python verify.py --check-files --lean
python check_lean.py --trace Radial.EinsteinInput.fixed_prediction
python check_lean.py --trace Radial.ScalarCycle.counterexample
cd formal
lake env python ../test_check_lean.py --kernel
```

### 重新排版 · Typesetting

在 `symmetry-order` 目录使用 Typst 0.15.2 和[九幅共用矢量图](figures/)。保留原版 PDF 供校验。

From `symmetry-order` use Typst 0.15.2 and the [nine local SVGs](figures/). Fonts include Libertinus Serif, Segoe UI, Consolas, SimSun and Microsoft YaHei. Font substitution can change pagination. Keep the submitted PDFs for checksum verification.

```sh
typst compile paper.typ rebuilt.pdf
typst compile paper.en.typ rebuilt-en.pdf
```
