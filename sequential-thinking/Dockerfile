# Sequential Thinking MCP Server Docker Image
# For complex multi-step reasoning
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Install Sequential Thinking MCP server globally
RUN npm install -g sequential-thinking-mcp@latest

# Set up environment
ENV NODE_ENV=production

# Run the MCP server with stdio transport
CMD ["npx", "sequential-thinking-mcp"]
