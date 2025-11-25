# Chrome DevTools MCP Server Docker Image
# Using Playwright's official image which includes Chrome
FROM mcr.microsoft.com/playwright:v1.47.0-jammy

# Switch to root to install packages
USER root

# Update Node.js to version 20.19.0 or newer
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs

# Install the Chrome DevTools MCP server globally
RUN npm install -g chrome-devtools-mcp@0.6.0

# Set up environment
ENV DISPLAY=:99

# Create app directory
WORKDIR /app

# Switch to pwuser (Playwright user) for running browsers
USER pwuser

# Run the MCP server with stdio transport
CMD ["npx", "chrome-devtools-mcp"]
