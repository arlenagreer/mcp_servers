# Playwright MCP Global Setup Guide

## Overview

This guide documents how to configure the Dockerized Playwright MCP server to work globally with Claude Code on macOS.

## Architecture

```
Claude Code → ~/.claude/mcp.json → docker exec → playwright-mcp container → @playwright/mcp
```

## Current Configuration

### 1. Global MCP Configuration

**Location**: `~/.claude/mcp.json`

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

### 2. Docker Container Setup

**Location**: `~/Github_Projects/mcp_servers/playwright/`

**Container Details**:
- **Name**: `playwright-mcp`
- **Image**: Built from local Dockerfile (based on `mcr.microsoft.com/playwright:v1.47.0-jammy`)
- **Restart Policy**: `unless-stopped` (auto-starts on system boot)
- **Status**: ✅ Running

**Files**:
- `Dockerfile` - Container image definition with @playwright/mcp pre-installed
- `docker-compose.yml` - Container orchestration configuration
- `mcp-wrapper.sh` - Helper script for container management

## Usage

### Starting/Stopping the Container

```bash
# Navigate to the playwright directory
cd ~/Github_Projects/mcp_servers/playwright/

# Start the container
docker-compose up -d

# Stop the container
docker-compose down

# View container status
docker ps --filter "name=playwright-mcp"

# View container logs
docker logs playwright-mcp

# Restart container
docker-compose restart
```

### Using with Claude Code

Once the container is running, Claude Code will automatically connect to it through the global MCP configuration. No additional setup is needed.

**Example usage in Claude Code**:
- Browser automation tasks
- Web scraping
- E2E testing
- Screenshot capture
- Performance testing

## Verification

### Check Container Status

```bash
docker ps --filter "name=playwright-mcp"
```

Expected output:
```
NAMES            STATUS          IMAGE
playwright-mcp   Up X minutes    playwright-playwright-mcp:latest
```

### Test MCP Server

```bash
docker exec -i playwright-mcp npx @playwright/mcp --version
```

Expected output: Version number of @playwright/mcp

### Test in Claude Code

1. Start Claude Code: `claude`
2. Type a command that uses Playwright MCP tools
3. Verify the connection works

## Automatic Startup

The container is configured with `restart: unless-stopped`, which means:
- ✅ Starts automatically when Docker starts
- ✅ Starts automatically after system reboot
- ❌ Does NOT restart if manually stopped with `docker-compose down`

### Enable Docker at System Startup (macOS)

If Docker Desktop doesn't start automatically:

1. Open Docker Desktop
2. Go to Settings → General
3. Enable "Start Docker Desktop when you log in"

## Troubleshooting

### Container Not Running

```bash
cd ~/Github_Projects/mcp_servers/playwright/
docker-compose up -d
```

### Container Exists But Won't Start

```bash
# View logs
docker logs playwright-mcp

# Rebuild container
docker-compose down
docker-compose up -d --build
```

### MCP Connection Issues in Claude Code

1. Verify container is running: `docker ps | grep playwright-mcp`
2. Test MCP server: `docker exec -i playwright-mcp npx @playwright/mcp --version`
3. Check global MCP config: `cat ~/.claude/mcp.json`
4. Restart Claude Code

### Permission Issues

If you see permission errors:

```bash
# Ensure you're in the Docker group (already done on macOS with Docker Desktop)
docker ps
```

### Container Memory Issues

Playwright browsers require significant memory. The container is configured with 2GB shared memory (`shm_size: 2gb`).

If you encounter memory issues:

```bash
# Check Docker Desktop settings
# Go to Settings → Resources → Advanced
# Ensure Memory is set to at least 4GB
```

## Maintenance

### Updating Playwright Version

1. Edit `Dockerfile` and update the base image version
2. Rebuild the container:

```bash
cd ~/Github_Projects/mcp_servers/playwright/
docker-compose down
docker-compose up -d --build
```

### Updating @playwright/mcp Package

The package is installed globally in the container. To update:

```bash
# Option 1: Rebuild container (recommended)
cd ~/Github_Projects/mcp_servers/playwright/
docker-compose up -d --build

# Option 2: Update in running container (temporary)
docker exec playwright-mcp npm update -g @playwright/mcp
```

### Cleaning Up Old Images

```bash
# Remove unused images
docker image prune

# Remove old Playwright images specifically
docker images | grep playwright
docker rmi <image-id>
```

## Security Considerations

1. **Container Isolation**: The container runs with `seccomp:unconfined` to allow browser functionality
2. **Network Access**: Container has full network access for browsing
3. **File System**: Limited volume mounts for security
4. **User**: Runs as `pwuser` (non-root) for browser execution

## Performance Tips

1. **Keep Container Running**: The container uses minimal resources when idle
2. **Shared Memory**: 2GB allocated for browser rendering
3. **Resource Limits**: Adjust in docker-compose.yml if needed

## Architecture Notes

### Why Docker Exec Instead of Docker Run?

The configuration uses `docker exec` against a persistent container instead of `docker run` for each invocation because:

1. **Faster Startup**: Container is already running, no startup delay
2. **State Persistence**: Browser cache and cookies persist between runs
3. **Resource Efficiency**: Single container instance for all MCP calls
4. **Reliability**: Container auto-restarts and survives system reboots

### Container Lifecycle

```
System Boot → Docker Desktop → playwright-mcp container
     ↓
Claude Code → MCP Call → docker exec → Running Container
```

## Quick Reference

```bash
# Start container
cd ~/Github_Projects/mcp_servers/playwright/ && docker-compose up -d

# Stop container
cd ~/Github_Projects/mcp_servers/playwright/ && docker-compose down

# Restart container
cd ~/Github_Projects/mcp_servers/playwright/ && docker-compose restart

# View logs
docker logs -f playwright-mcp

# Status check
docker ps --filter "name=playwright-mcp"

# Test MCP
docker exec -i playwright-mcp npx @playwright/mcp --version

# Rebuild
cd ~/Github_Projects/mcp_servers/playwright/ && docker-compose up -d --build
```

## Support

For issues specific to:
- **Docker setup**: Check Docker Desktop status and logs
- **MCP server**: Review container logs with `docker logs playwright-mcp`
- **Claude Code**: Verify `~/.claude/mcp.json` configuration
- **Playwright**: Check official Playwright documentation

## Summary

✅ **Container**: `playwright-mcp` running with auto-restart
✅ **Global Config**: `~/.claude/mcp.json` configured correctly
✅ **Location**: `~/Github_Projects/mcp_servers/playwright/`
✅ **Auto-Start**: Enabled via Docker Desktop
✅ **Status**: Ready for global Claude Code usage

The Dockerized Playwright MCP server is now configured globally and will be available to all Claude Code sessions on this machine.
