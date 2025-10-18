#!/bin/bash
# Context7 MCP Wrapper Script
# This script acts as a bridge between Claude Code and the dockerized Context7 MCP server

# Execute the MCP server inside the running container
docker exec -i context7-mcp context7-mcp
