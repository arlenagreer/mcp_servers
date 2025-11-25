#!/bin/bash

# Chrome DevTools MCP Server - Rebuild Script

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

cd "$PROJECT_DIR"

echo "🔄 Rebuilding Chrome DevTools MCP Server..."

# Stop and remove existing container
if docker ps -a --format '{{.Names}}' | grep -q '^chrome-devtools-mcp$'; then
    echo "🛑 Stopping and removing existing container..."
    docker-compose down
fi

# Rebuild and start
echo "🏗️  Rebuilding container..."
docker-compose up -d --build

# Wait for startup
sleep 2

# Check status
echo ""
echo "📊 Container Status:"
docker ps --filter name=chrome-devtools-mcp --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo ""
echo "✅ Chrome DevTools MCP Server rebuilt and started!"
