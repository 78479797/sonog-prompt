#!/usr/bin/env bash
# 一键将 my-prompt-reverse 同步安装到本机 AI Agent 技能目录（macOS / Linux）
# 用法:
#   ./scripts/sync-skill.sh
#   ./scripts/sync-skill.sh antigravity codex claude

set -euo pipefail

SKILL_NAME="my-prompt-reverse"
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGETS=("$@")
if [ ${#TARGETS[@]} -eq 0 ]; then
  TARGETS=("antigravity")
fi

for t in "${TARGETS[@]}"; do
  case "$t" in
    antigravity) DEST="$HOME/.gemini/config/skills/$SKILL_NAME" ;;
    codex)       DEST="$HOME/.codex/skills/$SKILL_NAME" ;;
    claude)      DEST="$HOME/.claude/skills/$SKILL_NAME" ;;
    *)
      echo "[WARN] 未知目标 '$t'，已跳过（可选：antigravity, codex, claude）"
      continue
      ;;
  esac

  mkdir -p "$DEST"
  cp -f "$REPO_ROOT/SKILL.md" "$DEST/SKILL.md"
  rm -rf "$DEST/references"
  cp -R "$REPO_ROOT/references" "$DEST/references"
  echo "[OK] 已同步 $SKILL_NAME -> $DEST"
done
