# Playwright MCP Global Setup - Quick Start

## ✅ Status Check

```bash
# Is the container running?
docker ps --filter "name=playwright-mcp"
```

**Expected**: Container named `playwright-mcp` with status "Up"

## 🚀 Quick Commands

### Start Container
```bash
cd ~/Github_Projects/mcp_servers/playwright/
docker-compose up -d
```

### Stop Container
```bash
cd ~/Github_Projects/mcp_servers/playwright/
docker-compose down
```

### Restart Container
```bash
cd ~/Github_Projects/mcp_servers/playwright/
docker-compose restart
```

### View Logs
```bash
docker logs -f playwright-mcp
```

## 🔧 Global Configuration

**File**: `~/.claude/mcp.json`

```json
{
  "mcpServers": {
    "playwright": {
      "command": "docker",
      "args": ["exec", "-i", "playwright-mcp", "npx", "@playwright/mcp"]
    }
  }
}
```

✅ **Already configured** - no changes needed

## 🎯 Usage in Claude Code

Once the container is running, use Playwright MCP tools directly:

```
# In Claude Code conversation:
"Take a screenshot of https://example.com"
"Navigate to https://example.com and click the login button"
"Test the checkout flow on https://mysite.com"
```

## 🔍 Troubleshooting

### Container Not Running?
```bash
cd ~/Github_Projects/mcp_servers/playwright/
docker-compose up -d
```

### Claude Code Can't Connect?
1. Check container: `docker ps | grep playwright-mcp`
2. Test MCP: `docker exec -i playwright-mcp npx @playwright/mcp --version`
3. Restart Claude Code

### Need to Rebuild?
```bash
cd ~/Github_Projects/mcp_servers/playwright/
docker-compose up -d --build
```

## 📋 Key Facts

- ✅ **Auto-starts** with Docker Desktop
- ✅ **Global** to all Claude Code sessions
- ✅ **Persistent** container (not recreated each time)
- ✅ **Pre-configured** with Chrome, Firefox, and WebKit

## 📖 Full Documentation

See `GLOBAL_SETUP_GUIDE.md` for complete details.
