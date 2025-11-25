# MCP Servers - Quick Start Guide

## Current Status

✅ **7 Dockerized MCP servers** running and globally configured
✅ **All servers healthy** and tested

## Running Containers

```bash
docker ps | grep mcp
```

Expected output:
```
magic-mcp                (healthy)
gmail-mcp                (healthy)
tavily-mcp               (healthy)
sequential-thinking-mcp  (healthy)
morphllm-fast-apply-mcp  (healthy)
serena-mcp               (healthy)
task-master-mcp          (healthy)
```

## Quick Commands

### Start All Servers
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers
for dir in magic gmail tavily sequential-thinking morphllm-fast-apply serena task-master; do
  (cd $dir && docker-compose up -d)
done
```

### Stop All Servers
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers
for dir in magic gmail tavily sequential-thinking morphllm-fast-apply serena task-master; do
  (cd $dir && docker-compose down)
done
```

### Restart a Specific Server
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/<server-name>
docker-compose restart
```

## Global Configuration

All servers are configured in `~/.claude/.mcp.json` and available globally in all Claude Code instances.

## Available MCP Servers

1. **magic** - UI component generation (@21st-dev/magic)
2. **gmail** - Gmail operations (@gongrzhe/server-gmail-autoauth-mcp)
3. **tavily** - Web search (tavily-mcp)
4. **sequential-thinking** - Complex reasoning (sequential-thinking-mcp)
5. **morphllm-fast-apply** - Code transformations (@morph-llm/morph-fast-apply)
6. **serena** - Semantic code understanding (GitHub: oraios/serena)
7. **task-master-ai** - AI-driven task management (task-master-ai)
8. **context7** - Documentation search (already configured)
9. **playwright** - Browser automation (already configured)
10. **chrome-devtools** - Browser DevTools (already configured)

## Testing

Test any server:
```bash
docker exec -i <container-name> <command>
```

Examples:
```bash
docker exec -i magic-mcp npx @21st-dev/magic --version
docker exec -i tavily-mcp npx tavily-mcp --help
docker exec -i sequential-thinking-mcp npx sequential-thinking-mcp
docker exec -i serena-mcp serena-mcp-server --help
docker exec -i task-master-mcp npx task-master-ai --help
```

## Documentation

- Full setup details: `SETUP_SUMMARY.md`
- Individual server READMEs in each directory

## Notes

1. **Gmail**: Configure OAuth on first use
2. **Morphllm**: MORPH_API_KEY is optional - server works without it
3. **Serena**: Built from GitHub repository (https://github.com/oraios/serena)
4. **Task Master**: Works with Claude Max plan - no additional API keys needed

## Support

For issues with specific servers, check:
1. Container logs: `docker logs <container-name>`
2. Server README: `<server-name>/README.md`
3. Global config: `~/.claude/.mcp.json`
