# The formyl MCP server (@formyl/mcp) in a container, for directories that run MCP servers as images (Docker's MCP
# Catalog, Glama). It installs the published npm package, at the version pinned here, and runs it over stdio. In a
# container there is no CLI sign-in to read: give it FORMYL_API_KEY.
FROM node:22-slim
RUN npm install --global --no-audit --no-fund @formyl/mcp@0.1.1 && npm cache clean --force
USER node
ENTRYPOINT ["formyl-mcp"]
