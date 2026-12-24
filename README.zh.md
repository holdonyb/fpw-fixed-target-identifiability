# 固定目标的几乎必然可辨识性

本仓库收录单平面波逆声散射中固定目标可辨识性的研究稿。

## 文件

- [中文论文 PDF](paper/fixed-target.zh.pdf)
- [中文 LaTeX 源稿](paper/fixed-target.zh.tex)
- [内部复核记录](paper/review.zh.md)
- [形式化状态](FORMALIZATION_STATUS.md)

文章研究二维固定声软障碍物。竞争障碍可以随入射方向选择。在文中给定的有限多分量实解析障碍类中，文章主张产生歧义的入射方向集具有 Hausdorff 维数零。

## 验证边界

这是一篇解析研究稿，目前没有独立 Lean 4 形式化，也没有外部同行评审。较早的精确非唯一性形式化项目 [fpw-two-walls](https://github.com/holdonyb/fpw-two-walls) 和 [fpw-rotating-walls](https://github.com/holdonyb/fpw-rotating-walls) 不自动覆盖本定理。

文章没有解决一般单连通障碍物的 Schiffer 问题。
