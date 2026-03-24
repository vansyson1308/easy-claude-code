#!/bin/bash
set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}"
echo "  Marketing Kit v2 - Claude Code Setup"
echo "  12 Agents | 16 Commands | MCP Integration"
echo -e "${NC}"

TARGET="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

[ ! -d "$TARGET" ] && mkdir -p "$TARGET"

mkdir -p "$TARGET/.claude/agents" "$TARGET/.claude/commands"
cp -r "$SCRIPT_DIR/.claude/agents/"* "$TARGET/.claude/agents/" 2>/dev/null || true
cp -r "$SCRIPT_DIR/.claude/commands/"* "$TARGET/.claude/commands/" 2>/dev/null || true
cp "$SCRIPT_DIR/.claude/settings.json" "$TARGET/.claude/settings.json" 2>/dev/null || true

AGENT_COUNT=$(find "$TARGET/.claude/agents" -name "*.md" -type f | wc -l)
CMD_COUNT=$(find "$TARGET/.claude/commands" -name "*.md" -type f | wc -l)

echo -e "  ${GREEN}✓${NC} $AGENT_COUNT agents installed"
echo -e "  ${GREEN}✓${NC} $CMD_COUNT commands installed"
echo -e "  ${GREEN}✓${NC} MCP config installed"

if [ -f "$TARGET/CLAUDE.md" ]; then
    echo "CLAUDE.md exists. 1) Replace 2) Append 3) Skip"
    read -r -p "  Choose: " choice
    case $choice in
        1) cp "$SCRIPT_DIR/CLAUDE.md" "$TARGET/CLAUDE.md" ;;
        2) echo -e "\n---\n" >> "$TARGET/CLAUDE.md"; cat "$SCRIPT_DIR/CLAUDE.md" >> "$TARGET/CLAUDE.md" ;;
        *) echo "  Skipped" ;;
    esac
else
    cp "$SCRIPT_DIR/CLAUDE.md" "$TARGET/CLAUDE.md"
    echo -e "  ${GREEN}✓${NC} CLAUDE.md installed"
fi

echo ""
echo -e "${GREEN}Done!${NC} Commands: /campaign /blog /landing /seo-audit /keywords"
echo "  /email-flow /social /content-calendar /ads /copy /funnel"
echo "  /growth-sprint /competitor /outreach /analytics /repurpose"
echo ""
