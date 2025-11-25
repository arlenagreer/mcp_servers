# Serena MCP Server

MCP server for semantic code understanding and session persistence.

## Setup

```bash
# Build and start container
docker-compose up -d --build

# Verify container is running
docker ps | grep serena-mcp

# Test MCP server
docker exec -i serena-mcp npx serena-mcp
```

## Global Configuration

This server is configured in `~/.claude/.mcp.json`:

```json
{
  "serena": {
    "command": "docker",
    "args": ["exec", "-i", "serena-mcp", "npx", "serena-mcp"]
  }
}
```

## Data Persistence

Session data and semantic analysis results are stored in the `./data` directory and persisted across container restarts.

## Usage

The Serena MCP server provides semantic code understanding and project memory. It's automatically available in all Claude Code instances.
