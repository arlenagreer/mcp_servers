# Tavily MCP Server

MCP server for web search using Tavily API.

## Setup

1. Copy `.env.example` to `.env` and add your Tavily API key:
```bash
cp .env.example .env
# Edit .env and add your TAVILY_API_KEY
```

2. Build and start container:
```bash
docker-compose up -d --build
```

3. Verify container is running:
```bash
docker ps | grep tavily-mcp
```

## Global Configuration

This server is configured in `~/.claude/.mcp.json`:

```json
{
  "tavily": {
    "command": "docker",
    "args": [
      "run",
      "-i",
      "--rm",
      "-e",
      "TAVILY_API_KEY=your_key",
      "-e",
      "MCP_TRANSPORT=stdio",
      "tavily-mcp:latest"
    ]
  }
}
```

## Usage

The Tavily MCP server provides web search capabilities. It's automatically available in all Claude Code instances.
