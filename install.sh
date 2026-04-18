#!/usr/bin/env bash
# knowledge-capture installer
# 純 Claude Code skill（零 Python / brew 依賴），只做 symlink
set -e

GREEN='\033[0;32m'; YELLOW='\033[0;33m'; RED='\033[0;31m'; NC='\033[0m'
info()  { echo -e "${GREEN}▸${NC} $1"; }
warn()  { echo -e "${YELLOW}⚠${NC} $1"; }
error() { echo -e "${RED}✗${NC} $1"; exit 1; }

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"

echo -e ""
echo -e "════════════════════════════════════════════════"
echo -e "  knowledge-capture installer"
echo -e "════════════════════════════════════════════════"
echo -e ""

# 1. 確認 Claude Code 已裝
if [[ ! -d "$HOME/.claude" ]]; then
  warn "找不到 ~/.claude — 看起來還沒裝 Claude Code"
  warn "請先到 https://claude.com/claude-code 裝好再回來"
  exit 1
fi
info "Claude Code ✓"

# 2. Symlink skill
SKILL_SRC="$REPO_ROOT/skill"
SKILL_DEST="$HOME/.claude/skills/knowledge-capture"

mkdir -p "$HOME/.claude/skills"

if [[ -L "$SKILL_DEST" ]] || [[ -d "$SKILL_DEST" ]]; then
  warn "$SKILL_DEST 已存在，將覆蓋"
  rm -rf "$SKILL_DEST"
fi

ln -s "$SKILL_SRC" "$SKILL_DEST"
info "Skill 連結到 $SKILL_DEST ✓"

# 3. 預建 ~/Inbox/（本地 fallback 目的地）
mkdir -p "$HOME/Inbox"
info "~/Inbox/ 已備妥（本地 markdown 存放地）✓"

# 4. 提醒 Notion MCP
echo -e ""
echo -e "════════════════════════════════════════════════"
echo -e "  ${GREEN}✓ 安裝完成${NC}"
echo -e "════════════════════════════════════════════════"
echo -e ""
echo -e "下一步："
echo -e "  1. 重開 Claude Code"
echo -e "  2. 跟 Claude 討論任何題目"
echo -e "  3. 討論完說「${YELLOW}存起來${NC}」或「${YELLOW}歸檔這個${NC}」"
echo -e "  4. Claude 會問你要存到 Notion / Obsidian / 本地"
echo -e ""
echo -e "想存到 Notion？先在 Claude Code 加 Notion MCP："
echo -e "  https://docs.claude.com/en/docs/claude-code/mcp"
echo -e ""
echo -e "想存到 Obsidian？把 vault 放在 ~/Documents/Obsidian/ 會自動偵測。"
echo -e ""
