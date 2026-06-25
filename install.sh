#!/usr/bin/env bash
# Install hermes-sandbox globally

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$BIN_DIR"

echo "📦 Installing hermes-sandbox..."

# Copy CLI
cp "$SCRIPT_DIR/bin/hermes-sandbox" "$BIN_DIR/"
chmod +x "$BIN_DIR/hermes-sandbox"

# Add to PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    SHELL_RC=""
    if [[ -f "$HOME/.zshrc" ]]; then
        SHELL_RC="$HOME/.zshrc"
    elif [[ -f "$HOME/.bashrc" ]]; then
        SHELL_RC="$HOME/.bashrc"
    fi

    if [[ -n "$SHELL_RC" ]]; then
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$SHELL_RC"
        echo "✅ Added to PATH in $SHELL_RC"
    fi
fi

# Create data dir
mkdir -p ~/.local/share/hermes-sandbox/volumes

echo ""
echo "✅ Installed to ~/.local/bin/hermes-sandbox"
echo ""
echo "Usage:"
echo "   hermes-sandbox              # Current directory"
echo "   hermes-sandbox ~/my-project  # Any directory"
echo ""
echo "Restart your terminal or: source $SHELL_RC"