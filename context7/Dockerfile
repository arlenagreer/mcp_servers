FROM node:18-alpine

# Set working directory
WORKDIR /app

# Install Context7 MCP server globally
RUN npm install -g @upstash/context7-mcp@latest

# Set the command to run the MCP server
CMD ["context7-mcp"]
