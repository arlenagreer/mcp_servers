# Morphllm Fast Apply MCP Server Docker Image
# For pattern-based code transformations
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Install Morphllm Fast Apply MCP server globally
RUN npm install -g @morph-llm/morph-fast-apply@latest

# Set up environment
ENV NODE_ENV=production

# Run the MCP server with stdio transport
CMD ["npx", "@morph-llm/morph-fast-apply"]
