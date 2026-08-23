#!/bin/bash
set -e

CONFIG_DIR="${HOME}/.config/opencode"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== OpencodeConfig Installer ==="
echo "Target: ${CONFIG_DIR}"
echo ""

# --- Skills ---
echo "[1/6] Installing skills..."
mkdir -p "${CONFIG_DIR}/skills"
cp -r "${SOURCE_DIR}/skills/"* "${CONFIG_DIR}/skills/" 2>/dev/null && echo "  Done" || echo "  Nothing to install"

# --- Agents ---
echo "[2/6] Installing agents..."
mkdir -p "${CONFIG_DIR}/agents"
cp -r "${SOURCE_DIR}/agents/"* "${CONFIG_DIR}/agents/" 2>/dev/null && echo "  Done" || echo "  Nothing to install"

# --- Hooks ---
echo "[3/6] Installing hooks..."
mkdir -p "${CONFIG_DIR}/hooks"
cp -r "${SOURCE_DIR}/hooks/"* "${CONFIG_DIR}/hooks/" 2>/dev/null && echo "  Done" || echo "  Nothing to install"

# --- Commands ---
echo "[4/6] Installing commands..."
mkdir -p "${CONFIG_DIR}/command"
cp -r "${SOURCE_DIR}/commands/"* "${CONFIG_DIR}/command/" 2>/dev/null && echo "  Done" || echo "  Nothing to install"

# --- GSD Core ---
echo "[5/6] Installing GSD core..."
mkdir -p "${CONFIG_DIR}/get-shit-done"
cp -r "${SOURCE_DIR}/get-shit-done/"* "${CONFIG_DIR}/get-shit-done/" 2>/dev/null && echo "  Done" || echo "  Nothing to install"

# --- MCP Servers ---
echo "[6/6] Configuring MCP servers..."
if [ -f "${CONFIG_DIR}/opencode.json" ]; then
  echo "  Existing opencode.json found — MCP servers need manual merge"
  echo "  See config/opencode.json.example for the MCP block to add"
else
  mkdir -p "${CONFIG_DIR}"
  cp "${SOURCE_DIR}/config/opencode.json.example" "${CONFIG_DIR}/opencode.json"
  echo "  Created opencode.json with MCP servers"
fi

echo ""
echo "=== Done ==="
echo "Restart opencode to load new skills."
