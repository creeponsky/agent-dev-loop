#!/bin/bash
# Agent Dev Loop — Install Script
# Installs the /agent-dev Claude Code slash command globally

set -e

COMMANDS_DIR="$HOME/.claude/commands"
COMMAND_FILE="$COMMANDS_DIR/agent-dev.md"
REPO_URL="https://raw.githubusercontent.com/creeponsky/agent-dev-loop/main/commands/agent-dev.md"

echo "Agent Dev Loop — Installer"
echo "================================"

# Create commands directory if needed
if [ ! -d "$COMMANDS_DIR" ]; then
    echo "Creating ~/.claude/commands/..."
    mkdir -p "$COMMANDS_DIR"
fi

# Install from local file if running from cloned repo
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOCAL_COMMAND="$SCRIPT_DIR/commands/agent-dev.md"

if [ -f "$LOCAL_COMMAND" ]; then
    echo "Installing from local repo..."
    cp "$LOCAL_COMMAND" "$COMMAND_FILE"
else
    echo "Downloading from GitHub..."
    if command -v curl &> /dev/null; then
        curl -fsSL "$REPO_URL" -o "$COMMAND_FILE"
    elif command -v wget &> /dev/null; then
        wget -q "$REPO_URL" -O "$COMMAND_FILE"
    else
        echo "Error: curl or wget required"
        exit 1
    fi
fi

echo ""
echo "✓ Installed: $COMMAND_FILE"
echo ""
echo "Usage in Claude Code:"
echo "  /agent-dev"
echo ""
echo "The command will:"
echo "  - Bootstrap a new project (if no docs/ state files exist)"
echo "  - Continue an existing project (if docs/STATUS.md exists)"
echo ""
echo "Recommended scheduled task interval: 12 hours"
echo "Docs: https://github.com/creeponsky/agent-dev-loop"
