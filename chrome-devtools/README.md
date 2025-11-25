# Chrome DevTools MCP Server - Docker Setup

Dockerized Chrome DevTools MCP server for browser automation and testing with Claude Code.

## Overview

This setup provides:
- Chrome DevTools MCP server running in a persistent Docker container
- Pre-installed Chrome browser via Playwright image
- Headless Chrome capabilities for automation
- Global Claude Code integration for all instances

## Quick Start

```bash
# Build and start the container
./scripts/start.sh

# Stop the container
./scripts/stop.sh

# Rebuild after updates
./scripts/rebuild.sh
```

## Installation

### Prerequisites

- Docker Desktop installed and running
- At least 4GB RAM allocated to Docker
- Sufficient disk space (~2GB for Chrome and dependencies)

### Setup Steps

1. **Start the container:**
   ```bash
   cd chrome-devtools
   ./scripts/start.sh
   ```

2. **Verify the setup:**
   ```bash
   docker logs chrome-devtools-mcp
   docker ps | grep chrome-devtools-mcp
   ```

3. **Test from Claude Code:**
   The global MCP configuration at `~/.claude/mcp.json` or `~/.claude/.mcp.json`
   should include:
   ```json
   {
     "mcpServers": {
       "chrome-devtools": {
         "command": "docker",
         "args": [
           "exec",
           "-i",
           "chrome-devtools-mcp",
           "npx",
           "chrome-devtools-mcp"
         ]
       }
     }
   }
   ```

## Architecture

This follows the same pattern as your Playwright MCP setup:

```
┌─────────────────────────────────────┐
│   Claude Code (any instance)        │
│                                     │
│  Uses global ~/.claude/mcp.json     │
└──────────────┬──────────────────────┘
               │
               │ docker exec
               │
┌──────────────▼──────────────────────┐
│   Docker Container                  │
│   ┌───────────────────────────┐    │
│   │  chrome-devtools-mcp      │    │
│   │  (npm package)            │    │
│   └───────────┬───────────────┘    │
│               │                     │
│   ┌───────────▼───────────────┐    │
│   │  Chrome Browser           │    │
│   │  (from Playwright image)  │    │
│   └───────────────────────────┘    │
└─────────────────────────────────────┘
```

## Container Details

- **Base Image:** `mcr.microsoft.com/playwright:v1.47.0-jammy`
- **Container Name:** `chrome-devtools-mcp`
- **Memory:** 2GB shared memory for Chrome
- **User:** `pwuser` (non-root)
- **Restart Policy:** `unless-stopped`

## Available Tools

The Chrome DevTools MCP server provides browser automation tools:

- Page navigation and interaction
- Screenshot capture
- Console log access
- Network request monitoring
- JavaScript execution
- And more...

See the [chrome-devtools-mcp documentation](https://www.npmjs.com/package/chrome-devtools-mcp) for full tool list.

## Management Commands

```bash
# Start the container
./scripts/start.sh

# Stop the container
./scripts/stop.sh

# Rebuild the container
./scripts/rebuild.sh

# View logs
docker logs -f chrome-devtools-mcp

# Check status
docker ps | grep chrome-devtools-mcp

# Enter container shell
docker exec -it chrome-devtools-mcp bash
```

## Troubleshooting

### Container won't start

```bash
# Check Docker is running
docker ps

# Check logs for errors
docker logs chrome-devtools-mcp

# Rebuild the container
./scripts/rebuild.sh
```

### Chrome crashes or hangs

```bash
# Restart the container
./scripts/stop.sh
./scripts/start.sh

# Check memory allocation
docker stats chrome-devtools-mcp
```

### MCP connection issues

```bash
# Test the connection manually
docker exec -i chrome-devtools-mcp npx chrome-devtools-mcp

# Verify global config
cat ~/.claude/mcp.json
cat ~/.claude/.mcp.json
```

## Comparison with Other MCP Servers

### Context7 Pattern (ephemeral):
```json
{
  "command": "docker",
  "args": ["run", "-i", "--rm", ...]
}
```
- Container starts and stops with each use
- Good for stateless operations

### Playwright/Chrome DevTools Pattern (persistent):
```json
{
  "command": "docker",
  "args": ["exec", "-i", "container-name", "npx", "command"]
}
```
- Container runs continuously
- Better for browser operations requiring state
- Faster startup for repeated operations

## Updating

To update to the latest version of chrome-devtools-mcp:

```bash
./scripts/rebuild.sh
```

This will pull the latest npm package and rebuild the container.

## Uninstallation

To completely remove the Chrome DevTools MCP server:

```bash
# Stop and remove container
docker-compose down

# Remove image
docker rmi chrome-devtools-mcp

# Remove directory
cd .. && rm -rf chrome-devtools

# Remove from global config
# Edit ~/.claude/mcp.json or ~/.claude/.mcp.json
```

## Security

- Chrome runs as non-root user (`pwuser`)
- Container is isolated from host filesystem
- No network ports exposed
- Communication only via Docker exec

## Resource Usage

- **Disk Space:** ~2GB (Playwright image + Chrome)
- **Memory:** ~2GB (shared memory for Chrome)
- **CPU:** Varies with browser workload

## Support

For issues with:
- **chrome-devtools-mcp package:** https://github.com/limonkufu/chrome-devtools-mcp
- **Docker:** https://docs.docker.com/
- **Claude Code:** https://docs.claude.com/
- **Playwright:** https://playwright.dev/
