#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════════
# AgentPuter Skills Installer
# Usage: curl -fsSL https://agentputer.com/skills/install.sh | bash
# Options:
#   --category legal|hr|finance|pdf|marketing|productivity|workflow
#   --target cursor|claude   (default: both)
# ═══════════════════════════════════════════════════════════════════

set -euo pipefail

REPO="agentputer/skills"
BRANCH="main"
CURSOR_DIR="$HOME/.cursor/skills"
CLAUDE_DIR="$HOME/.config/claude-code/skills"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

CATEGORY=""
TARGET="both"

while [[ $# -gt 0 ]]; do
    case "$1" in
        --category|-c) CATEGORY="$2"; shift 2 ;;
        --target|-t) TARGET="$2"; shift 2 ;;
        *) shift ;;
    esac
done

echo -e "${CYAN}"
echo "  ╔═══════════════════════════════════════╗"
echo "  ║   📦 AgentPuter Skills Installer      ║"
echo "  ║  136+ Professional AI Office Skills   ║"
echo "  ╚═══════════════════════════════════════╝"
echo -e "${NC}"

if [ -n "$CATEGORY" ]; then
    echo -e "Category filter: ${BOLD}${CATEGORY}${NC}"
fi

TMP_DIR=$(mktemp -d)
echo -e "Downloading skills bundle..."

if curl -fsSL "https://github.com/${REPO}/archive/refs/heads/${BRANCH}.tar.gz" \
    -o "$TMP_DIR/skills.tar.gz" 2>/dev/null; then
    tar -xzf "$TMP_DIR/skills.tar.gz" -C "$TMP_DIR"
    EXTRACT_DIR="$TMP_DIR/skills-${BRANCH}"
else
    echo -e "${RED}❌ Download failed. Check your internet connection.${NC}"
    rm -rf "$TMP_DIR"
    exit 1
fi

SKIP_DIRS="_agentputer|_template|_shared|agents|mcp-servers|official-skills"

install_to_dir() {
    local target_dir="$1"
    local target_name="$2"
    local count=0

    mkdir -p "$target_dir"

    for skill_dir in "$EXTRACT_DIR"/*/; do
        [ ! -d "$skill_dir" ] && continue
        local skill_name=$(basename "$skill_dir")

        [[ "$skill_name" =~ ^[._] ]] && continue
        echo "$skill_name" | grep -qE "$SKIP_DIRS" && continue

        [ ! -f "$skill_dir/SKILL.md" ] && continue

        if [ -n "$CATEGORY" ]; then
            if ! grep -q "category: $CATEGORY" "$skill_dir/SKILL.md" 2>/dev/null; then
                continue
            fi
        fi

        cp -r "$skill_dir" "$target_dir/"
        count=$((count + 1))
    done

    echo -e "  ${GREEN}✅ ${count} skills → ${target_name}${NC} (${target_dir})"
}

echo -e "\n${BOLD}Installing skills...${NC}\n"

if [ "$TARGET" = "cursor" ] || [ "$TARGET" = "both" ]; then
    install_to_dir "$CURSOR_DIR" "Cursor"
fi

if [ "$TARGET" = "claude" ] || [ "$TARGET" = "both" ]; then
    install_to_dir "$CLAUDE_DIR" "Claude Code"
fi

rm -rf "$TMP_DIR"

echo -e "\n${GREEN}✅ Installation complete!${NC}"
echo ""
echo -e "${BOLD}Next steps:${NC}"
echo -e "  1. Restart Cursor / Claude Code"
echo -e "  2. Skills will auto-load in your conversations"
echo -e "  3. Try: \"Review this contract\" or \"Create an invoice\""
echo ""
echo -e "${BOLD}Upgrade to Pro for full features:${NC}"
echo -e "  ${CYAN}https://agentputer.com/pricing${NC}"
echo -e "  \$29.99/month · 7-day free trial · Cancel anytime"
echo ""
echo -e "📖 ${CYAN}https://agentputer.com/docs${NC}"
