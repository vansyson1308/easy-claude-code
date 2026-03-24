#!/bin/bash
set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}"
echo "  Engineer Kit v2 - Claude Code Setup"
echo "  12 Agents | 15 Commands | MCP Integration"
echo -e "${NC}"

TARGET="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

[ ! -d "$TARGET" ] && mkdir -p "$TARGET"

# Copy .claude directory
echo "Installing agents, commands, hooks, and settings..."
mkdir -p "$TARGET/.claude/agents" "$TARGET/.claude/commands" "$TARGET/.claude/hooks"
cp -r "$SCRIPT_DIR/.claude/agents/"* "$TARGET/.claude/agents/" 2>/dev/null || true
cp -r "$SCRIPT_DIR/.claude/commands/"* "$TARGET/.claude/commands/" 2>/dev/null || true
cp -r "$SCRIPT_DIR/.claude/hooks/"* "$TARGET/.claude/hooks/" 2>/dev/null || true
cp "$SCRIPT_DIR/.claude/settings.json" "$TARGET/.claude/settings.json" 2>/dev/null || true

AGENT_COUNT=$(find "$TARGET/.claude/agents" -name "*.md" -type f | wc -l)
CMD_COUNT=$(find "$TARGET/.claude/commands" -name "*.md" -type f | wc -l)

echo -e "  ${GREEN}✓${NC} $AGENT_COUNT agents installed"
echo -e "  ${GREEN}✓${NC} $CMD_COUNT commands installed"
echo -e "  ${GREEN}✓${NC} MCP config (context7) installed"
echo -e "  ${GREEN}✓${NC} Pre-commit hook installed"

# Handle CLAUDE.md
if [ -f "$TARGET/CLAUDE.md" ]; then
    echo -e "${YELLOW}CLAUDE.md exists. Options:${NC}"
    echo "  1) Replace with Engineer Kit CLAUDE.md"
    echo "  2) Append to existing"
    echo "  3) Skip"
    read -r -p "  Choose (1/2/3): " choice
    case $choice in
        1) cp "$SCRIPT_DIR/CLAUDE.md" "$TARGET/CLAUDE.md" ;;
        2) echo -e "\n---\n" >> "$TARGET/CLAUDE.md"; cat "$SCRIPT_DIR/CLAUDE.md" >> "$TARGET/CLAUDE.md" ;;
        3) echo "  Skipped" ;;
    esac
else
    cp "$SCRIPT_DIR/CLAUDE.md" "$TARGET/CLAUDE.md"
    echo -e "  ${GREEN}✓${NC} CLAUDE.md installed"
fi

# Create plans directory
mkdir -p "$TARGET/plans"
echo -e "  ${GREEN}✓${NC} plans/ directory created"

echo ""
echo -e "${GREEN}Done!${NC} Available commands:"
echo "  /plan      Research and create implementation plan"
echo "  /cook      Build a feature with production quality"
echo "  /fix       Analyze and fix an issue"
echo "  /test      Run tests and validate"
echo "  /review    Code quality review"
echo "  /ship      Pre-deployment quality gate"
echo "  /security  Security audit"
echo "  /deploy    Create deployment config"
echo "  /optimize  Performance optimization"
echo "  /docs      Generate documentation"
echo "  /cmp       Commit and push"
echo "  /scaffold  Scaffold new feature"
echo "  /hotfix    Emergency bug fix"
echo "  /debug     Systematic debugging"
echo "  /watzup    Branch status summary"
echo ""
