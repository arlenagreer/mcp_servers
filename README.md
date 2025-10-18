# Dockerized MCP Servers for Claude Code

This directory contains dockerized implementations of MCP (Model Context Protocol) servers for use with Claude Code.

## 📋 Table of Contents

- [Overview](#overview)
- [Quick Start](#quick-start)
- [Available Servers](#available-servers)
- [Configuration](#configuration)
- [Troubleshooting](#troubleshooting)
- [How It Works](#how-it-works)

## 🎯 Overview

These Docker containers provide isolated MCP server environments that Claude Code can connect to. Each server runs independently and communicates via stdio using the MCP protocol.

**Benefits:**
- ✅ Isolated environments (no npm/node conflicts)
- ✅ Consistent behavior across systems
- ✅ Easy to update and maintain
- ✅ Pre-installed dependencies

## 🚀 Quick Start

### Step 1: Start the Containers

```bash
# Start context7
cd context7
docker-compose up -d

# Start playwright
cd ../playwright
docker-compose up -d

# Verify they're running
docker ps | grep -E "context7|playwright"
```

### Step 2: Configure Claude Code

**Option A: Automatic (Recommended)**
```bash
python3 update_claude_config.py
```

**Option B: Manual**
Edit `~/.claude.json` and update the `mcpServers` section:

```json
{
  "mcpServers": {
    "context7": {
      "type": "stdio",
      "command": "/Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh",
      "args": [],
      "env": {}
    },
    "playwright": {
      "type": "stdio",
      "command": "/Users/arlenagreer/Github_Projects/mcp_servers/playwright/mcp-wrapper.sh",
      "args": [],
      "env": {}
    }
  }
}
```

### Step 3: Restart Claude Code

Restart Claude Code for changes to take effect.

### Step 4: Verify

In Claude Code, run:
```
/mcp
```

Both servers should show as **connected** ✓

## 📦 Available Servers

### Context7
**Purpose:** Official library documentation and best practices
**Docker Image:** `context7-mcp:latest`
**Container:** `context7-mcp`
**Status Check:** `docker logs context7-mcp`

**Features:**
- Access to official library documentation
- Code examples and best practices
- Framework-specific guidance

### Playwright
**Purpose:** Browser automation and testing
**Docker Image:** `playwright-playwright-mcp`
**Container:** `playwright-mcp`
**Status Check:** `docker logs playwright-mcp`

**Features:**
- Multi-browser support (Chrome, Firefox, WebKit)
- Screenshot and PDF generation
- Network request monitoring
- Page interaction and automation

## ⚙️ Configuration

### Environment Variables

#### Context7
If Context7 requires an API key, add it to `.claude.json`:

```json
"context7": {
  "env": {
    "CONTEXT7_API_KEY": "your-api-key-here"
  }
}
```

#### Playwright
No additional configuration required for basic usage.

### Port Mappings

By default, these servers use stdio and don't expose ports. If you need to expose ports for debugging:

Edit `docker-compose.yml`:
```yaml
ports:
  - "YOUR_PORT:CONTAINER_PORT"
```

## 🔧 Troubleshooting

### Common Issues

**Context7 shows as "failed":**
```bash
# Check container is running
docker ps | grep context7

# View logs
docker logs context7-mcp

# Restart if needed
cd context7
docker-compose restart
```

**Playwright not listed:**
- Verify configuration points to wrapper script
- Check container is running: `docker ps | grep playwright`

**"Permission denied" errors:**
```bash
chmod +x context7/mcp-wrapper.sh
chmod +x playwright/mcp-wrapper.sh
```

For detailed troubleshooting, see [TROUBLESHOOTING.md](./TROUBLESHOOTING.md)

## 🏗️ How It Works

### Architecture

```
Claude Code
    ↓ stdio
Wrapper Script (mcp-wrapper.sh)
    ↓ docker exec
Docker Container
    ↓
MCP Server Process
```

### The MCP Protocol

MCP (Model Context Protocol) uses JSON-RPC over stdio:
1. Claude Code sends JSON-RPC request via wrapper script
2. Wrapper forwards to container via `docker exec`
3. MCP server in container processes request
4. Response flows back through same chain

### Wrapper Scripts

The wrapper scripts (`mcp-wrapper.sh`) act as bridges:
- Forward stdin from Claude Code to container
- Forward stdout from container back to Claude Code
- Handle connection lifecycle
- Ensure proper user context (e.g., `pwuser` for Playwright)

### Why Docker exec Instead of Docker run?

- **docker run**: Creates a NEW container each time (wrong!)
- **docker exec**: Connects to EXISTING container (correct!)

The MCP protocol expects a persistent connection, so we must use `docker exec`.

## 📚 Documentation

- [FIX_SUMMARY.md](./FIX_SUMMARY.md) - Detailed fix explanation
- [TROUBLESHOOTING.md](./TROUBLESHOOTING.md) - Comprehensive troubleshooting guide

## 🛠️ Maintenance

### Updating Servers

```bash
# Pull latest images
cd context7
docker-compose pull
docker-compose up -d

cd ../playwright
docker-compose pull
docker-compose up -d
```

### Rebuilding from Scratch

```bash
cd context7
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Viewing Logs

```bash
# Follow logs in real-time
docker logs -f context7-mcp

# Last 50 lines
docker logs --tail 50 playwright-mcp
```

### Stopping Servers

```bash
# Stop but keep containers
docker-compose stop

# Stop and remove containers
docker-compose down

# Stop and remove containers + volumes
docker-compose down -v
```

## 📝 Notes

- Your `.claude.json` file is unusually large (22.6MB). Consider cleaning up old cache/history data.
- Containers are set to `restart: unless-stopped` for reliability
- Playwright requires significant memory (2GB shared memory configured)
- Context7 may require an API key depending on usage tier

## 🤝 Contributing

To add new MCP servers:
1. Create new directory: `mkdir new-server`
2. Add Dockerfile and docker-compose.yml
3. Create wrapper script: `new-server/mcp-wrapper.sh`
4. Update this README
5. Add configuration to `.claude.json`

## 📄 License

See individual MCP server licenses:
- Context7: Check @upstash/context7-mcp package
- Playwright: Apache 2.0 License

---

**Last Updated:** 2025-10-18
**Maintained By:** Arlen Greer
