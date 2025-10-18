#!/bin/bash

# Playwright MCP Server - Start Script

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

cd "$PROJECT_DIR"

echo "🚀 Starting Playwright MCP Server..."

# Check if container exists
if docker ps -a --format '{{.Names}}' | grep -q '^playwright-mcp$'; then
    echo "📦 Container exists, checking status..."

    # Check if it's running
    if docker ps --format '{{.Names}}' | grep -q '^playwright-mcp$'; then
        echo "✅ Container is already running"
    else
        echo "▶️  Starting existing container..."
        docker-compose start
        echo "✅ Container started"
    fi
else
    echo "🏗️  Building and creating container..."
    docker-compose up -d --build
    echo "✅ Container created and started"
fi

# Wait a moment for the container to be ready
sleep 2

# Check container health
echo ""
echo "📊 Container Status:"
docker ps --filter name=playwright-mcp --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo ""
echo "✅ Playwright MCP Server is ready!"
echo ""
echo "📝 Usage:"
echo "  - Open Claude Code (any instance will connect automatically)"
echo "  - Use Playwright MCP tools for browser automation"
echo "  - Supports Chrome, Firefox, and WebKit browsers"
echo ""
echo "🔧 Management:"
echo "  - View logs: docker logs -f playwright-mcp"
echo "  - Stop server: ./scripts/stop.sh"
echo "  - Rebuild: ./scripts/rebuild.sh"
