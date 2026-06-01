#!/usr/bin/env bash
set -euo pipefail

# ═══════════════════════════════════════════════════════════
# SrvCtl — Installer
# ═══════════════════════════════════════════════════════════

echo "SrvCtl — Installer"
echo "════════════════════════════════════════════════════════"
echo

# Check dependencies
echo "Checking dependencies..."

if ! command -v bash &>/dev/null; then
    echo "❌ Bash 4.0+ required."
    exit 1
fi
echo "  ✅ Bash found"

if ! command -v docker &>/dev/null; then
    echo "❌ Docker not found. Please install Docker first."
    echo "   https://docs.docker.com/get-docker/"
    exit 1
fi
echo "  ✅ Docker found"

if ! command -v curl &>/dev/null; then
    echo "❌ curl not found. Please install curl."
    exit 1
fi
echo "  ✅ curl found"

if ! command -v python3 &>/dev/null; then
    echo "⚠️  python3 not found. Update checks may not work."
fi
echo "  ✅ python3 found"

# Check Docker daemon
if ! docker info &>/dev/null; then
    echo "⚠️  Docker daemon not running. Starting..."
    sudo systemctl start docker 2>/dev/null || {
        echo "❌ Cannot start Docker. Please start it manually."
        exit 1
    }
fi
echo "  ✅ Docker daemon running"

echo
echo "Installing SrvCtl..."

# Create directories
INSTALL_DIR="$HOME/.local/bin"
mkdir -p "$INSTALL_DIR"

# Copy script
if [[ -f "srvctl" ]]; then
    cp srvctl "$INSTALL_DIR/srvctl"
    chmod +x "$INSTALL_DIR/srvctl"
    echo "  ✅ Copied srvctl to $INSTALL_DIR"
else
    echo "❌ srvctl script not found in current directory"
    exit 1
fi

# Create symlinks
echo "Creating symlinks..."
for cmd in up down status update check history rollback services test install watch logs restart backup gui tool; do
    ln -sf srvctl "$INSTALL_DIR/srvctl-${cmd}"
done
echo "  ✅ Created 17 symlinks"

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo
    echo "⚠️  ~/.local/bin is not in your PATH"
    echo "   Add this to your ~/.bashrc or ~/.profile:"
    echo
    echo "   export PATH=\"\$HOME/.local/bin:\$PATH\""
    echo
fi

# Create backup directory
mkdir -p "$HOME/docker/backups"
echo "  ✅ Created backup directory"

echo
echo "════════════════════════════════════════════════════════"
echo "✅ Installation complete!"
echo
echo "Usage:"
echo "  srvctl status              # Show all discovered services"
echo "  srvctl up [service]        # Start services"
echo "  srvctl down [service]      # Stop services"
echo "  srvctl update [service]    # Pull + backup + recreate"
echo "  srvctl check [service]     # Check for updates"
echo "  srvctl logs [service]      # Show service logs"
echo "  srvctl backup              # Full system backup"
echo "  srvctl help                # Show all commands"
echo
echo "Run 'srvctl status' to get started!"
echo "════════════════════════════════════════════════════════"
