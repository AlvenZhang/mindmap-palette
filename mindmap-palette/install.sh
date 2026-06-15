#!/bin/bash
# ============================================================
# mindmap-palette skill 安装脚本
# 将 skill 安装到用户级 (~/.claude/skills/)，所有项目可用
# ============================================================
set -e

SKILL_NAME="mindmap-palette"
USER_SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"

# 方式 1：从本地项目安装（当前目录）
install_local() {
  local src="$(dirname "$0")/../.claude/skills/$SKILL_NAME/SKILL.md"
  if [ -f "$src" ]; then
    mkdir -p "$USER_SKILL_DIR"
    cp "$src" "$USER_SKILL_DIR/SKILL.md"
    echo "✅ 已安装到 $USER_SKILL_DIR"
    echo "   现在可以在任意项目中使用 /mindmap-palette"
  else
    echo "❌ 找不到本地 skill 文件: $src"
    echo "   请在包含该 skill 的项目目录下运行此脚本"
    exit 1
  fi
}

# 方式 2：从 URL 安装（用于远程分发）
install_remote() {
  local url="${1:-}"
  if [ -z "$url" ]; then
    echo "❌ 远程安装需要提供 URL"
    echo "   用法: $0 --remote <SKILL.md 的原始 URL>"
    exit 1
  fi
  mkdir -p "$USER_SKILL_DIR"
  curl -fsSL "$url" -o "$USER_SKILL_DIR/SKILL.md"
  echo "✅ 已从 $url 安装到 $USER_SKILL_DIR"
}

# 卸载
uninstall() {
  if [ -d "$USER_SKILL_DIR" ]; then
    rm -rf "$USER_SKILL_DIR"
    echo "✅ 已卸载 $SKILL_NAME"
  else
    echo "ℹ️  $SKILL_NAME 未安装"
  fi
}

case "${1:-}" in
  --remote)
    install_remote "$2"
    ;;
  --uninstall)
    uninstall
    ;;
  *)
    install_local
    ;;
esac
