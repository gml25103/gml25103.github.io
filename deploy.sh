#!/usr/bin/env bash
# ============================================================
# 一键部署脚本：登录 GitHub → 创建仓库 → 推送上线
#
# ⚠️  请确认脚本开头的 USERNAME 是你的真实 GitHub 用户名
#   （是 github.com/ 后面的字符，不是邮箱！）
# ============================================================
set -e
cd "$(dirname "$0")"

USERNAME="gml25103"
REPO="${USERNAME}.github.io"
REMOTE="origin"

# ---------- 定位 gh（系统 PATH 优先，其次工作区安装的 tools/gh） ----------
if command -v gh >/dev/null 2>&1; then
  GH="gh"
elif [ -x "$(cd "$(dirname "$0")" && cd ../tools/gh/bin 2>/dev/null && pwd)/gh" ]; then
  GH="$(cd "$(dirname "$0")" && cd ../tools/gh/bin && pwd)/gh"
else
  echo "未找到 gh 命令。"
  echo "方案A：使用工作区 tools/gh/bin/gh 的完整路径运行"
  echo "方案B：到 https://cli.github.com 下载安装 GitHub CLI"
  exit 1
fi
echo "使用 GitHub CLI：$GH"

# ---------- 登录（仅第一次需要） ----------
if ! "$GH" auth status >/dev/null 2>&1; then
  echo ""
  echo "== 尚未登录 GitHub，现在开始登录（仅此一次） =="
  echo "按提示选择：GitHub.com → HTTPS → 用浏览器登录"
  echo "（会显示一个一次性验证码，在你的浏览器里输入即可完成授权）"
  echo ""
  "$GH" auth login
  echo ""
fi

echo "== 已登录：$("$GH" api user -q .login 2>/dev/null || echo 'unknown') =="

# ---------- 创建/检查仓库 ----------
echo "== 检查仓库 $REPO =="
if "$GH" repo view "${USERNAME}/${REPO}" >/dev/null 2>&1; then
  echo "仓库已存在，跳过创建"
else
  echo "正在创建公开仓库 $REPO 并推送…"
  "$GH" repo create "$REPO" --public --source . --remote "$REMOTE" --push
  echo "🎉 仓库已创建，代码已推送！"
  echo "下一步：到仓库 Settings → Pages → Source 选 GitHub Actions"
  exit 0
fi

# ---------- 推送 ----------
echo "== 推送代码到 GitHub =="
git push -u "$REMOTE" main
echo ""
echo "🎉 推送完成！"
echo "最后一步：打开 https://github.com/${USERNAME}/${REPO}/settings/pages"
echo "在「Build and deployment」里把 Source 选为 GitHub Actions，等待约 1 分钟即可访问："
echo "  https://${REPO}/"
