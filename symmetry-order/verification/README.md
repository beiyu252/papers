# 称序守恒定律的机器验证

[中文正文](../paper.md) · [中文 PDF](../paper.pdf) · [英文正文](../paper.en.md) · [英文 PDF](../paper.en.pdf) · [证明对照](PROOFS.md) · [运行记录](RESULTS.txt) · [English guide](README.en.md)

本目录对应 2026 年 12 月 26 日中英文预印本第 2.1 版。两版均为 54 页。第 23 页是从称序守恒到引力能量守恒的推论，第 25 页给出稀疏采样与最优误差系数，第 37 至 40 页列出证明位置、核心 Lean 源码与重验结果。第 41 至 52 页按复查结果讨论交换测量、系统尺寸与真实膨胀。论文的行号链接固定在[证明版本 f26c67e8dea9](https://github.com/beiyu252/papers/commit/f26c67e8dea96700bee2aa0a6ff4f433d27abeaa)。历史版本见[第一版预印本](https://github.com/beiyu252/papers/tree/1423d65a78c8a25e9d61aac1372bbfe6c42c4f26/symmetry-order)和[第一批完整 Lean 证明](https://github.com/beiyu252/papers/tree/aa9e4b1cb4982b5a3d5333570e51bf24f15d5d26/symmetry-order/verification)。

**核心结论**　在论文第 12 节的球对称爱因斯坦星团中，称序总量逐尺度守恒，推出经独立标定的、包含引力结合效应的总能量守恒。推导允许总量为正无穷。实数存在、严格正性、标定的适用范围都须分别检验。论文中的反例排除了将这一结论无条件推广到所有静态孤立系统的推论。

## 先读引力证明

[度规总定理](formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L58) 从原始测量出发。[四种读数的相合性](formal/SymmetryOrder/Gravity/ConservationTheorem.lean#L90) 把式（24）、有限性判据和结合修正放在一个声明中。时刻可以取自任意有指定基准时刻的集合。两项证明都没有假设时间平移群。

1. **度规与场方程**　[输入](formal/SymmetryOrder/Gravity/EinsteinInput.lean) 包含正的引力常数、固有距离坐标、规则中心、非负密度、正向半径分支和 $q^2>2/3$，以及法向和径向两个爱因斯坦方程。这里 $q=dr/d\xi$。在这个分支上，约束给出 $Gm/r<1/6$。[度规求导](formal/SymmetryOrder/Gravity/MetricDerivatives.lean) 和[张量计算](formal/SymmetryOrder/Gravity/MetricCurvature.lean) 允许钟速依赖时间。
2. **三种独立定义**　[原坐标中的测量](formal/SymmetryOrder/Gravity/DirectReadings.lean) 从曲率构造两条读数曲线，从自旋或双向潮汐实验定义局部读数，从物质密度与几何权重定义引力能量。标准体的外轨道一致性、弱场惯性能量比及平直极限的连续性决定仪器刻度。采用沿增大半径取共同极限的延拓。没有使用正则哈密顿量、净引力通量或无穷远的光线散射。
3. **由称序守恒取极限**　令 $D_t(s)=D_{S,t}(s)+D_{O,t}(s)$。唯一的演化条件是每个正尺度上 $D_t(s)=D_{t_0}(s)$。若固定空间各方向的长度，在固有距离坐标中固定 $r^2$ 就足够。[空间固定推论](formal/SymmetryOrder/Gravity/GravitationalEnergy.lean#L35) 提供这个条件。另一个[较弱条件](formal/SymmetryOrder/Gravity/ConservedSignal.lean) 只要求足够大的尺度上原始信号的平方范数积分相等。
4. **实数判据与结合修正**　先分别证明有限和无界质量两种极限，再用极限唯一性比较时刻。无需交换时间导数和无穷极限。只有在两项均已证明有限后才转成实数做减法。

取光速为 1，记 $M$ 为全部合格局部仪器的共同极限。Lean 所检验的恢复公式及实数形式为

$$
M=\lim_{s\to\infty}\frac{3sD_t(s)}{2\sqrt{2}\,\pi^2 G}
=\int_\Sigma q\epsilon\,dV_h ,
\qquad
M<\infty \ \Longrightarrow\
M=\int_\Sigma\epsilon\,dV_h-\int_\Sigma(1-q)\epsilon\,dV_h .
$$

| 要检验的量 | 已证条件 |
| --- | --- |
| 扩充非负实数读数 | 每时刻均存在，曲线之和守恒使其相等 |
| 唯一有限实数读数 | 当且仅当基准时刻的 $sD_{t_0}(s)$ 在充分大的尺度有界 |
| 严格正性 | 在上述有限性条件下，当且仅当任取一个指定的 $s_*>0$ 有 $D_{t_0}(s_*)\ne0$，也等价于某处密度为正 |

### 稀疏尺度和误差

新增的[采样定理](formal/SymmetryOrder/Gravity/SampledScales.lean#L98)允许任意尺度序列 $s_n\to\infty$。记 $X_t(n)=s_n D_t(s_n)$。只要最终有 $X_t(n)\le X_0(n)+e_t(n)$ 和 $X_0(n)\le X_t(n)+e_t(n)$，其中非负误差 $e_t(n)\to0$，就可推出含引力能量相等。基准序列最终有有限上界等价于总能量有限。两条单向不等式在读数无穷时仍有意义。

在基准有界、误差界趋于有限 $\delta\ge0$ 时，两个实际仪器极限都存在，[相差至多](formal/SymmetryOrder/Gravity/SampledScales.lean#L78) $3\delta/(2\sqrt2\,\pi^2G)$。读数为 1 和 2 的两组 Plummer 度规在[等号例](formal/SymmetryOrder/Gravity/SampledScales.lean#L185)中达到该系数。若两个读数均有限，[放大后的曲线差的绝对值](formal/SymmetryOrder/Gravity/SampledScales.lean#L155)趋于读数差的绝对值除以恢复系数。故沿一列这样的尺度差趋零，等价于总能量相等。有限前缀本身无法检验这个极限条件。

### 怎样从一圈的实测角度得到读数

[陀螺总定理](formal/SymmetryOrder/Gravity/SpinLimit.lean#L90) 给出只用自旋实验的独立检验。沿圆轨道连续跟踪方位角和自旋角，保留跨过整圈的转数。在方位角累计到 $2π$ 时读取自旋相位 $β$，仪器的输入为 $r$ 和 $(β/(2π))^2$。定义里没有使用待求的转速比。真空区域仍可用前面的双向潮汐仪器。

- [从平行移动到相位](formal/SymmetryOrder/Gravity/Gyroscope.lean#L69) 用两个方向的自旋分量求相位导数，证明任意合格记录的一圈角度比。给定正的球内质量，还能反向构造完整记录。
- [沿轨道取样](formal/SymmetryOrder/Gravity/OrbitReadings.lean#L34) 只用固定空间和径向场方程，允许不同半径和固有时对应不同的取样时刻。若在中心用连续且归一的钟计时，[坐标时实现](formal/SymmetryOrder/Gravity/TimedOrbit.lean#L93) 另行证明钟速相等，再求出满足 $dt/dτ=γ/N$ 的严格递增时钟。这个附加步骤没有进入总能量恢复证明。
- [两组实际度规](formal/SymmetryOrder/Gravity/SpinExamples.lean#L25) 共用任意一台符合标准体条件的仪器。两组都有足够远的整圈读数。Plummer 星团的读数趋于 $a/(16G)$，式（28）星团的读数趋于正无穷。

### 哪些推广被反例排除

- [有限星团与无界星团](formal/SymmetryOrder/Gravity/MetricExamples.lean) 使用同一度规和仪器定义。前者读数为 $a/(16G)$，结合修正为正。后者在所有正尺度上有共同有限上界，两个对数尺度积分均严格正且有限，但 $sD(s)$ 仍发散。
- [三类限制](formal/SymmetryOrder/Gravity/EnergyObstructions.lean#L85) 同时给出完备非紧的正密度解、读数为零的平直真空、容许不同正实数延拓的闭合解。
- [闭合宇宙](formal/SymmetryOrder/Gravity/KillingEquation.lean#L110) 的空间是紧致无边界三球面。度规的空间系数固定。由四坐标的 Lie 导数公式推出三条必要的 Killing 方程，排除了处处类时的 $C^2$ Killing 场。在所有合格星团上给出相同结果的两种全曲线规则，在这个宇宙上给出不同的有限正值。星团中的唯一性只针对给定标定类及延拓方式。
- 负质量应力解、平移不变圆柱、尖层剖面和任何逐步扩大有限观测区域的程序所遇到的反例，分别见[对照表的第 17 至 20 节](PROOFS.md#非紧空间闭合宇宙和附录)。

## 附录 D 的新证明

- **一个观测量。** [交换实验](formal/SymmetryOrder/Quantum/Swap.lean#L67)对有限群幺正表示证明两次测量期望给出纯度和对称分量，差给出有序分量。[重建判据](formal/SymmetryOrder/Quantum/Swap.lean#L93)适用于任意两个映射，限定在实际取得的读数上。
- **不同制备。** 固定单位和牛顿常数，[稀疏尾部判据](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L92)决定两个有限读数是否按长度成比例。[相似星团](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L114)的两个对数积分均相等。[同时固定原探测长度](formal/SymmetryOrder/Gravity/ScaleLaw.lean#L64)会在正有限读数下强制伸缩比为一。
- **运动切片。** 从 $-N^2dt^2+X^2dx^2+Y^2f^2d\Omega^2$ 求[唯一联络](formal/SymmetryOrder/Gravity/Separated.lean#L129)和[场张量](formal/SymmetryOrder/Gravity/Separated.lean#L238)。前三个系数只依赖时间，$f$ 只依赖径向坐标。[恢复球质量](formal/SymmetryOrder/Gravity/LocalRecovery.lean#L80)所用的额外数据是两个符号、面积半径和角向膨胀率。用的是积分前的两个响应。
- **物理尺寸。** [径向端平衡](formal/SymmetryOrder/Gravity/LocalRecovery.lean#L88)先在有限球上积分，再取空间极限。在共用固有时间的模型中，[尺度判据](formal/SymmetryOrder/Gravity/DilationEnd.lean#L58)给出速度条件。邻近时刻的极限有限时，[两种零向量收缩](formal/SymmetryOrder/Gravity/DilationEnd.lean#L287)给出方向相反的界。[运动外层例子](formal/SymmetryOrder/Gravity/DilationExamples.lean#L113)检验哪些前提可以同时成立。
- **反例。** [扩张圆周的场与读数](formal/SymmetryOrder/Gravity/DynamicExamples.lean#L49)、[两项同时增长](formal/SymmetryOrder/Gravity/GrowingCircle.lean#L146)、[相同半径的两套闭合解](formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L24)、[平直辐射的零读数](formal/SymmetryOrder/Gravity/ExpandingExamples.lean#L110)分别检验输入假设。场方程证明在规则坐标片上进行。球面极点的光滑拼接、把时空取为整体孤立系统的解释与总能量的物理选择仍由读者评估。

## 量子部分

[算子总定理](formal/SymmetryOrder/Quantum/DensityTheorem.lean#L30) 从复希尔伯特空间上的正有界算子和一组基中的迹为 1 出发。证明给出紧性、正交本征基、非零谱的可数性、探针公式中正逆平方根的存在与唯一性及全尺度积分公式。零本征空间可以不可分。

[算符共轭群平均](formal/SymmetryOrder/Quantum/HaarSignal.lean#L69) 从原空间上的强连续幺正表示出发，用平方可和的列重建有界算子，证明 $X\mapsto U_g X U_g^\dagger$ 是希尔伯特–施密特空间上的等距作用。强连续性由有限列逼近得到。随后应用[定理 1](formal/SymmetryOrder/Quantum/Projection.lean) 的紧群平均，同时得到距离公式、谱和及演化下的守恒。

[定理 2 与定理 3](formal/SymmetryOrder/Quantum/Choi.lean) 的输入为同维有限量子通道。证明从完全正性构造 Kraus 表示，给出三输入判据及适用于一切有限辅助维数的钻石范数界。另有正交基变换下的等距扩张证明。对每个 $c>4/3$ 有通道反例。删去任一输入的反例、平方根与四次根阶的最优性和能量观测反例可在[量子证明索引](PROOFS.md#量子判据尺度约束与反例)查找。

量子态和经典空间曲率在文中给出两种实现。它们共享正交分解的思路。此处没有把幺正演化下的守恒当作经典引力场的动力学方程。

## 运行 Lean 检查

安装 Git 和 [elan](https://github.com/leanprover/elan)，使 `lake` 可运行。项目使用 [Lean 4.24.0](formal/lean-toolchain) 和 [Mathlib 的固定提交](https://github.com/leanprover-community/mathlib4/commit/f897ebcf72cd16f89ab4577d0c826cd14afaafc7)。[依赖清单](formal/lake-manifest.json) 固定其余依赖。请保留清单。首次下载工具链和数学库需要联网并预留数 GB 磁盘空间。后续构建可复用已准备的缓存。

**只检查形式证明**　在仓库根目录执行。这个入口仅使用 Python 标准库。`--fetch` 会先从导入列表选择所需的 Mathlib 缓存。已有依赖时可去掉该选项。

```sh
cd symmetry-order/verification
python check_lean.py --fetch
```

**同时检查论文文件、代数、数值和 Lean**　在同一目录中用 Python 3.10 或更高版本运行。保存的记录使用 Python 3.12。

```sh
python -m pip install -r requirements.txt
python verify.py --check-files --lean
```

**直接使用 Lean**　以下命令依次执行编译、内核重验与依赖审计、应用示例检查。Markdown 对照表及独立源码文件清单由 Python 入口额外检查。

```sh
cd formal
lake build SymmetryOrder
lake env lean -DwarningAsError=true --run Audit.lean
lake env lean -DwarningAsError=true ../Applications.lean
```

### 离线交互示例

下载 [explore.html](explore.html)，用浏览器打开，可切换中英文。四组示例分别展示量子比特的交换期望、附录 A.1 星团的有限尺度估计、D.7.2 的三种质量符号和 D.9 闭合宇宙的同半径切片。可先比较三个探测长度下的星团质量估计，再把星团尺寸加倍，观察同一个探测长度下的读数。

页面采用双精度和独立的对数半径辛普森积分。打开时按 10⁻¹⁰ 的绝对误差阈值核对附录 A.1 和四组特例，结果见“计算方法和适用条件”。这些数值演示单独运行，未计入形式化证明、主体 30 组复算或 30 项回归测试。

### 用九个例子检验正式证明的用法

[Applications.lean](Applications.lean) 从已构建的 `SymmetryOrder` 库导入定理。前三个例子共用同一个度规输入类型和同一种报告谓词。它们分别对应正文的第 15.3、15.5 和 17 节。

- [固定空间的正实数结论](Applications.lean#L24) 从各方向空间长度固定、基准时刻的放大读数在大尺度有界、一个正尺度读数非零出发。先推称序守恒，再证明存在唯一正实数，使各时刻仪器报告该数，两个积分有限，差等于该数，大尺度估计趋于该数。
- [稀疏判据的两个方向](Applications.lean#L44) 在有两个实数报告的条件下证明它们相等当且仅当放大的曲线差的绝对值沿指定的趋于无穷的尺度序列趋零。
- [不能省去尺度因子](Applications.lean#L60) 将式（28）代入全称命题。即使空间固定、处处正密度、称序守恒且未放大的信号全尺度一致有界，也不保证存在共同实数报告。
- [相似制备](Applications.lean#L76) 给定一次正实数报告，推得各制备的能量比例，并检验同时满足固定探测长度条件时的刚性。
- [两个相同半径的宇宙](Applications.lean#L88) 排除由半径与两条空间响应唯一重建指定球面的质量。
- [径向端守恒](Applications.lean#L103) 用两时刻的带符号局部读数检验累计边界项是否趋零。
- [有限性的速度判据](Applications.lean#L112) 给定初始实数极限，检验另一时刻的有限极限存在性，无需输入末态值。
- [伸缩真空](Applications.lean#L128) 在同一实例上检验单位尺度速度、两个零能量条件、正则球面零质量与爱因斯坦张量为零。
- [增长的有限正质量](Applications.lean#L152) 在同一速度下构造质量增长的外层，核验径向条件失败、切向条件成立。

运行 `python check_lean.py` 或 `python verify.py --check-files --lean` 时，程序会另行编译这份文件，检查九项声明的名称及各自的 `#print axioms` 输出。它们不计入库的 177 个模块和 4,545 条重验声明。[运行记录](RESULTS.txt)单列九项结果。

### 内核和公理检查

[总入口](formal/SymmetryOrder.lean) 导入项目各分支。[检查程序](check_lean.py) 把实际的 Lean 导入图与整个 `formal/SymmetryOrder/` 源码清单比对，拒绝漏导入。项目启用警告即错误。程序遇到失败会以非零状态退出。

[重验器](formal/Audit.lean) 将项目 `.olean` 作为数据读入，在只导入外部依赖的环境中调用 `Lean.Environment.replay`。它要求每条项目声明都通过 Lean 内核，并在重验后检查其存在。这个步骤复用了 Lean 自身的内核和锁定版本的数学库。它不构成另一套独立内核或对上游数学库的重新证明。

- 拒绝项目自加公理、`unsafe` 及 `partial` 声明。遍历全部证明及定义的传递公理依赖，只允许 `propext`、`Classical.choice` 与 `Quot.sound`。任何 `sorryAx` 都会导致失败。
- Lean 有时在不同导入分支生成同名辅助引理。只接受类型、证明项等整条定理记录完全相同的情况。若上游已存在同一条记录，仍将本地证明用新名字送入内核。
- 从 41 个主要声明的类型和证明项遍历项目依赖，核对 332 条依赖路径，另做 38 组排除检查。例如，守恒条件不能引用总能量、局部仪器的共同极限或尾部有界条件。度规总定理不能引用从空间固定出发的证明。陀螺记录的定义不能调用已算出的自旋转速比或能量恢复公式。这样可以发现证明改动引入的特定依赖。审查概念定义和物理假设仍需阅读原文及声明的类型。另查径向界和切向界不相互调用，并检查显式实例的证明不调用任一符号界。
- 本版共 177 个项目模块，重验 4,545 条声明，其中 3,474 个定理常量包含编译器生成的辅助引理。对照表有 173 项、562 个不同的证明引用。每个链接都核对所属模块、声明名称与源文件行号。该数量不表示论文中有数千个独立定理。
- [双语核对](editions.py)要求[中文索引](PROOFS.md)与[英文索引](PROOFS.en.md)逐行给出相同的证明引用。两版的 1,017 处行内公式和 140 处独立排版公式按原始数学源码比对。正文共 180 处引用，定位到 165 个不同的 Lean 源码位置。四段 Lean 代码按行同原文件核对，附录 C 的统计表还要与实时计数一致。检查公式和链接有助于发现转录差异，译文语义仍需审阅。第 49 页表格还逐项核对质量与两个方向的收缩符号。

### 追查引力证明

在 `verification` 目录中可以打印重验后的实际依赖路径。也可直接查看[完整记录](PATHS.txt)、[度规总定理](PATHS.txt#L136)、[陀螺实验](PATHS.txt#L82)和[稀疏采样](PATHS.txt#L53)。默认显示度规总定理的 20 条路径。整圈陀螺实验和从曲率信号恢复质量各有 18 条路径，可按声明名选取。用 `--trace all` 查看全部路径。

附录 D 的路径记录可直达[尺寸判据](PATHS.txt#L313)、[径向端平衡](PATHS.txt#L366)、[伸缩速度](PATHS.txt#L387)、[相反的符号界](PATHS.txt#L392)、[显式剖面](PATHS.txt#L410)、[真空](PATHS.txt#L425)、[同半径比较](PATHS.txt#L441)和[平直辐射](PATHS.txt#L457)。

```sh
python check_lean.py --trace
python check_lean.py --trace Radial.EinsteinInput.gyroscope_energy
python check_lean.py --trace Radial.Operational.from_signal
python check_lean.py --trace Radial.EinsteinInput.sampled_energy
```

每条路径从主声明出发，箭头指向它引用的项目声明。重验器按广度优先查找一条最短路径并逐边核实。中间节点可以是定义或自动生成的辅助引理。路径说明形式依赖，完整的论证和量词请读相应源码。

### 反向测试

在 `verification` 目录运行 `python -m unittest`，执行 27 项快速测试，另有 3 项需使用 Lean。可以检出遗漏条目、错行、缺失模块、异常公理、公式改动、印刷代码差异、表格数值或统计错误。完成构建后，在 `formal` 目录运行以下命令以执行全部 30 项测试。

```sh
lake env python ../test_check_lean.py --kernel
```

[测试程序](test_check_lean.py) 在临时目录中分别编译含伪造公理、不安全定义或未完成证明的测试文件，要求原重验器按预期原因拒绝。测试文件不会写入正式证明目录。[测试记录](TESTS.txt)列出每项结果。

## 复算代数和附录

`python verify.py` 默认运行代数与数值复算。加 `--check-files` 会按[校验清单](paper.sha256)核对两版各三种格式及六幅共用图，共 12 个文件，读取两版附录的九个印刷值，并校验双语公式、声明链接和源码摘录。重复数值只计一次。加 `--lean` 才会启动 Lean。已有依赖时，单独运行代数及数值部分无需网络。文本校验基于 LF 换行。

另有两项独立复算。程序每次在新进程中运行，核对分组编号和每组的标量数。加 `--check-files` 时还逐行比对记录与附录 C 的统计，按[图 6 的公式](size_plot.py)重新生成矢量图并核对字节。

| 核对对象 | 检验方法 |
| --- | --- |
| 式（1）至（10） | 群平均与尺度响应、符号导数、主序分部求和、两个有理恒等式和给定输入的通道反例 |
| 式（11）至（16）及（32）相关步骤 | 具体复 Kraus 矩阵的交换子与 Gram 矩阵、非幺正误差族的两个解析极限、极化恒等式 |
| 式（17）至（23）、（29）至（31） | 由含时钟速的度规构造联络、曲率和爱因斯坦张量，计算局部自旋、双向潮汐探针、闭合空间约束场和计数差异 |
| 式（24）至（28） | 三种积分核的常数、阈值不等式的代数余项、反例剖面的导数与渐近量 |
| 附录 A | 用两套网格复算有限星团的质量估计，用两种变量代换积分非紧星团尾部，对误差族作精确极限运算 |
| [原始目标](review_checks.py) | [11 组、90 项精确残差](REVIEW.txt)，包括量子交换、相似伸缩与三个具体度规 |
| [运动度规](moving_checks.py) | [9 组、80 项精确残差](MOVING.txt)，从一般对角度规复算 16 个混合场张量分量和压力功、能流、两种零向量收缩、伸缩外层实例与平直辐射等结果 |

数值计算采用 42 位十进制工作精度。两个有限星团网格的比较阈值为绝对误差 $10^{-18}$，反例全尺度积分的比较阈值为 $10^{-24}$。附录保留十位小数，逐项允许半个末位单位的差。数值一致性没有给出严格的积分误差包络。

[实际复算记录](RESULTS.txt) 中的 30 组检查含 181 项精确标量余项、56 项条件检查和 21 项数值比较。图形、印刷小数的舍入误差、实验标定是否适合现实仪器及物质模型的稳定性不在 Lean 证明范围内。广义相对论部分使用论文指定坐标图和正交标架的张量分量约定。场方程、测量规程、物质条件以及观测程序的局部性均以各自的明示数学假设为准。
