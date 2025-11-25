# Gmail MCP Server

MCP server for Gmail operations with auto-authentication.

## Setup

```bash
# Build and start container
docker-compose up -d --build

# Verify container is running
docker ps | grep gmail-mcp

# Test MCP server (will initiate OAuth flow on first use)
docker exec -i gmail-mcp server-gmail-autoauth-mcp
```

## Global Configuration

This server is configured in `~/.claude/.mcp.json`:

```json
{
  "gmail": {
    "command": "docker",
    "args": ["exec", "-i", "gmail-mcp", "server-gmail-autoauth-mcp"]
  }
}
```

## Authentication

On first use, the server will initiate an OAuth authentication flow. Credentials are stored in the `./credentials` directory and persisted across container restarts.

## Usage

The Gmail MCP server provides email operations. It's automatically available in all Claude Code instances.
