# Magic MCP Server

MCP server for UI component generation using 21st.dev patterns.

## Setup

```bash
# Build and start container
docker-compose up -d --build

# Verify container is running
docker ps | grep magic-mcp

# Test MCP server
docker exec -i magic-mcp npx @21st-dev/mcp
```

## Global Configuration

This server is configured in `~/.claude/.mcp.json`:

```json
{
  "magic": {
    "command": "docker",
    "args": ["exec", "-i", "magic-mcp", "npx", "@21st-dev/mcp"]
  }
}
```

## Usage

The Magic MCP server provides UI component generation from 21st.dev patterns. It's automatically available in all Claude Code instances.
