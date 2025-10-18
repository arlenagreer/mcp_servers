# Playwright MCP Server - Docker Setup

This directory contains a Dockerized Playwright MCP server for browser automation with Claude Code.

## Overview

This setup provides:
- Playwright MCP server running in a Docker container
- Pre-installed Chrome, Firefox, and WebKit browsers
- Full browser automation capabilities for testing and interaction
- Automatic startup with Docker Compose

## Directory Structure

```
playwright/
├── Dockerfile              # Container image definition
├── docker-compose.yml      # Container orchestration
├── README.md              # This file
└── scripts/
    ├── start.sh           # Start the container
    ├── stop.sh            # Stop the container
    └── rebuild.sh         # Rebuild and restart
```

## Installation

### Prerequisites

- Docker Desktop installed and running
- Sufficient disk space (~2GB for Chrome and dependencies)
- At least 4GB RAM allocated to Docker

### Setup Steps

1. **Build and start the container:**
   ```bash
   cd playwright
   ./scripts/start.sh
   ```

2. **Configure Claude Code:**

   The global MCP configuration has been updated at:
   `~/.claude/config/mcp.json`

   All Claude Code instances will automatically connect to this local server.

3. **Verify the setup:**
   ```bash
   docker logs chrome-devtools-mcp
   ```

## Usage

### Starting the Server

```bash
cd playwright
./scripts/start.sh
```

### Stopping the Server

```bash
cd playwright
./scripts/stop.sh
```

### Rebuilding After Updates

```bash
cd playwright
./scripts/rebuild.sh
```

### Viewing Logs

```bash
docker logs -f chrome-devtools-mcp
```

## How It Works

1. **Docker Container:**
   - Runs Node.js 20 with Chrome browser pre-installed
   - Executes the Chrome DevTools MCP server
   - Configured for headless browser automation

2. **Claude Code Integration:**
   - Global MCP config connects to the container via Docker exec
   - All Claude Code instances share this single server
   - No per-project configuration needed

3. **Chrome Browser:**
   - Runs in headless mode inside the container
   - Provides full DevTools Protocol access
   - Supports automation, testing, and performance analysis

## Available Tools

The Playwright MCP server provides these browser automation tools:

- `browser_navigate` - Navigate to URLs
- `browser_click` - Click elements with modifiers
- `browser_type` - Type text into inputs (fast or slow)
- `browser_snapshot` - Take accessibility snapshots
- `browser_screenshot` - Capture screenshots (full page or elements)
- `browser_console_messages` - Get console logs
- `browser_network_requests` - Monitor network activity
- `browser_evaluate` - Execute JavaScript in browser context
- `browser_fill_form` - Fill multiple form fields
- `browser_handle_dialog` - Handle dialogs (alert, confirm, prompt)
- `browser_tabs` - Manage browser tabs
- `browser_drag` - Drag and drop operations
- `browser_hover` - Hover over elements
- `browser_press_key` - Keyboard input
- `browser_wait_for` - Wait for conditions
- `browser_file_upload` - Upload files
- `browser_select_option` - Select dropdown options
- `browser_navigate_back` - Browser navigation
- `browser_close` - Close browser
- `browser_resize` - Resize browser window
- `browser_install` - Install browsers if needed

## Troubleshooting

### Container won't start

```bash
# Check Docker is running
docker ps

# Check logs for errors
docker logs playwright-mcp

# Rebuild the container
./scripts/rebuild.sh
```

### Browser crashes or hangs

```bash
# Restart the container
./scripts/stop.sh
./scripts/start.sh

# Check memory allocation (needs at least 2GB)
docker stats playwright-mcp
```

### MCP connection issues

```bash
# Test the connection manually
docker exec -i playwright-mcp npx @playwright/mcp

# Verify global config
cat ~/.claude/.mcp.json
```

## Architecture

```
┌─────────────────────────────────────┐
│   Claude Code (any instance)        │
│                                     │
│  Uses global ~/.claude/.mcp.json    │
└──────────────┬──────────────────────┘
               │
               │ docker exec
               │
┌──────────────▼──────────────────────┐
│   Docker Container                  │
│   ┌───────────────────────────┐    │
│   │  Playwright MCP           │    │
│   │  Server                   │    │
│   └───────────┬───────────────┘    │
│               │                     │
│   ┌───────────▼───────────────┐    │
│   │  Browsers (Headless):     │    │
│   │  - Chrome                 │    │
│   │  - Firefox                │    │
│   │  - WebKit                 │    │
│   └───────────────────────────┘    │
└─────────────────────────────────────┘
```

## Security Notes

- Browsers run as a non-root user (pwuser) inside the container
- Container is isolated from host filesystem
- No ports exposed to the network
- Communication only via Docker exec
- Supports Chrome, Firefox, and WebKit for cross-browser testing

## Resource Usage

- **Disk Space:** ~2GB
- **Memory:** ~2GB (configurable in docker-compose.yml)
- **CPU:** Varies with workload

## Updates

To update to the latest version:

```bash
cd playwright
./scripts/rebuild.sh
```

## Uninstallation

To completely remove:

```bash
# Stop and remove container
cd playwright
docker-compose down

# Remove image
docker rmi playwright-playwright-mcp

# Remove global config entry (manual step)
# Edit ~/.claude/.mcp.json and remove the "playwright" section
```

## Support

For issues with:
- **Chrome DevTools MCP:** https://github.com/modelcontextprotocol/servers
- **Docker:** https://docs.docker.com/
- **Claude Code:** https://docs.claude.com/
