# Playwright MCP - Quick Reference

## 🚀 Quick Commands

```bash
# Start server
cd ~/Github_Projects/mcp_servers/playwright && ./scripts/start.sh

# Stop server
cd ~/Github_Projects/mcp_servers/playwright && ./scripts/stop.sh

# Rebuild server
cd ~/Github_Projects/mcp_servers/playwright && ./scripts/rebuild.sh

# View logs
docker logs -f playwright-mcp

# Check status
docker ps | grep playwright-mcp
```

## 🔧 Common Tasks

### Test MCP Connection
```bash
docker exec -i playwright-mcp npx @playwright/mcp <<< '{"jsonrpc":"2.0","method":"tools/list","id":1}' | jq
```

### Check Global Config
```bash
cat ~/.claude/.mcp.json | jq '.mcpServers.playwright'
```

### Monitor Resources
```bash
docker stats playwright-mcp
```

### Access Container Shell
```bash
docker exec -it playwright-mcp /bin/bash
```

## 📦 Container Info

- **Name**: `playwright-mcp`
- **Image**: `playwright-playwright-mcp:latest`
- **Base**: `mcr.microsoft.com/playwright:v1.47.0-jammy`
- **Memory**: 2GB shared memory
- **Browsers**: Chrome, Firefox, WebKit

## 🎯 Available Tools (22 total)

### Navigation
- `browser_navigate` - Go to URL
- `browser_navigate_back` - Back button
- `browser_tabs` - Manage tabs (list/new/close/select)

### Interaction
- `browser_click` - Click elements
- `browser_type` - Type text
- `browser_press_key` - Keyboard input
- `browser_hover` - Hover over elements
- `browser_drag` - Drag and drop

### Forms
- `browser_fill_form` - Fill multiple fields
- `browser_file_upload` - Upload files
- `browser_select_option` - Dropdown selection
- `browser_handle_dialog` - Handle alerts/confirms/prompts

### Inspection
- `browser_snapshot` - Accessibility snapshot
- `browser_screenshot` - Take screenshots
- `browser_console_messages` - Get console output
- `browser_network_requests` - Monitor network
- `browser_evaluate` - Execute JavaScript

### Control
- `browser_wait_for` - Wait for conditions
- `browser_resize` - Resize window
- `browser_close` - Close browser
- `browser_install` - Install browsers

## 🔍 Troubleshooting

### Container Issues
```bash
# Not running?
./scripts/start.sh

# Still issues?
./scripts/rebuild.sh

# Check logs
docker logs playwright-mcp --tail 50
```

### MCP Connection Issues
```bash
# Test directly
docker exec -i playwright-mcp npx @playwright/mcp

# Check config
cat ~/.claude/.mcp.json | grep -A 10 playwright

# Restart Claude Code
```

### Browser Crashes
```bash
# Check memory
docker stats playwright-mcp

# Ensure 2GB+ shared memory
cat docker-compose.yml | grep shm_size

# Restart container
docker restart playwright-mcp
```

## 📊 Status Indicators

### Healthy Container
```
NAMES           STATUS
playwright-mcp  Up X minutes (healthy)
```

### Unhealthy Container
```
NAMES           STATUS
playwright-mcp  Up X minutes (unhealthy)
```

Action: Restart with `./scripts/rebuild.sh`

## 💡 Pro Tips

1. **Keep Running**: Container auto-restarts, keep it running always
2. **Resource Monitoring**: Check `docker stats` if browsers are slow
3. **Multi-Browser**: Playwright supports Chrome, Firefox, WebKit
4. **Parallel Tests**: Can run multiple browser instances
5. **Headless**: All browsers run headless by default

## 🔗 Quick Links

- [Full README](README.md)
- [Installation Guide](INSTALLATION.md)
- [Playwright Docs](https://playwright.dev/)
- [MCP Specification](https://modelcontextprotocol.io/)

## 🎓 Examples

### Navigate and Screenshot
```javascript
// In Claude Code with Playwright MCP
1. browser_navigate: url="https://example.com"
2. browser_snapshot: (get page structure)
3. browser_screenshot: type="png", fullPage=true
```

### Fill Form and Submit
```javascript
1. browser_navigate: url="https://example.com/form"
2. browser_fill_form: fields=[
     {name: "email", type: "textbox", ref: "input-1", value: "test@example.com"},
     {name: "password", type: "textbox", ref: "input-2", value: "secret"}
   ]
3. browser_click: element="submit button", ref="button-1"
```

### Test Across Browsers
```javascript
// Playwright supports multiple browsers
1. Test in Chrome (default)
2. Test in Firefox
3. Test in WebKit (Safari)
4. Compare results
```

## ⚡ Performance

- **Startup**: 2-3 seconds (already running)
- **Browser Launch**: 1-2 seconds (headless)
- **Navigation**: Depends on page load
- **Screenshots**: <1 second
- **Snapshots**: <500ms

## 🛡️ Security

- Non-root user (pwuser)
- Isolated container
- No network ports exposed
- Communication via docker exec only
- No persistent browser data

## 📝 Configuration File

`~/.claude/.mcp.json`:
```json
{
  "playwright": {
    "command": "docker",
    "args": ["exec", "-i", "playwright-mcp", "npx", "@playwright/mcp"]
  }
}
```

## 🎯 Use Cases

- ✅ E2E Testing
- ✅ Web Scraping
- ✅ UI Automation
- ✅ Screenshot Generation
- ✅ Form Testing
- ✅ Cross-Browser Testing
- ✅ Performance Monitoring
- ✅ Accessibility Testing
