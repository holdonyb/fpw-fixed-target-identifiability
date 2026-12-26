# 复现记录

## 2026 年 12 月 26 日　不可数候选的解析稿与附录 C

- 工具链为 Lean 4.31.0。用现有锁文件和依赖缓存运行 `./verify.ps1`，Lake 完成 2,543 项任务。全部 6 份 Lean 源文件又以单线程逐项直接检查，再在新的空输出目录中按依赖顺序编译。两次按文件复核均把警告视作错误。新目录复核先校验 mathlib 的固定版本。项目外部依赖沿用缓存。
- [Tests.lean](FPW/Tests.lean) 明列 24 个声明，其中 7 个来自新模块 [Library.lean](FPW/Library.lean)。构建输出、直接检查和空目录编译各显示同一组声明。72 次输出的公理均限于 `propext`、`Classical.choice`、`Quot.sound`。源码检查通过。
- 在论文目录设环境变量 `SOURCE_DATE_EPOCH=1798243200`，使用 `tectonic -X compile --keep-logs fixed-target.zh.tex` 得到 18 页 A4 PDF。核对了逐页渲染。当前机器使用 Windows 中文字体，异机字节复现还取决于字体和 TeX 资源。字体配置和路径警告已记录，未见缺字、越界框或未解析引用。
- 本次检查的 PDF SHA-256 为 `db864a5240e8924071c00704bf2befe11839ec79f6c645b96cf43bbc95b46418`。源稿在 Git 检出时可能因系统换行规则而有不同的字节散列。
- 不可数物理类的数学依据见[正文](paper/fixed-target.zh.pdf)和[复核要点](paper/review.zh.md)。上述编译、渲染与 Lean 依赖检查都不能单独证明物理定理。

[旧稿的五文件检查记录](https://github.com/holdonyb/fpw-fixed-target-identifiability/blob/e15b1ec76ee209253e8dd9dbe9851e3dfc486860/VERIFICATION_LOG.md)适用于当时的版本。
