#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════════
# AgentPuter CLI Installer
# Usage: curl -fsSL https://agentputer.com/install.sh | sh
# ═══════════════════════════════════════════════════════════════════

set -euo pipefail

REPO="agentputer/skills"
BRANCH="main"
INSTALL_DIR="/usr/local/bin"
CLI_NAME="agentputer"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

echo -e "${CYAN}"
echo "  ╔═══════════════════════════════════════╗"
echo "  ║   🤖 AgentPuter CLI Installer         ║"
echo "  ║  AI-Powered Office Skills Platform    ║"
echo "  ╚═══════════════════════════════════════╝"
echo -e "${NC}"

OS="$(uname -s)"
ARCH="$(uname -m)"

echo -e "${BOLD}System:${NC} ${OS} ${ARCH}"

if [ "$OS" = "Darwin" ] || [ "$OS" = "Linux" ]; then
    echo -e "  ${GREEN}✓${NC} Supported OS"
else
    echo -e "  ${RED}✗${NC} Unsupported OS: ${OS}"
    echo -e "  Please visit ${CYAN}https://agentputer.com/install${NC} for Windows instructions."
    exit 1
fi

echo -e "\n${BLUE:-}Downloading AgentPuter CLI...${NC}"

TMP_DIR=$(mktemp -d)
CLI_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}/_agentputer/cli/agentputer"

if curl -fsSL "$CLI_URL" -o "$TMP_DIR/$CLI_NAME" 2>/dev/null; then
    chmod +x "$TMP_DIR/$CLI_NAME"
else
    echo -e "${RED}Failed to download CLI. Trying alternative...${NC}"
    if curl -fsSL "https://agentputer.com/cli/$CLI_NAME" -o "$TMP_DIR/$CLI_NAME" 2>/dev/null; then
        chmod +x "$TMP_DIR/$CLI_NAME"
    else
        echo -e "${RED}❌ Download failed. Check your internet connection.${NC}"
        rm -rf "$TMP_DIR"
        exit 1
    fi
fi

echo -e "${BOLD}Installing to ${INSTALL_DIR}/${CLI_NAME}...${NC}"

if [ -w "$INSTALL_DIR" ]; then
    mv "$TMP_DIR/$CLI_NAME" "$INSTALL_DIR/$CLI_NAME"
else
    echo -e "${YELLOW}Need admin access to install to ${INSTALL_DIR}${NC}"
    sudo mv "$TMP_DIR/$CLI_NAME" "$INSTALL_DIR/$CLI_NAME"
fi

rm -rf "$TMP_DIR"

if command -v "$CLI_NAME" &>/dev/null; then
    echo -e "\n${GREEN}✅ AgentPuter CLI installed successfully!${NC}\n"
    echo -e "${BOLD}Quick Start:${NC}"
    echo -e "  ${CYAN}agentputer subscribe list${NC}       — View plans"
    echo -e "  ${CYAN}agentputer skills install${NC}       — Install all 136+ skills"
    echo -e "  ${CYAN}agentputer doctor${NC}               — Check setup"
    echo -e "  ${CYAN}agentputer help${NC}                 — Full command list"
    echo ""
    echo -e "📖 ${CYAN}https://agentputer.com/docs${NC}"
else
    echo -e "\n${GREEN}✅ CLI installed to ${INSTALL_DIR}/${CLI_NAME}${NC}"
    echo -e "${YELLOW}Note: Make sure ${INSTALL_DIR} is in your PATH.${NC}"
    echo -e "  Run: ${CYAN}export PATH=\"${INSTALL_DIR}:\$PATH\"${NC}"
fi
