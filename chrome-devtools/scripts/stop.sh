#!/bin/bash

# Chrome DevTools MCP Server - Stop Script

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

cd "$PROJECT_DIR"

echo "🛑 Stopping Chrome DevTools MCP Server..."

if docker ps --format '{{.Names}}' | grep -q '^chrome-devtools-mcp$'; then
    docker-compose stop
    echo "✅ Container stopped"
else
    echo "ℹ️  Container is not running"
fi

echo ""
echo "📊 Container Status:"
docker ps -a --filter name=chrome-devtools-mcp --format "table {{.Names}}\t{{.Status}}"

echo ""
echo "🔧 To start again: ./scripts/start.sh"
echo "🔧 To remove completely: docker-compose down"
