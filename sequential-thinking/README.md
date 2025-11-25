# Sequential Thinking MCP Server

MCP server for complex multi-step reasoning and analysis.

## Setup

```bash
# Build and start container
docker-compose up -d --build

# Verify container is running
docker ps | grep sequential-thinking-mcp
```

## Global Configuration

This server is configured in `~/.claude/.mcp.json`:

```json
{
  "sequential-thinking": {
    "command": "docker",
    "args": [
      "run",
      "-i",
      "--rm",
      "-e",
      "MCP_TRANSPORT=stdio",
      "sequential-thinking-mcp:latest"
    ]
  }
}
```

## Usage

The Sequential Thinking MCP server provides structured multi-step reasoning capabilities. It's automatically available in all Claude Code instances.
