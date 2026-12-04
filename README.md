# 河南大学物理与电子学院本科毕业论文 LaTeX 模板（2025）

默认入口是 `main.tex`。用 XeLaTeX 和 BibTeX 编译即可得到 `main.pdf`。仓库附有一篇一阶低通电路的示例论文，涵盖中英文摘要、三级目录、公式、子图、三线表、参考文献和带续表的附录。

## 模板来源

- **上游仓库**　本项目 fork 自河南大学软件学院本科毕业论文模板，物理与电子学院版从提交 `30e1167` 开始适配。[TIanle-art/henu-LaTeX](https://github.com/TIanle-art/henu-LaTeX) · [适配基线](https://github.com/TIanle-art/henu-LaTeX/commit/30e116750eac74f32e6a8e0db9ffb4d8403a2201)
- **参考 Word 模板**　《物理与电子学院本科毕业（设计）论文模板-2025.docx》。封面校名图取自该文件，页边距、标题、正文行距及分节页码按文件样式和 Word 实际渲染核对。[原件校验值与版式对照](docs/physics-2025.md)
- **软件学院旧版**　软件学院 27 届的原始模板、示例及 Word 导出工具保存在独立分支。[software-27 分支](https://github.com/irosphis/henu-LaTeX/tree/software-27)

## 编译

| 环境 | 操作 |
| --- | --- |
| Windows | 安装含 XeLaTeX 和 BibTeX 的 TeX Live 或 MiKTeX，运行 `build_pdf.bat` |
| macOS / Linux | 在仓库根目录运行 `bash build.sh` |
| Overleaf | 主文档选 `main.tex`，编译器选 XeLaTeX |

手动编译时，在仓库根目录依次运行以下命令。BibTeX 生成文献表，后两遍 XeLaTeX 更新引文、目录与交叉引用。

```sh
xelatex -halt-on-error main.tex
bibtex main
xelatex -halt-on-error main.tex
xelatex -halt-on-error main.tex
```

模板使用 `ctex`、`gbt7714`、`unicode-math`、TeX Gyre Termes Math、TikZ 等宏包和字体。在装有宋体、黑体和 Times New Roman 的系统上使用对应字体，其他环境自动回退到 Fandol 和 TeX Gyre Termes。

## 填写论文

| 要修改的内容 | 文件 |
| --- | --- |
| 题目、作者、学号、学院、专业、导师与日期 | [封面字段](contents/physics-2025/cover.tex) |
| 中英文摘要与关键词 | [摘要](contents/physics-2025/abstract.tex) |
| 章节、公式、图与表 | [第一章](contents/physics-2025/chapter1.tex) · [第二章](contents/physics-2025/chapter2.tex) |
| 引用的文献条目 | [BibTeX 文献库](contents/physics-2025/references.bib) |
| 增减章节、调整顺序、启用或省略附录 | [主文件](main.tex) |
| 封面布局、标题、页眉页脚等样式 | [学院版式配置](profiles/physics-2025.tex) |

已有工程若使用 `physics-2025.tex` 作为主文件，也可继续编译同一份论文。
