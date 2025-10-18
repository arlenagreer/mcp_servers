# Context7 MCP Server - Docker Installation

This directory contains a Dockerized setup for running the Context7 MCP (Model Context Protocol) server locally.

## What is Context7?

Context7 is an MCP server that provides up-to-date code documentation for LLMs and AI code editors. It helps AI assistants access accurate, current documentation for libraries and frameworks.

## Prerequisites

- Docker Desktop installed and running
- Context7 API key (get one from [context7.com/dashboard](https://context7.com/dashboard))

## Quick Start

### 1. Get Your API Key

1. Visit [https://context7.com/dashboard](https://context7.com/dashboard)
2. Create an account or sign in
3. Copy your API key

### 2. Configure Environment

```bash
# Copy the example environment file
cp .env.example .env

# Edit .env and add your API key
# CONTEXT7_API_KEY=your_actual_api_key_here
```

### 3. Build and Run

```bash
# Build the Docker image
docker-compose build

# Run the container
docker-compose up -d

# Check logs
docker-compose logs -f
```

## Usage with Claude Code

To use this Docker container with Claude Code, update your `.mcp.json` configuration:

### Option 1: Using Docker Compose

```json
{
  "mcpServers": {
    "context7": {
      "command": "docker",
      "args": [
        "compose",
        "-f",
        "/Users/arlenagreer/Github_Projects/mcp_servers/context7/docker-compose.yml",
        "run",
        "--rm",
        "context7-mcp"
      ],
      "env": {
        "MCP_TRANSPORT": "stdio"
      }
    }
  }
}
```

### Option 2: Using Docker Run Directly

First, build the image:
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/context7
docker build -t context7-mcp:latest .
```

Then configure `.mcp.json`:
```json
{
  "mcpServers": {
    "context7": {
      "command": "docker",
      "args": [
        "run",
        "-i",
        "--rm",
        "-e",
        "CONTEXT7_API_KEY=your_api_key_here",
        "-e",
        "MCP_TRANSPORT=stdio",
        "context7-mcp:latest"
      ]
    }
  }
}
```

### Option 3: Using Official Docker Image

```json
{
  "mcpServers": {
    "context7": {
      "command": "docker",
      "args": [
        "run",
        "-i",
        "--rm",
        "-e",
        "CONTEXT7_API_KEY=your_api_key_here",
        "-e",
        "MCP_TRANSPORT=stdio",
        "mcp/context7@sha256:1174e6a29634a83b2be93ac1fefabf63265f498c02c72201fe3464e687dd8836"
      ]
    }
  }
}
```

## Docker Commands

### Build the Image
```bash
docker-compose build
```

### Start the Container
```bash
docker-compose up -d
```

### Stop the Container
```bash
docker-compose down
```

### View Logs
```bash
docker-compose logs -f
```

### Rebuild and Restart
```bash
docker-compose down
docker-compose build
docker-compose up -d
```

### Enter Container Shell (for debugging)
```bash
docker-compose exec context7-mcp sh
```

## Features

- **Up-to-date Documentation**: Access current library and framework documentation
- **Library Resolution**: Resolve library IDs and retrieve documentation
- **AI Integration**: Works seamlessly with Claude Code and other MCP clients
- **Lightweight**: Alpine-based image for minimal size
- **Easy Updates**: Simple rebuild process to get latest version

## Troubleshooting

### Container Won't Start
- Ensure Docker Desktop is running
- Check that port isn't already in use
- Verify API key is set in `.env` file

### API Key Issues
- Verify your API key is correct at [context7.com/dashboard](https://context7.com/dashboard)
- Ensure no extra spaces in `.env` file
- Check environment variable is being passed: `docker-compose config`

### Connection Issues
- Ensure `MCP_TRANSPORT=stdio` is set
- Check Docker logs: `docker-compose logs -f`
- Restart Claude Code after configuration changes

### Update to Latest Version
```bash
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

## Architecture

```
┌─────────────────┐
│   Claude Code   │
│   (MCP Client)  │
└────────┬────────┘
         │ stdio
         ▼
┌─────────────────┐
│ Docker Container│
│  context7-mcp   │
│   (Node 18)     │
└────────┬────────┘
         │ HTTPS
         ▼
┌─────────────────┐
│  Context7 API   │
│ (Documentation) │
└─────────────────┘
```

## Environment Variables

| Variable | Required | Description |
|----------|----------|-------------|
| `CONTEXT7_API_KEY` | Yes | Your Context7 API key |
| `MCP_TRANSPORT` | Yes | Transport protocol (should be `stdio`) |

## Package Information

- **Package**: `@upstash/context7-mcp`
- **Node Version**: 18+
- **Base Image**: `node:18-alpine`
- **Latest Version**: Updates automatically on rebuild

## Additional Resources

- [Context7 Documentation](https://context7.com)
- [MCP Protocol Specification](https://github.com/modelcontextprotocol/specification)
- [Context7 GitHub Repository](https://github.com/upstash/context7)

## License

This Docker setup is provided as-is. The Context7 MCP server is maintained by Upstash.
