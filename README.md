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

> 本项目已初始化好 Git 仓库（`main` 分支）并完成首次提交，远端地址也已配好。
> 你只需要：**① 注册 GitHub 账号 → ② 登录 → ③ 运行一键脚本**。

### ⚠️ 第一步：确认你的 GitHub 用户名

你的账号邮箱是 `gml25103@gmail.com`，但**用户名 ≠ 邮箱**。用户名是 `github.com/` 后面那串字符（不含 `@`）。

1. 登录 github.com，点头像 → 进入个人主页；
2. 复制地址栏 `github.com/` 后面的字符，那就是你的用户名；
3. 如果用户名**不是** `gml25103`，请把下列 3 处里的 `gml25103` 全部替换成你的真实用户名：
   - `hugo.toml` → `baseURL` 一行的 `https://gml25103.github.io/`
   - `deploy.sh` → 第 14 行的 `USERNAME="gml25103"`
   - 下面手动方式里 `git push -u origin main` 前，把远端改一下：`git remote set-url origin https://github.com/你的用户名/gml25103.github.io.git`
   - （重新构建后推送即可，无需其他改动）

### 快速方式（一键脚本，推荐）

> 已为你预装 GitHub 官方命令行工具 `gh`（在工作区 `tools/gh/bin/gh`），并配置好一键脚本。

1. 登录你的 GitHub 账号（未注册先去 https://github.com/signup 注册）；
2. 在 `blog/` 目录运行：

   ```bash
   ./deploy.sh
   ```

   脚本会自动：
   - 检测到未登录时，引导你**登录 GitHub**（按提示选 GitHub.com → HTTPS → 浏览器登录，输入一次性验证码即可，仅此一次）；
   - 自动创建公开仓库 `gml25103.github.io`；
   - 自动推送代码，之后 push 全程免密。

### 手动方式

1. 注册并登录 GitHub；
2. 打开 https://github.com/new 新建**公开**仓库，仓库名填 `gml25103.github.io`；
3. 在 `blog/` 目录运行（推送时按提示输入账号，密码处粘贴你的 Personal Access Token）：

   ```bash
   git push -u origin main
   ```

### 推送后

4. 打开仓库 **Settings → Pages**，在「Build and deployment」里把 Source 选为 **GitHub Actions**；
5. 等 Actions 构建完成（约 1 分钟），访问 `https://gml25103.github.io/` 即可看到你的博客。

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
