#!/bin/bash

# Playwright MCP Server - Rebuild Script

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

cd "$PROJECT_DIR"

echo "🔨 Rebuilding Playwright MCP Server..."

# Stop the container if running
if docker ps --format '{{.Names}}' | grep -q '^playwright-mcp$'; then
    echo "🛑 Stopping running container..."
    docker-compose stop
fi

# Remove the container
if docker ps -a --format '{{.Names}}' | grep -q '^playwright-mcp$'; then
    echo "🗑️  Removing existing container..."
    docker-compose rm -f
fi

# Rebuild and start
echo "🏗️  Building new image and starting container..."
docker-compose up -d --build

# Wait for startup
sleep 2

# Check status
echo ""
echo "📊 Container Status:"
docker ps --filter name=playwright-mcp --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo ""
echo "✅ Rebuild complete! Server is ready."
