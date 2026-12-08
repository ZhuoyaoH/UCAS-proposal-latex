# 国科大开题报告 LaTeX 模板

解压 ZIP，打开 `main.tex` 所在的文件夹。

## 改哪里

- [info.tex](info.tex) 填写封面题目、姓名、导师和培养单位。
- [sections/body.tex](sections/body.tex) 把各章示例、图表和进度表换成自己的内容。
- [references.bib](references.bib) 填写参考文献，在正文中用 `\reportcite{文献键}` 引用。

## 怎么编译

安装完整版 TeX Live（macOS 可用 MacTeX），在上述文件夹打开终端，运行

```sh
latexmk -xelatex main.tex
```

编译完成后打开 `build/main.pdf`。修改后重新运行同一条命令即可。

## 在 Overleaf 上编辑

1. [下载模板 ZIP](https://github.com/ZhuoyaoH/UCAS-proposal-latex/archive/refs/heads/main.zip)，在 Overleaf 首页选择 **New Project → Upload Project**，上传压缩包。
2. 确认 `main.tex` 在项目根目录。如果文件都在 `ucas-proposal-latex-main/` 里，把里面的文件和子目录一起移到根目录。
3. 打开左下角的 **Settings → Compiler**，将编译器设为 **XeLaTeX**，主文件（**Main document**）选 `main.tex`，再点 **Recompile**。

封面个人信息、正文中的研究方案和示例数据均为虚构，仅供排版参考。如有侵权，请联系修改或删除。

内容样式（具体到字号等细节）没有严格要求，所以github上也有其他template，没有对错之分。
