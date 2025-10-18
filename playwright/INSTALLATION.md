# Playwright MCP Server - Installation Guide

## Quick Start

```bash
cd ~/Github_Projects/mcp_servers/playwright
./scripts/start.sh
```

That's it! The Playwright MCP server is now running and all Claude Code instances will automatically connect to it.

## What Was Installed

### 1. Docker Container
- **Name**: `playwright-mcp`
- **Image**: Based on `mcr.microsoft.com/playwright:v1.47.0-jammy`
- **Browsers**: Chrome, Firefox, WebKit (all headless)
- **Memory**: 2GB shared memory for browser operations
- **Restart**: Automatically restarts unless stopped

### 2. Global MCP Configuration
The configuration was added to `~/.claude/.mcp.json`:

```json
{
  "mcpServers": {
    "playwright": {
      "command": "docker",
      "args": [
        "exec",
        "-i",
        "playwright-mcp",
        "npx",
        "@playwright/mcp"
      ]
    }
  }
}
```

This means:
- **All Claude Code instances** automatically connect to this server
- **No per-project setup** required
- **Single source of truth** for browser automation

## Verifying Installation

### 1. Check Container Status
```bash
docker ps | grep playwright-mcp
```

Expected output:
```
playwright-mcp   Up X minutes (healthy)
```

### 2. Test MCP Connection
```bash
docker exec -i playwright-mcp npx @playwright/mcp <<< '{"jsonrpc":"2.0","method":"tools/list","id":1}' | head -5
```

Should return JSON listing available tools.

### 3. Check Claude Code Connection
Open any Claude Code instance and check that `mcp__playwright__*` tools are available.

## Directory Structure

```
playwright/
├── Dockerfile              # Container definition
├── docker-compose.yml      # Container orchestration
├── README.md              # Complete documentation
├── INSTALLATION.md        # This file
├── .gitignore             # Git ignore rules
└── scripts/
    ├── start.sh           # Start the server
    ├── stop.sh            # Stop the server
    └── rebuild.sh         # Rebuild and restart
```

## Management Commands

### Start Server
```bash
cd playwright
./scripts/start.sh
```

### Stop Server
```bash
cd playwright
./scripts/stop.sh
```

### Restart/Rebuild Server
```bash
cd playwright
./scripts/rebuild.sh
```

### View Logs
```bash
docker logs -f playwright-mcp
```

### Check Resource Usage
```bash
docker stats playwright-mcp
```

## How It Works

1. **Docker Container**:
   - Runs continuously in the background
   - Contains Playwright MCP server and browsers
   - Executes browser automation commands

2. **Global Configuration**:
   - `~/.claude/.mcp.json` tells Claude Code how to connect
   - Uses `docker exec` to communicate with the container
   - Works for all Claude Code instances system-wide

3. **Claude Code Integration**:
   - Claude Code reads global MCP config on startup
   - Connects to Playwright server automatically
   - Makes `mcp__playwright__*` tools available

## Differences from Chrome DevTools MCP

Note: Claude Code has a built-in Chrome DevTools MCP (`mcp__chrome-devtools__*` tools). This Playwright MCP setup is different:

- **Playwright MCP**: Dockerized, local, supports multiple browsers (Chrome, Firefox, WebKit)
- **Chrome DevTools MCP**: Native Claude Code integration, Chrome only

Both can coexist and serve different purposes.

## Updating

To update to the latest version:

```bash
cd playwright
./scripts/rebuild.sh
```

This will:
1. Stop the current container
2. Pull the latest Playwright image
3. Install the latest `@playwright/mcp` package
4. Start the updated container

## Troubleshooting

### Container not starting
```bash
# Check Docker Desktop is running
open -a Docker

# View container logs
docker logs playwright-mcp

# Rebuild from scratch
cd playwright
./scripts/rebuild.sh
```

### MCP not connecting
```bash
# Verify global config exists
cat ~/.claude/.mcp.json | grep playwright

# Test connection manually
docker exec -i playwright-mcp npx @playwright/mcp

# Restart Claude Code to reload MCP config
```

### Browser errors
```bash
# Check available memory
docker stats playwright-mcp

# Browser needs at least 2GB - check docker-compose.yml:
# shm_size: 2gb

# Restart container
cd playwright
./scripts/stop.sh
./scripts/start.sh
```

## Uninstalling

To completely remove the Playwright MCP server:

```bash
# 1. Stop and remove container
cd playwright
docker-compose down

# 2. Remove Docker image
docker rmi playwright-playwright-mcp

# 3. Remove from global MCP config
# Edit ~/.claude/.mcp.json and remove the "playwright" section

# 4. (Optional) Remove directory
cd ..
rm -rf playwright
```

## Next Steps

- **Read the README**: Full documentation at `playwright/README.md`
- **Try it out**: Open Claude Code and use Playwright tools
- **Check examples**: See available tools and their capabilities

## Support

- **Playwright MCP**: https://github.com/microsoft/playwright
- **MCP Protocol**: https://modelcontextprotocol.io/
- **Claude Code**: https://docs.claude.com/
