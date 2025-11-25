# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This repository contains **10 Dockerized MCP (Model Context Protocol) servers** that integrate with Claude Code globally. Each server runs as a persistent Docker container and provides specialized capabilities through the MCP protocol.

## Architecture

### Container Pattern
All servers use a **persistent container pattern**:
- Containers run continuously with `command: tail -f /dev/null`
- MCP server invoked via `docker exec -i <container-name> <command>`
- Restart policy: `unless-stopped`
- Health checks configured for all containers

### Communication Flow
```
Claude Code → docker exec → Container → MCP Server → Response
```

## Available MCP Servers

### 1. **serena** - Semantic Code Understanding
- **Container**: `serena-mcp`
- **Source**: Built from GitHub (oraios/serena)
- **Ports**: 9121 (MCP), 24282 (Dashboard)
- **Command**: `docker exec -i serena-mcp serena-mcp-server`
- **Features**: Symbol operations, project memory, semantic search, session persistence
- **Data**: Persistent in `./serena/data/.serena`
- **Build**: Python 3.11, Node.js, Rust (multi-stage Dockerfile)

### 2. **task-master-ai** - Task Management
- **Container**: `task-master-mcp`
- **Package**: `task-master-ai`
- **Command**: `docker exec -i task-master-mcp npx task-master-ai`
- **Features**: AI-driven task management, PRD parsing, complexity analysis
- **Data**: Persistent in `./task-master/data`
- **Note**: Works with Claude Max plan - no additional API keys needed

### 3. **sequential-thinking** - Complex Reasoning
- **Container**: `sequential-thinking-mcp`
- **Package**: `sequential-thinking-mcp`
- **Command**: `docker exec -i sequential-thinking-mcp npx sequential-thinking-mcp`
- **Features**: Multi-step problem solving, structured reasoning, systematic analysis

### 4. **magic** - UI Component Generation
- **Container**: `magic-mcp`
- **Package**: `@21st-dev/magic@0.1.0`
- **Command**: `docker exec -i magic-mcp npx @21st-dev/magic`
- **Features**: UI components from 21st.dev patterns, modern frameworks

### 5. **tavily** - Web Search
- **Container**: `tavily-mcp`
- **Package**: `tavily-mcp@0.2.10`
- **Command**: `docker exec -i tavily-mcp npx tavily-mcp`
- **Env**: `TAVILY_API_KEY` (required, configured in `tavily/.env`)

### 6. **gmail** - Email Operations
- **Container**: `gmail-mcp`
- **Package**: `@gongrzhe/server-gmail-autoauth-mcp@1.1.11`
- **Command**: `docker exec -i gmail-mcp gmail-mcp`
- **Features**: Gmail operations with auto-authentication
- **Setup**: OAuth required on first use (credentials stored in `./gmail/credentials/`)

### 7. **morphllm-fast-apply** - Code Transformations
- **Container**: `morphllm-fast-apply-mcp`
- **Package**: `@morph-llm/morph-fast-apply@0.8.1`
- **Command**: `docker exec -i morphllm-fast-apply-mcp npx @morph-llm/morph-fast-apply`
- **Features**: Pattern-based code edits, bulk transformations
- **Note**: MORPH_API_KEY is optional

### 8. **playwright** - Browser Automation
- **Container**: `playwright-mcp`
- **Command**: Via wrapper script
- **Features**: Multi-browser testing, screenshots, network monitoring

### 9. **chrome-devtools** - Browser DevTools
- **Container**: `chrome-devtools-mcp`
- **Features**: Chrome DevTools protocol access

### 10. **context7** - Documentation Search
- **Container**: `context7-mcp`
- **Pattern**: Ephemeral (uses `docker run` instead of `docker exec`)
- **Features**: Official library documentation, code examples

## Common Development Tasks

### Managing All Containers

**Start all servers:**
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers
for dir in magic gmail tavily sequential-thinking morphllm-fast-apply serena task-master; do
  (cd $dir && docker-compose up -d)
done
```

**Stop all servers:**
```bash
for dir in magic gmail tavily sequential-thinking morphllm-fast-apply serena task-master; do
  (cd $dir && docker-compose down)
done
```

**Check status:**
```bash
docker ps | grep mcp
```

### Managing Individual Servers

**Start a specific server:**
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/<server-name>
docker-compose up -d
```

**View logs:**
```bash
docker logs <container-name>
# Or follow in real-time:
docker logs -f <container-name>
```

