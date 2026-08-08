# 我的博客

一个极简留白（Apple 风格）的个人博客，基于 **Hugo** 构建，部署在 **GitHub Pages**。

## 目录结构

```
blog/
├── hugo.toml            ← 站点配置（博客名、简介、社交链接、评论等）
├── content/
│   ├── posts/           ← 你的文章（Markdown 文件都放这里）
│   ├── about.md         ← 关于我
│   ├── archive.md       ← 归档页（自动生成）
│   └── search.md        ← 搜索页（自动生成）
├── static/
│   └── images/          ← 图片素材放这里
├── layouts/             ← 页面模板（一般不用动）
├── assets/              ← 样式与脚本（一般不用动）
└── .github/workflows/   ← 自动部署配置
```

## 怎么发一篇新文章（最简单的用法）

1. 在 `content/posts/` 下新建一个 `.md` 文件，比如 `my-first-post.md`；
2. 在文件最开头用 `---` 写「文章信息」（front matter）：

   ```markdown
   ---
   title: "我的第一篇博客"
   date: 2026-08-08
   description: "一句话描述这篇文章。"
   tags: ["生活", "随笔"]
   ---

   正文从这里开始，用 Markdown 写就行……
   ```

3. 正文就是普通 Markdown：`#` 标题、`**加粗**`、列表、图片、代码块都支持；
4. 保存后把整个 `blog/` 文件夹推送到 GitHub，网站会自动更新。

> 不会 Markdown？搜一下「Markdown 语法」，5 分钟就能学会，非常简单。

## 怎么加图片

把图片文件（`.jpg` / `.png` / `.webp` 等）放进 `static/images/`，然后在文章里引用：

```markdown
![图片说明](/images/我的图片.jpg)
```

> 注意：文件名里的中文和空格可能有问题，建议用英文或拼音命名，如 `lake-photo.jpg`。

## 本地预览（可选）

如果不安装 Hugo 也能发文章（靠 GitHub 自动构建）。想本地先看看效果：

1. 安装 Hugo（扩展版）：到 https://github.com/gohugoio/hugo/releases 下载 macOS 版，解压后把 `hugo` 放到能用的位置；
2. 在 `blog/` 目录运行：

   ```bash
   hugo server -D
   ```

3. 浏览器打开 http://localhost:1313 即可预览（`-D` 会连草稿一起显示）。

## 部署到 GitHub Pages

1. 在 GitHub 上新建一个仓库（建议仓库名用 `gml25103.github.io`，或任意名字）；
2. 把 `blog/` 里的**所有内容**（不是 blog 文件夹本身）上传到仓库的 `main` 分支：

   ```bash
   cd blog
   git init
   git add .
   git commit -m "init blog"
   git branch -M main
   git remote add origin https://github.com/gml25103/你的仓库名.git
   git push -u origin main
   ```

3. 打开仓库 **Settings → Pages**，在「Build and deployment」里把 Source 选为 **GitHub Actions**；
4. 推送后，仓库的 **Actions** 标签页会自动开始构建。第一次构建成功后，你的网站就上线了。

## 修改博客基本信息

打开 `hugo.toml`，改这几项：

| 配置项 | 说明 |
|---|---|
| `title` | 博客名称 |
| `baseURL` | 改成你的网址，如 `https://gml25103.github.io/` |
| `params.author` | 你的名字 |
| `params.description` | 一句简介（显示在首页横幅） |
| `params.avatar` | 头像路径 |
| `params.github` / `email` / `twitter` | 社交链接，留空则不显示 |

## 配置评论（Giscus，可选）

1. 到 https://github.com/apps/giscus 安装 Giscus 到你仓库；
2. 到 https://giscus.app 按提示选择仓库、分类（建议选 `Announcements`）；
3. 把生成的 `data-repo`、`data-repo-id`、`data-category-id` 填进 `hugo.toml` 的 `[params]` 对应项；
4. 填好后重新推送，文章下方就会出现评论区。

## 常见问题

- **改了文章但网站没更新？** 确认文件已 `git push`，并到仓库 Actions 看构建是否成功。
- **想写「草稿」不发出去？** 在 front matter 里加 `draft: true`，本地预览用 `hugo server -D` 可见，但不会被发布。
- **想隐藏某篇旧文章？** 直接把那个 `.md` 文件删掉再推送即可。

祝写作愉快 ✍️
