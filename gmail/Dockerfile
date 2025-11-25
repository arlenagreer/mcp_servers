# Gmail MCP Server Docker Image
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Install Gmail MCP server globally
RUN npm install -g @gongrzhe/server-gmail-autoauth-mcp@latest

# Set up environment
ENV NODE_ENV=production

# Create directory for credentials
RUN mkdir -p /app/.credentials

# Run the MCP server with stdio transport
CMD ["server-gmail-autoauth-mcp"]
