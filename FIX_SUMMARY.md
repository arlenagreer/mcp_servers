# MCP Server Docker Configuration Fix

## Problem Diagnosis

### Context7 Issue
- **Status**: Failed
- **Root Cause**: `.claude.json` configuration uses `docker run` instead of `docker exec`
- **Impact**: Creates new container instances instead of using the running container

### Playwright Issue
- **Status**: Not displayed
- **Root Cause**: `.claude.json` configuration points to `npx @playwright/mcp@latest` instead of dockerized container
- **Impact**: Tries to use npm package (not your Docker container)

## Solution Implemented

Created wrapper scripts that properly communicate with running containers:
- `/Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh`
- `/Users/arlenagreer/Github_Projects/mcp_servers/playwright/mcp-wrapper.sh`

## Required Configuration Changes

You need to update `/Users/arlenagreer/.claude.json` to use the wrapper scripts.

### Current Configuration (INCORRECT):
```json
{
  "mcpServers": {
    "context7": {
      "type": "stdio",
      "command": "docker",
      "args": ["run", "--rm", "-i", "context7-mcp:latest"],
      "env": {}
    },
    "playwright": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@playwright/mcp@latest"],
      "env": {}
    }
  }
}
```

### Corrected Configuration (USE THIS):
```json
{
  "mcpServers": {
    "context7": {
      "type": "stdio",
      "command": "/Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh",
      "args": [],
      "env": {
        "CONTEXT7_API_KEY": "YOUR_API_KEY_HERE"
      }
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

## Manual Steps Required

**IMPORTANT**: The `.claude.json` file is too large (22.6MB!) for me to edit directly.

### Option 1: Edit Manually (Recommended)
1. Open `/Users/arlenagreer/.claude.json` in a text editor
2. Find the `"mcpServers"` section
3. Replace the `context7` and `playwright` entries with the corrected configuration above
4. Save the file
5. Restart Claude Code

### Option 2: Use Command Line
Run these commands carefully:

```bash
# Backup first!
cp ~/.claude.json ~/.claude.json.backup

# Create a small script to update the config
cat > /tmp/update_mcp.py << 'PYTHON'
import json

with open('/Users/arlenagreer/.claude.json', 'r') as f:
    config = json.load(f)

config['mcpServers']['context7'] = {
    "type": "stdio",
    "command": "/Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh",
    "args": [],
    "env": {}
}

config['mcpServers']['playwright'] = {
    "type": "stdio",
    "command": "/Users/arlenagreer/Github_Projects/mcp_servers/playwright/mcp-wrapper.sh",
    "args": [],
    "env": {}
}

with open('/Users/arlenagreer/.claude.json', 'w') as f:
    json.dump(config, f, indent=2)

print("Configuration updated successfully!")
PYTHON

# Run the update script
python3 /tmp/update_mcp.py
```

## Verification Steps

After making the changes:

1. **Restart Claude Code**
2. Run `/mcp` command
3. Both `context7` and `playwright` should show as "connected" ✓
4. Test context7: Ask it to look up documentation for a library
5. Test playwright: Try taking a screenshot of a webpage

## Environment Variables

If Context7 requires an API key, add it to the environment section:
```json
"env": {
  "CONTEXT7_API_KEY": "your-actual-api-key-here"
}
```

## Troubleshooting

If issues persist:

1. **Check containers are running:**
   ```bash
   docker ps | grep -E "context7|playwright"
   ```

2. **Test wrapper scripts directly:**
   ```bash
   echo '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{}}' | /Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh
   ```

3. **Check Docker logs:**
   ```bash
   docker logs context7-mcp
   docker logs playwright-mcp
   ```

4. **Restart containers if needed:**
   ```bash
   cd /Users/arlenagreer/Github_Projects/mcp_servers/context7
   docker-compose restart

   cd /Users/arlenagreer/Github_Projects/mcp_servers/playwright
   docker-compose restart
   ```

## Why This Works

- **MCP Protocol**: Requires stdio communication with a persistent process
- **Docker exec**: Connects to existing container and runs command inside it
- **Wrapper Scripts**: Act as a bridge, forwarding stdin/stdout between Claude Code and container
- **Correct User**: Playwright runs as `pwuser` for browser security

## Next Steps

1. Update `.claude.json` with the corrected configuration (use Python script or manual edit)
2. Restart Claude Code
3. Verify both MCP servers show as connected
4. Test functionality

---

**Note**: Your `.claude.json` file is unusually large (22.6MB). You may want to investigate why it's so large - it might contain cached data that could be cleaned up.
