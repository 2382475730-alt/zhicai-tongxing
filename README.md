# 知财同行

浏览器预览访问 [本地前言](http://127.0.0.1:8766/)。需要重开本地服务时，在项目目录运行：

```powershell
python -m http.server 8766 --bind 127.0.0.1 --directory dist
```

## 内容与构建

`docs/index.md` 是前言的 Markdown 源文件，`zensical.toml` 配置目录、主题和搜索。课程正文及媒体通过审阅后再放入 `docs/`，新增独立页面时同步更新 `nav`。

```powershell
python -m pip install -r requirements.txt
python -m zensical build --clean --strict
```

站点页眉的 GitHub 链接打开项目仓库。「编辑此页」打开对应 Markdown 源文件的编辑入口。

## 部署

把完整的 `dist/` 发布到静态托管，入口是 `index.html`。课文和搜索数据随版本生成，搜索在浏览器端运行，字体和其他资源随站点提供。静态资源可通过 CDN 分发。带内容指纹的资源可以长缓存，HTML 和搜索索引在发布时需要再验证。真实访问容量取决于托管和 CDN，当前只有本地验证。

页面使用 MIT 许可的 Zensical Modern 主题。主题与组件许可随发布目录保留。字体来自 Fontsource 发行的 Inter Variable 5.2.8 和 Noto Sans SC Variable 5.3.1，OFL 许可与字体放在同一目录。文件离线支持使用 iframe-worker 1.0.4。
