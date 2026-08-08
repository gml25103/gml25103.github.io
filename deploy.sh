#!/usr/bin/env bash
# ============================================================
# 一键部署脚本：创建 GitHub 仓库并推送上线
# 使用前提：已注册 GitHub 账号并完成登录（见下方「未登录」提示）
# 运行方式：在 blog/ 目录执行  ./deploy.sh
#
# ⚠️  重要：下面 USERNAME 必须改成你的【真实 GitHub 用户名】
#   （不是邮箱！是 github.com/ 后面的那串字符）
#   打开 github.com 登录后，点头像进个人主页，地址栏最后的字符即用户名。
#   如果用户名不是 gml25103，把下面这一行改掉即可。
# ============================================================
set -e
cd "$(dirname "$0")"

USERNAME="gml25103"
REPO="${USERNAME}.github.io"
REMOTE="origin"

echo "== 检查 GitHub 登录状态 =="
if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  echo "✅ gh 已登录（$(gh api user -q .login 2>/dev/null || echo 'unknown')）"

  echo "== 创建/检查仓库 $REPO =="
  if gh repo view "${USERNAME}/${REPO}" >/dev/null 2>&1; then
    echo "仓库已存在，跳过创建"
  else
    echo "正在创建仓库并推送…"
    gh repo create "$REPO" --public --source . --remote "$REMOTE" --push
    echo "🎉 仓库已创建，代码已推送！"
    exit 0
  fi

  echo "== 推送代码到 GitHub =="
  git push -u "$REMOTE" main
  echo "🎉 推送完成！网站地址：https://${REPO}/"
else
  echo "⚠️  尚未登录 GitHub。请先完成以下任一种登录，然后重新运行 ./deploy.sh："
  echo ""
  echo "  方式一（推荐，浏览器登录，登录后 push 免密）："
  echo "    brew install gh        # 或到 https://cli.github.com 下载安装"
  echo "    gh auth login          # 在浏览器中完成一次登录"
  echo ""
  echo "  方式二（浏览器手动建仓库 + HTTPS 推送）："
  echo "    1) 打开 https://github.com/new 新建公开仓库，仓库名填：$REPO"
  echo "    2) 回到终端运行：git push -u origin main"
  echo "       （会提示输入 GitHub 用户名和密码；密码处粘贴 Personal Access Token，"
  echo "         生成方式：GitHub 头像 → Settings → Developer settings → "
  echo "         Personal access tokens → Generate new token，勾选 repo 权限）"
  echo ""
fi
