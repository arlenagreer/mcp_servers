# Morphllm Fast Apply MCP Server

MCP server for efficient pattern-based code transformations.

## Setup

```bash
# Build and start container
docker-compose up -d --build

# Verify container is running
docker ps | grep morphllm-fast-apply-mcp
```

## Global Configuration

This server is configured in `~/.claude/.mcp.json`:

```json
{
  "morphllm-fast-apply": {
    "command": "docker",
    "args": [
      "run",
      "-i",
      "--rm",
      "-e",
      "MCP_TRANSPORT=stdio",
      "morphllm-fast-apply-mcp:latest"
    ]
  }
}
```

## Usage

The Morphllm Fast Apply MCP server provides efficient multi-file pattern application. It's automatically available in all Claude Code instances.
