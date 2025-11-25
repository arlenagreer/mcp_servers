# Chrome DevTools MCP Server - Complete Setup Guide

## Overview

This guide walks through setting up the Chrome DevTools MCP server in a Docker container that all Claude Code instances can access globally.

## Architecture

```
┌─────────────────────────────────────────────────────┐
│        Claude Code (All Instances)                  │
│                                                      │
│  Global Config: ~/.claude/.mcp.json                 │
└──────────────────┬──────────────────────────────────┘
                   │
                   │ docker exec
                   │
┌──────────────────▼──────────────────────────────────┐
│   Persistent Docker Container                       │
│   Name: chrome-devtools-mcp                         │
│                                                      │
│   ┌────────────────────────────────────────┐       │
│   │  chrome-devtools-mcp                   │       │
│   │  (npm package)                         │       │
│   └────────────┬───────────────────────────┘       │
│                │                                     │
│   ┌────────────▼───────────────────────────┐       │
│   │  Chrome Browser                        │       │
│   │  (via Playwright image)                │       │
│   └────────────────────────────────────────┘       │
└─────────────────────────────────────────────────────┘
```

## Setup Steps

### 1. Build and Start the Container

```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools
./scripts/start.sh
```

This will:
- Build the Docker image with Chrome and chrome-devtools-mcp
- Start a persistent container named `chrome-devtools-mcp`
- Keep the container running in the background

### 2. Verify the Container

```bash
# Check container is running
docker ps | grep chrome-devtools-mcp

# Should show:
# chrome-devtools-mcp   Up X minutes   ...

# Test the MCP server
docker exec -i chrome-devtools-mcp npx chrome-devtools-mcp
```

### 3. Global Configuration (Already Done!)

The configuration has been added to `~/.claude/.mcp.json`:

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

### 4. Test from Claude Code

1. Open any Claude Code instance
2. The chrome-devtools MCP tools should be available automatically
3. No per-project configuration needed!

## Container Management

### Start Container
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools
./scripts/start.sh
```

### Stop Container
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools
./scripts/stop.sh
```

### Rebuild Container (After Updates)
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools
./scripts/rebuild.sh
```

### View Logs
```bash
docker logs -f chrome-devtools-mcp
```

### Container Shell Access
```bash
docker exec -it chrome-devtools-mcp bash
```

## Pattern Comparison

You now have three MCP servers with two different patterns:

### Pattern 1: Ephemeral (Context7)
```json
{
  "command": "docker",
  "args": ["run", "-i", "--rm", ...]
}
```
- Container starts fresh each time
- Removed after use (`--rm`)
- Good for stateless operations

### Pattern 2: Persistent (Playwright, Chrome DevTools)
```json
{
  "command": "docker",
  "args": ["exec", "-i", "container-name", "npx", "package"]
}
```
- Container runs continuously
- Faster for repeated operations
- Better for browser operations that need state

## Why Persistent for Chrome DevTools?

Chrome DevTools MCP benefits from the persistent pattern because:
1. **Startup Time**: Chrome browser takes time to initialize
2. **Browser State**: Can maintain browser sessions across operations
3. **Resource Efficiency**: No overhead of starting/stopping Chrome repeatedly
4. **Session Management**: Better handling of browser context and state

## Directory Structure

```
/Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools/
├── Dockerfile              # Container definition
├── docker-compose.yml      # Container orchestration
├── README.md              # Basic documentation
├── SETUP_GUIDE.md         # This file
└── scripts/
    ├── start.sh           # Start container
    ├── stop.sh            # Stop container
    └── rebuild.sh         # Rebuild container
```

## Troubleshooting

### Container won't start
```bash
# Check Docker is running
docker ps

# Check for errors
docker logs chrome-devtools-mcp

# Remove and rebuild
docker-compose down
./scripts/rebuild.sh
```

### Chrome DevTools not available in Claude Code
```bash
# Verify container is running
docker ps | grep chrome-devtools-mcp

# Test MCP server manually
docker exec -i chrome-devtools-mcp npx chrome-devtools-mcp

# Check global config
cat ~/.claude/.mcp.json | grep -A 10 chrome-devtools

# Restart Claude Code
```

### Memory Issues
```bash
# Check container memory usage
docker stats chrome-devtools-mcp

# If needed, increase shared memory in docker-compose.yml:
# shm_size: 4gb  # Increase from 2gb
```

### Chrome Crashes
```bash
# Restart container
./scripts/stop.sh
./scripts/start.sh

# Check logs for crash details
docker logs chrome-devtools-mcp | grep -i error
```

## Updates

To update to the latest chrome-devtools-mcp:

```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools
./scripts/rebuild.sh
```

## Uninstall

To completely remove:

```bash
# Stop and remove container
cd /Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools
docker-compose down

# Remove image
docker rmi chrome-devtools-mcp

# Remove directory
cd ..
rm -rf chrome-devtools

# Edit ~/.claude/.mcp.json to remove chrome-devtools entry
```

## Integration with Other MCP Servers

All your MCP servers in global config:

1. **tavily** - Web search (npx)
2. **task-master-ai** - Task management (npx)
3. **gmail** - Email operations (local binary)
4. **context7** - Documentation search (Docker ephemeral)
5. **playwright** - Browser automation (Docker persistent)
6. **chrome-devtools** - Browser DevTools (Docker persistent)

## Security Notes

- Container runs as non-root user (`pwuser`)
- No network ports exposed
- Isolated from host filesystem
- Communication only via Docker exec
- Chrome runs in sandboxed environment

## Resource Requirements

- **Disk**: ~2GB (Playwright image + Chrome)
- **RAM**: 2-4GB (2GB shared memory + overhead)
- **CPU**: Varies with browser workload

## Next Steps

1. Start the container: `./scripts/start.sh`
2. Open Claude Code
3. Chrome DevTools MCP tools will be available automatically
4. No per-project configuration needed

## Support Resources

- Chrome DevTools MCP: https://www.npmjs.com/package/chrome-devtools-mcp
- Playwright: https://playwright.dev/
- Docker: https://docs.docker.com/
- Claude Code: https://docs.claude.com/
