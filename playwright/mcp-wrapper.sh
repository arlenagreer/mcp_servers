#!/bin/bash
# Playwright MCP Wrapper Script
# This script acts as a bridge between Claude Code and the dockerized Playwright MCP server

# Execute the MCP server inside the running container
docker exec -i -u pwuser playwright-mcp npx @playwright/mcp
