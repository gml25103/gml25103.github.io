---
title: "我的终端工作流：从零开始的效率指南"
date: 2026-08-03
description: "分享一套简单好用的终端工作流，提升日常效率。"
tags: ["技术", "效率"]
---

终端是程序员最忠实的伙伴。今天分享我日常用的几个命令和小技巧。

## 常用命令速查

```bash
# 查看目录结构
ls -la

# 快速创建并进入目录
mkdir -p project/src && cd project

# 用别名缩短常用命令
echo 'alias gs="git status"' >> ~/.zshrc
```

## 善用别名

在 `~/.zshrc` 里配置一些别名，可以省下大量重复输入：

```bash
alias g='git'
alias gs='git status'
alias ga='git add'
alias gp='git push'
```

## 小技巧

- 用 `Ctrl + R` 搜索历史命令
- 用 `!!` 重复上一条命令
- 多终端窗口配合 `tmux` 更高效

**今天就到这里，快去试试吧！**
