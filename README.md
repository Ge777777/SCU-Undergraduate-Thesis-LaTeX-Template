# 四川大学本科毕业论文 LaTeX 模板

这是一个面向四川大学本科毕业论文写作的 LaTeX 模板，默认使用 XeLaTeX 编译。模板保留了论文标题、摘要、目录、章节层级、图表、参考文献、附录和声明目录项的最小示例，方便直接替换为自己的论文内容。

## 适用范围

本模板来自一次本科毕业论文排版实践，适合需要使用 LaTeX 编写同校同类本科毕业论文的同学参考。不同学院、不同年份或学校后续发布的新格式要求可能存在差异，正式提交前请以所在学院和学校当年要求为准。

## 优先替换

- `main.tex` 中的题目、学院、专业、学生、学号、年级、导师和日期等元信息
- `chapters/cover.tex`
- `chapters/abstract_zh.tex`
- `chapters/abstract_en.tex`
- `chapters/01-introduction.tex`
- `chapters/02-format-demo.tex`
- `chapters/acknowledgements.tex`
- `chapters/appendix.tex`
- `chapters/declaration_placeholders.tex`，如终稿需要直接在 LaTeX 中生成声明页
- `refs.bib`

图片建议放在 `figures/` 目录中，并在章节文件中用 `\includegraphics` 引用。

## 编译

请先安装 LaTeX 发行版，并确认 `latexmk`、XeLaTeX 和 BibTeX 可用。

```bash
bash scripts/build.sh rebuild
```

如果你只想直接在仓库根目录手动编译，也可以运行：

```bash
latexmk -silent -xelatex -bibtex -interaction=nonstopmode -halt-on-error main.tex
```

## 字体

模板会优先尝试使用常见 Windows 中文字体文件，例如 `simsun.ttc`、`simhei.ttf`、`simkai.ttf`、`msyh.ttc` 和 Times New Roman 相关字体。默认会依次检查 `$HOME/.local/share/fonts/scu-thesis-windows` 和 `$HOME/.local/share/fonts/windows-compat`；如果这些字体不存在，`ctex` 会使用本机可用的回退字体。

在 Ubuntu 等 Linux 环境中，系统通常不会自带宋体、黑体、楷体、微软雅黑、Times New Roman 等 Windows 字体。为了尽量贴近学校模板，请自行从已授权的 Windows 环境准备对应字体文件，并放入上述字体目录或通过 `SCU_THESIS_FONT_DIR` 指定。

如需指定字体目录，可以设置：

```bash
export SCU_THESIS_FONT_DIR="$HOME/.local/share/fonts/scu-thesis-windows"
```

## 打包

下面的命令会生成只包含源文件的分发包，并排除 PDF 与 LaTeX 编译中间文件：

```bash
bash scripts/package.sh
```

输出文件位于：

```text
dist/scu-undergraduate-thesis-latex-template.zip
```

## 许可证

本项目使用 MIT License。学校名称和格式要求归其各自权利方所有，本仓库仅提供 LaTeX 排版模板参考。

## 声明页

模板随附 `chapters/declaration_placeholders.tex`，其中包含声明、学位论文使用授权书和 AI 工具使用声明的占位页。当前 `main.tex` 默认不编入这些页面；终稿如需在 LaTeX 中生成声明页，可取消 `main.tex` 末尾对应 `\input{chapters/declaration_placeholders}` 的注释。若学院要求签字版扫描页，建议最终拼接正式 PDF。
