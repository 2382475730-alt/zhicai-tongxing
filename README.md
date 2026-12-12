# 知财同行

直接打开 `dist/index.html` 可离线阅读，也可以从 `dist/products/index.html` 查看全书目录。Windows 用户修改内容后双击 [更新预览.cmd](更新预览.cmd)，脚本会重建本站并打开本地首页，不会上传文件。

## 继续写个人体会

[写作目录](作者手记/README.md)列出每章对应的手记文件和可选的写作问题。用文本编辑器打开相应的 Markdown 文件即可写作，按 UTF-8 保存，段落之间空一行。也可以从 Word 复制正文，保留段落间的空行。空白文件不会在网页上显示。

各章介绍在 `docs/products/`，章末自动引入对应的手记。前言保存在 `docs/index.md`。注释单独放在正文文件中，和作者原文分开。附录在 `docs/valuation/` 和 `docs/institutions/`。新增章节时，更新 `zensical.toml` 内的导航、全书目录、章节开头的篇章编号和写作目录。

## 在新电脑上构建

在项目根目录使用 Python 3.11 创建虚拟环境并安装依赖。已有虚拟环境时可直接运行最后一条命令。

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m zensical build --clean --strict
```

离线预览支持目录、翻页和中文搜索。前言的评论区使用 Giscus，需要联网并通过 HTTP 或 HTTPS 访问。若要本地预览评论区，运行以下命令后访问[本地首页](http://127.0.0.1:8766/)。

```powershell
python -m http.server 8766 --bind 127.0.0.1 --directory dist
```

站点页眉的 GitHub 链接打开项目仓库。「编辑此页」打开对应 Markdown 源文件的编辑入口。

## 部署

把完整的 `dist/` 发布到静态托管，入口是 `index.html`。课文和搜索数据随版本生成，搜索在浏览器端运行，字体和其他资源随站点提供。静态资源可通过 CDN 分发。带内容指纹的资源可以长缓存，HTML 和搜索索引在发布时需要再验证。真实访问容量取决于托管和 CDN，当前只有本地验证。

页面使用 MIT 许可的 Zensical Modern 主题。主题与组件许可随发布目录保留。字体来自 Fontsource 发行的 Inter Variable 5.2.8 和 Noto Sans SC Variable 5.3.1，OFL 许可与字体放在同一目录。文件离线支持使用 iframe-worker 1.0.4。
