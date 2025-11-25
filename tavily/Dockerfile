# Tavily MCP Server Docker Image
# For web search capabilities
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Install Tavily MCP server globally
RUN npm install -g tavily-mcp@latest

# Set up environment
ENV NODE_ENV=production

# Run the MCP server with stdio transport
CMD ["tavily-mcp-server"]
