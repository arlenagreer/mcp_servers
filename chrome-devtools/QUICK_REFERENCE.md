# Chrome DevTools MCP - Quick Reference

## Quick Start

```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools
./scripts/start.sh
```

## Common Commands

### Container Management
```bash
./scripts/start.sh      # Start container
./scripts/stop.sh       # Stop container
./scripts/rebuild.sh    # Rebuild container
```

### Monitoring
```bash
docker logs -f chrome-devtools-mcp               # View logs
docker ps | grep chrome-devtools-mcp             # Check status
docker stats chrome-devtools-mcp                 # Resource usage
docker exec -it chrome-devtools-mcp bash         # Shell access
```

### Testing
```bash
# Test MCP server
docker exec -i chrome-devtools-mcp npx chrome-devtools-mcp

# Check config
cat ~/.claude/.mcp.json | grep -A 10 chrome-devtools
```

## Configuration

### Global MCP Config
Location: `~/.claude/.mcp.json`

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "docker",
      "args": ["exec", "-i", "chrome-devtools-mcp", "npx", "chrome-devtools-mcp"]
    }
  }
}
```

### Docker Compose
Location: `docker-compose.yml`

```yaml
services:
  chrome-devtools-mcp:
    container_name: chrome-devtools-mcp
    shm_size: 2gb              # Adjust for memory needs
    restart: unless-stopped
```

## Troubleshooting

### Container Issues
```bash
# Won't start
docker logs chrome-devtools-mcp
./scripts/rebuild.sh

# Memory issues
docker stats chrome-devtools-mcp
# Edit docker-compose.yml: shm_size: 4gb

# Chrome crashes
./scripts/stop.sh && ./scripts/start.sh
```

### MCP Connection Issues
```bash
# Verify container
docker ps | grep chrome-devtools-mcp

# Test manually
docker exec -i chrome-devtools-mcp npx chrome-devtools-mcp

# Check config
cat ~/.claude/.mcp.json
```

## Architecture

```
Claude Code → docker exec → chrome-devtools-mcp container → Chrome browser
```

Pattern: **Persistent** (container runs continuously)

## Resource Usage

| Resource | Amount |
|----------|--------|
| Disk | ~2GB |
| RAM | ~2GB |
| CPU | Variable |

## Update

```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/chrome-devtools
./scripts/rebuild.sh
```

## Uninstall

```bash
docker-compose down
docker rmi chrome-devtools-mcp
cd .. && rm -rf chrome-devtools
# Edit ~/.claude/.mcp.json to remove chrome-devtools
```

## Package Info

- **Name**: chrome-devtools-mcp
- **Base**: Playwright v1.47.0 image
- **Browser**: Chrome (headless)
- **User**: pwuser (non-root)

## Comparison

| Server | Pattern | Container |
|--------|---------|-----------|
| context7 | Ephemeral | New each time |
| playwright | Persistent | Long-running |
| **chrome-devtools** | **Persistent** | **Long-running** |

## Links

- [Full Setup Guide](./SETUP_GUIDE.md)
- [Implementation Summary](./IMPLEMENTATION_SUMMARY.md)
- [Package Documentation](https://www.npmjs.com/package/chrome-devtools-mcp)
- [Playwright Docs](https://playwright.dev/)
