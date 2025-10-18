# Playwright MCP Server Docker Image
# Using official Playwright image which has Chrome, Firefox, and WebKit pre-installed
FROM mcr.microsoft.com/playwright:v1.47.0-jammy

# Switch to root to install Node.js packages
USER root

# Install the Playwright MCP server globally
RUN npm install -g @playwright/mcp

# Set up environment
ENV DISPLAY=:99

# Create app directory
WORKDIR /app

# Switch to pwuser (Playwright user) for running browsers
USER pwuser

# Run the MCP server with stdio transport
CMD ["npx", "@playwright/mcp"]
