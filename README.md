# Papers · 论文

## 称序守恒定律的量子判据与引力质量的尺度极限

*A three-state test for symmetry–order conservation and a scale limit for gravitational mass*

中文预印本，第 1 版，2026 年 12 月 24 日，共 25 页，含英文摘要。未经同行评议。

[阅读 PDF](symmetry-order/paper.pdf) · [浏览正文与公式](symmetry-order/paper.md) · [Typst 排版源文件](symmetry-order/paper.typ) · [矢量图](symmetry-order/figures/)

“称”表示给定对称操作平均后保留的结构，“序”表示与之正交的剩余结构。论文区分了分解恒等式、动力学守恒以及物理能量的独立标定。

| 阅读位置 | 内容 |
| --- | --- |
| 第 2 至 3 节 | 正交分解、守恒所需的等距条件与跨尺度约束 |
| 第 4 至 9 节 | 三个输入的标量判据、参数边界 $0\le c\le 4/3$、误差界与反例 |
| 第 10 至 16 节 | 局部仪器标定，以及在球对称爱因斯坦星团中由称序总量恢复质量的条件 |
| 第 17 至 21 节 | 非紧空间、闭合无边界宇宙、能量正性和唯一性的限制 |
| 附录 | 有限质量的数值估计、无界质量的有限信息读数与量子误差系数 |

**结论的范围**　文中没有预设时间平移对称性。所给反例表明，结构信息守恒本身不能保证每个空间固定的孤立系统都具有唯一、有限且严格为正的物理总能量。文中的量子通道和经典几何是两种独立的数学实现。

### 机器验证

[验证说明与覆盖范围](symmetry-order/verification/README.md) · [Python 入口](symmetry-order/verification/verify.py) · [Lean 形式证明](symmetry-order/verification/formal/SymmetryOrder.lean)

```sh
cd symmetry-order/verification
python -m pip install -r requirements.txt
python verify.py --check-files
```

以上命令复算代数、曲率和积分，核对论文文件与附录数值。依照[验证说明](symmetry-order/verification/README.md)准备 Lean 4.24.0 与 Mathlib 后，再运行 `python verify.py --check-files --lean` 可同时检查形式证明及公理依赖。

### 重新排版

在 `symmetry-order` 目录使用 Typst 0.15.2 运行以下命令，图形从同级的 `figures` 目录读取。

```sh
typst compile paper.typ rebuilt.pdf
```

排版使用 Libertinus Serif 和中文宋体、黑体。可安装 Noto Serif SC 与 Noto Sans SC。字体差异可能影响分页，仓库里的 PDF 是本版的固定排印稿。
