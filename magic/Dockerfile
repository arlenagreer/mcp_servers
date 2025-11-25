# Magic MCP Server Docker Image
# For UI component generation from 21st.dev patterns
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Install Magic MCP server globally
RUN npm install -g @21st-dev/magic@latest

# Set up environment
ENV NODE_ENV=production

# Run the MCP server with stdio transport
CMD ["npx", "@21st-dev/magic"]
