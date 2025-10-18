#!/bin/bash

# Playwright MCP Server - Stop Script

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

cd "$PROJECT_DIR"

echo "🛑 Stopping Playwright MCP Server..."

if docker ps --format '{{.Names}}' | grep -q '^playwright-mcp$'; then
    docker-compose stop
    echo "✅ Container stopped"
else
    echo "ℹ️  Container is not running"
fi

echo ""
echo "📝 To start again: ./scripts/start.sh"
