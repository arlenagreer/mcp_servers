# MCP Docker Configuration Troubleshooting Guide

## Quick Diagnosis

Run this command to check your setup:
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers
./diagnosis.sh
```

## Common Issues and Solutions

### Issue 1: Context7 Shows as "Failed"

**Symptoms:**
- Context7 appears in `/mcp` list but shows red "failed" status
- Error in logs about connection refused or container not found

**Root Cause:**
- `.claude.json` using `docker run` instead of `docker exec`
- Creates new container instance instead of connecting to existing one

**Solution:**
```bash
# Run the configuration update script
python3 /Users/arlenagreer/Github_Projects/mcp_servers/update_claude_config.py

# Restart Claude Code
```

### Issue 2: Playwright Not Listed

**Symptoms:**
- Playwright doesn't appear at all in `/mcp` list
- Only shows chrome-devtools instead

**Root Cause:**
- `.claude.json` pointing to npm package instead of Docker container

**Solution:**
Same as Issue 1 - run the update script.

### Issue 3: "Container Not Running"

**Symptoms:**
- Error: "Cannot connect to the Docker daemon"
- Error: "No such container: context7-mcp"

**Check Status:**
```bash
docker ps -a | grep -E "context7|playwright"
```

**Solution - Start Containers:**
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/context7
docker-compose up -d

cd /Users/arlenagreer/Github_Projects/mcp_servers/playwright
docker-compose up -d
```

### Issue 4: Wrapper Script Not Executable

**Symptoms:**
- Error: "Permission denied"
- Error: "/mcp-wrapper.sh: Permission denied"

**Solution:**
```bash
chmod +x /Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh
chmod +x /Users/arlenagreer/Github_Projects/mcp_servers/playwright/mcp-wrapper.sh
```

### Issue 5: Context7 API Key Missing

**Symptoms:**
- Context7 connects but returns authentication errors
- "Invalid API key" or "Unauthorized" errors

**Solution:**
Update `.claude.json` to include your API key:
```json
{
  "mcpServers": {
    "context7": {
      "type": "stdio",
      "command": "/Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh",
      "args": [],
      "env": {
        "CONTEXT7_API_KEY": "your-actual-api-key-here"
      }
    }
  }
}
```

### Issue 6: Containers Keep Restarting

**Symptoms:**
- `docker ps` shows containers constantly restarting
- Containers have "Restarting" status

**Diagnose:**
```bash
docker logs context7-mcp
docker logs playwright-mcp
```

**Common Causes:**
1. **Missing API key** - Context7 may require CONTEXT7_API_KEY
2. **Port conflict** - Another service using same ports
3. **Resource limits** - Not enough memory/CPU

**Solution:**
```bash
# Stop containers
docker-compose down

# Check for port conflicts
lsof -i :PORT_NUMBER

# Restart with logs
docker-compose up
```

### Issue 7: MCP Protocol Errors

**Symptoms:**
- "Invalid JSON-RPC message"
- "Protocol version mismatch"
- "Method not found"

**Diagnose:**
Test the wrapper script directly:
```bash
echo '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{}}' | \
  /Users/arlenagreer/Github_Projects/mcp_servers/context7/mcp-wrapper.sh
```

**Expected Output:**
Should return a valid JSON-RPC response

**Solution:**
1. Rebuild Docker images:
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/context7
docker-compose build --no-cache
docker-compose up -d

cd /Users/arlenagreer/Github_Projects/mcp_servers/playwright
docker-compose build --no-cache
docker-compose up -d
```

### Issue 8: Large .claude.json File (22.6MB)

**Symptoms:**
- `.claude.json` is abnormally large
- Slow Claude Code startup

**Investigate:**
```bash
ls -lh ~/.claude.json
du -sh ~/.claude.json
```

**Possible Causes:**
- Accumulated cache data
- Large conversation history
- Embedded base64 images

**Solution:**
⚠️ **BACKUP FIRST!**
```bash
cp ~/.claude.json ~/.claude.json.backup
```

Then consider:
1. Clearing old conversation history
2. Removing cached data
3. Factory reset Claude Code (nuclear option)

## Verification Checklist

After fixing issues, verify:

- [ ] Both containers running: `docker ps | grep -E "context7|playwright"`
- [ ] Wrapper scripts executable: `ls -l **/mcp-wrapper.sh`
- [ ] Configuration updated: `grep -A 5 '"context7"' ~/.claude.json`
- [ ] Claude Code restarted
- [ ] `/mcp` shows both as connected ✓
- [ ] Context7 can look up documentation
- [ ] Playwright can take screenshots

## Complete Reset Procedure

If all else fails, start fresh:

```bash
# 1. Stop all containers
cd /Users/arlenagreer/Github_Projects/mcp_servers
docker-compose -f context7/docker-compose.yml down
docker-compose -f playwright/docker-compose.yml down

# 2. Remove containers and images
docker rm context7-mcp playwright-mcp
docker rmi context7-context7-mcp playwright-playwright-mcp

# 3. Rebuild from scratch
cd context7
docker-compose build --no-cache
docker-compose up -d

cd ../playwright
docker-compose build --no-cache
docker-compose up -d

# 4. Update Claude Code configuration
cd ..
python3 update_claude_config.py

# 5. Restart Claude Code
```

## Getting Help

If issues persist:

1. **Collect Diagnostic Info:**
```bash
docker --version
docker-compose --version
docker ps -a
docker logs context7-mcp 2>&1 | tail -50
docker logs playwright-mcp 2>&1 | tail -50
cat ~/.claude.json | jq '.mcpServers'
```

2. **Check Claude Code logs:**
```bash
# Location varies, check docs
tail -f ~/Library/Caches/claude-cli-nodejs/*/claude.log
```

3. **File an issue** with:
   - Error messages
   - Docker logs
   - Configuration snippets
   - Steps to reproduce

## Additional Resources

- [Docker Documentation](https://docs.docker.com/)
- [MCP Protocol Spec](https://modelcontextprotocol.io/)
- [Claude Code Docs](https://docs.claude.com/claude-code)

---

Last Updated: 2025-10-18
