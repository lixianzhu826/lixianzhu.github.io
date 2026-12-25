# lixianzhu826.github.io

使用 **Julia + [Franklin.jl](https://franklinjl.org/)** 构建的 GitHub Pages 个人主页，采用极简杂志风设计，支持中英双语、深色模式与「构建时执行 Julia 代码」的笔记。

## 目录结构

```text
.
├── index.html, 404.html, css/, assets/   # 已构建的静态产物（GitHub Pages 直接托管）
├── .nojekyll                             # 跳过 Jekyll 处理
├── .github/workflows/deploy.yml          # 推送 main 后自动构建并发布
└── src/                                  # Franklin 源码
    ├── config.md                         # 全局站点变量
    ├── utils.jl                          # hfun_bloglist / hfun_bloglist_en 自动生成文章卡片
    ├── index.md, blog/*.md               # 中文页面
    ├── en/index.md, en/blog/*.md         # 英文页面
    ├── _layout/                          # HTML 头部、导航、页脚模板
    ├── _css/main.css                     # 主题样式（浅色/深色）
    └── _assets/favicon.svg
```

## 本地预览

需要 Julia 1.10+：

```bash
cd src
julia --project=. -e 'using Pkg; Pkg.instantiate()'
julia --project=. -e 'using Franklin; serve()'
```

打开 <http://localhost:8000>。生成静态文件：

```bash
cd src
julia --project=. -e 'using Franklin; optimize(; minify=false)'
cp -R __site/. ../
```

## 自定义

- 首页介绍与章节内容：`src/index.md`、`src/en/index.md`
- 新增文章：在 `src/blog/` 放 `.md` 文件，frontmatter 写 `title`、`date = Date(2026, 12, 25)`、`descr`，列表会自动生成；英文版放 `src/en/blog/`
- 代码块构建时执行：使用 ` ```julia:./name.jl ` 后接 `\output{./name.jl}`
- 联系信息：`src/_layout/page_foot_zh.html`、`page_foot_en.html`
- 配色与版式：`src/_css/main.css`

推送到 `main` 后，GitHub Actions 会自动重新构建并发布；GitHub Pages 数据源保持默认的 `main` 根目录即可。
