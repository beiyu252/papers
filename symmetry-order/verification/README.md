# 称序守恒定律的机器验证

本目录对应[第一版论文](https://github.com/beiyu252/papers/commit/1423d65a78c8a25e9d61aac1372bbfe6c42c4f26)及其[在线正文](../paper.md)。统一入口是 [verify.py](verify.py)。[SymmetryOrder.lean](formal/SymmetryOrder.lean) 给出可独立审查的形式证明。只执行 Python 不会启动 Lean，程序会在末尾打印实际执行的检查层次。

## 1　复算论文

从仓库根目录进入本目录。在独立的 Python 环境中安装两个固定版本的依赖。测试使用 Python 3.12，程序使用 Python 3.10 及以上版本的语法。

```sh
cd symmetry-order/verification
python -m pip install -r requirements.txt
python verify.py --check-files
```

默认的 `python verify.py` 也可在不附带论文文件的情况下执行。加上 `--check-files` 会先在论文目录内逐一核对 [SHA-256 清单](paper.sha256) 中的 8 个文件，再从 Markdown 附录读出 9 个印刷数值，与重新积分的结果比较。校验清单采用 LF 换行。运行不需要网络，安装依赖时可能需要网络。

| 核对对象 | 检验方法 |
| --- | --- |
| 式（1）至（10） | 群平均与尺度响应、符号导数、主序分部求和、两个有理恒等式和给定输入的通道反例 |
| 式（11）至（16）及（32）相关步骤 | 具体复 Kraus 矩阵的交换子与 Gram 矩阵、非幺正误差族的两个解析极限、极化恒等式 |
| 式（17）至（23）、（29）至（31） | 由含时钟速的度规构造联络、曲率和爱因斯坦张量，计算局部自旋、双向潮汐探针、闭合空间约束场和计数差异 |
| 式（24）至（28） | 三种积分核的常数、阈值不等式的代数余项、反例剖面的导数与渐近量 |
| 附录 A | 用两套网格复算有限星团的质量估计，用两种变量代换积分非紧星团尾部，对误差族作精确极限运算 |

数值计算采用 42 位十进制工作精度。两个有限星团网格的比较阈值为绝对误差 $10^{-18}$，反例全尺度积分的比较阈值为 $10^{-24}$。附录保留十位小数，逐项允许半个末位单位的差。数值一致性没有给出严格的积分误差包络。

## 2　运行 Lean 证明

安装 [elan](https://github.com/leanprover/elan) 与 Git，使 `lake` 可执行。在本目录继续运行以下命令。首次准备会下载工具链、数学库与编译缓存，需预留数 GB 磁盘空间。项目使用 Lean 4.24.0，Mathlib 的提交与所有依赖固定在 [lake-manifest.json](formal/lake-manifest.json)。

```sh
cd formal
lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Convex.Birkhoff Mathlib.Algebra.Order.Rearrangement Mathlib.Analysis.InnerProductSpace.Basic Mathlib.LinearAlgebra.Matrix.PosDef Mathlib.LinearAlgebra.Matrix.SemiringInverse Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.SpecialFunctions.Log.Deriv Mathlib.Tactic.Linarith Mathlib.Tactic.Positivity Mathlib.Tactic.Ring Mathlib.Tactic.FieldSimp Mathlib.Tactic.NoncommRing Mathlib.Tactic.LinearCombination
cd ..
python verify.py --check-files --lean
```

若缓存服务缺少所需模块，可在 `formal` 下运行 `lake build` 从源码构建。只检查形式证明时，在 `formal` 下运行 `lake env lean -DwarningAsError=true SymmetryOrder.lean` 即可。本版测试采用仓库所附的锁文件。

### Lean 覆盖的陈述

所有名称均在 `SymmetryOrder` 命名空间内。证明以实数或复数、任意有限维矩阵为对象。没有用固定阶数的数值样本代替全称量化。

| 正文 | Lean 声明 | 输入条件与结论 |
| --- | --- | --- |
| 第 2 节 | `split`、`conservation` | 在内积空间中，从正交性及两时刻信号范数相同推出分量总量相同 |
| 第 4 至 5 节 | `Probe.slope_bound`、`Probe.spectral_rigidity` | 在闭区间 $0\le c\le 4/3$ 上检验导数差界，用置换分解、重排不等式和罗尔定理证明谱相等的条件 |
| 定理 2 | `Kraus.three_response`、`Kraus.conjugation_response` | 对任意有限保迹 Kraus 族，由三个归一化探针的响应相等推出同一幺正共轭，并验证幺正共轭保持任意给定谱的响应 |
| 第 6 节 | `Probe.uniform_collision`、`Probe.pure_collision` | 分别在 $4/3<c<2$ 与 $c\ge2$ 证明读数相等的不同二元谱确实存在 |
| 第 12 至 17 节 | `Geometry.spin_mass`、`symmetric_majorant`、`falling_bound`、`profile_diverges` | 从轨道关系恢复质量，检查积分估计用的逐点不等式，证明式（28）无量纲质量趋于正无穷 |
| 第 14 至 15 节 | `Geometry.conserved_mass`、`Geometry.total_diverges` | 以正文的积分极限或阈值下界为前提，证明总曲线相同固定有限质量，或无界质量导致总读数系数发散 |
| 第 19 节 | `Geometry.all_standards`、`Geometry.sphere_separates` | 验证两种计数的凸组合在标准体上一致、在给定球面读数下可区分 |

`Kraus.Preserved` 使用输入和输出的幺正对角化作为谱的证据，要求两谱为概率向量且同序。对角化可分别按降序排列。`Monovary` 只规定排序相容，没有假设两谱相等或通道保单位。有限维完全正映射的 Kraus 表示定理和谱分解的存在性作为标准背景使用。第 5 节的定量常数和式（12）的完整钻石范数界由正文的解析证明给出。

### 输出与失败条件

[保存的实际运行记录](RESULTS.txt) 给出各组的检查数量、积分结果和公理依赖。第一版在启用 `--check-files --lean` 时通过了 30 组共 181 项精确标量余项检查、56 项条件检查和 21 项数值比较。其中 9 项比较直接对应附录的印刷数值。

任何非零符号余项、条件不成立、超过容差、文件不符或所请求的 Lean 检查失败都会返回非零退出码。脚本不依赖可由 `python -O` 关闭的断言。`--lean` 还审查 10 个声明的传递公理依赖，仅允许 `propext`、`Classical.choice` 和 `Quot.sound`。

程序不证明对任意宇宙存在唯一、有限、非零的总能量。它也不作物质模型的实验认证、稳定性分析或完整的时空几何形式化。论文中的假设与反例决定了结论的适用范围。