**Restart a server:**
```bash
docker restart <container-name>
# Or via compose:
cd <server-name>
docker-compose restart
```

**Rebuild after changes:**
```bash
cd <server-name>
docker-compose up -d --build
```

### Testing Servers

Each server can be tested directly:
```bash
docker exec -i magic-mcp npx @21st-dev/magic --version
docker exec -i tavily-mcp npx tavily-mcp --help
docker exec -i sequential-thinking-mcp npx sequential-thinking-mcp
docker exec -i serena-mcp serena-mcp-server --help
docker exec -i task-master-mcp npx task-master-ai --help
```

### Global Configuration

All servers are configured in `~/.claude/.mcp.json` using the persistent pattern:
```json
{
  "mcpServers": {
    "server-name": {
      "command": "docker",
      "args": ["exec", "-i", "container-name", "command"]
    }
  }
}
```

**Update global config automatically:**
```bash
python3 update_claude_config.py
```

## Directory Structure

```
mcp_servers/
├── magic/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   └── README.md
├── gmail/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── credentials/          # OAuth data (gitignored)
│   └── README.md
├── tavily/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── .env                  # Contains TAVILY_API_KEY (gitignored)
│   └── README.md
├── sequential-thinking/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   └── README.md
├── morphllm-fast-apply/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   └── README.md
├── serena/
│   ├── Dockerfile            # Multi-stage: Python 3.11, Node.js, Rust
│   ├── docker-compose.yml
│   ├── temp_clone/           # GitHub repo clone (gitignored)
│   ├── data/.serena/         # Persistent data (gitignored)
│   └── NOTE.md
├── task-master/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── data/                 # Persistent data (gitignored)
│   └── README.md
├── playwright/               # Pre-existing server
├── chrome-devtools/          # Pre-existing server
├── context7/                 # Pre-existing server
├── QUICK_START.md           # Quick reference guide
├── SETUP_SUMMARY.md         # Detailed setup documentation
├── FINAL_SUMMARY.md         # Complete implementation summary
└── update_claude_config.py  # Auto-update ~/.claude/.mcp.json
```

## Key Implementation Notes

### Serena (Special Build Process)
- Built from source: https://github.com/oraios/serena
- Requires ~5 minutes for initial build
- Multi-stage Dockerfile with Python (UV), Node.js, and Rust
- Exposes dashboard on port 24282 (optional)
- Persistent data volume required for session persistence

### Task Master AI
- Designed for Claude Max plan users
- No additional API keys required beyond Claude Max
- Stores task data in persistent volume

### Gmail
- OAuth flow triggers on first use
- Credentials persisted in `./gmail/credentials/`
- Requires user interaction for initial authentication

### Tavily
- API key required (stored in `tavily/.env`)
- Environment variable: `TAVILY_API_KEY`

### Morphllm
- Optional `MORPH_API_KEY` (server works without it)
- If needed, add to `docker-compose.yml` environment section

## Troubleshooting

### Container Not Running
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers/<server-name>
docker-compose up -d
```

### View Container Logs
```bash
docker logs -f <container-name>
```

### Restart All Containers
```bash
cd /Users/arlenagreer/Github_Projects/mcp_servers
docker restart $(docker ps --filter "name=mcp" -q)
```

### Rebuild a Container
```bash
cd <server-name>
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Check MCP Server Status in Claude Code
Run `/mcp` command in Claude Code to see connection status of all servers.

## Important Notes

1. **Global Availability**: All MCP servers are configured globally in `~/.claude/.mcp.json` and available in all Claude Code instances.

2. **Persistent Containers**: Containers must be running for MCP servers to work. Use `docker ps | grep mcp` to verify.

3. **Container Pattern**: Uses `docker exec` (not `docker run`) to connect to persistent containers.

4. **Data Persistence**: Serena and Task Master store data in volumes that persist across container restarts.

5. **OAuth Setup**: Gmail requires one-time OAuth authentication on first use.

6. **API Keys**: Only Tavily requires a mandatory API key; others are optional or not needed.

7. **Build Times**: Serena takes ~5 minutes for initial build due to multi-language dependencies.

## Documentation Files

- **QUICK_START.md**: Quick reference for common operations
- **SETUP_SUMMARY.md**: Detailed setup process documentation
- **FINAL_SUMMARY.md**: Complete implementation summary with testing results
- **TROUBLESHOOTING.md**: Comprehensive troubleshooting guide
- **Individual README.md**: Each server directory contains specific documentation
