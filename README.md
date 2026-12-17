# formyl MCP server (`@formyl/mcp`)

Let your coding agent work in formyl: traces, datasets, runs and prompts

formyl is observability and evaluation for teams building agents: see what each run did and what it cost, turn real
runs into evaluation cases, and find out whether a change made things better or only different. The formyl MCP server
lets your coding agent work with it directly, without you copying data between a console and a chat. Every public
formyl API operation is available as a tool. Your agent can list projects, search traces, build datasets from them,
start evaluation runs and compare them, and manage prompts. It runs locally over stdio and needs Node.js 22.12 or
later. Sign in with the formyl CLI's login, in which case the agent acts as you, or set FORMYL_API_KEY. Set
FORMYL_WORKSPACE_LOCK=1 to keep the agent to a single workspace. Tools that only read are marked read-only. Tools that
replace or delete are marked destructive, so your agent can ask before it runs them. No tool result ever contains an
API key.

## Install

Claude Code:

```sh
claude mcp add formyl -- npx -y @formyl/mcp
```

Codex (`~/.codex/config.toml`):

```toml
[mcp_servers.formyl]
command = "npx"
args = ["-y", "@formyl/mcp"]
```

Cursor (`.cursor/mcp.json`):

```json
{ "mcpServers": { "formyl": { "command": "npx", "args": ["-y", "@formyl/mcp"] } } }
```

## Configuration

Set these in your MCP client's configuration for the server. All are optional.

| Variable | What it does |
| --- | --- |
| `FORMYL_API_KEY` | An API key, which acts in its own workspace only. Without one, the server uses the CLI's saved sign-in |
| `FORMYL_WORKSPACE` | The workspace (public ID or slug) a call uses when it names none |
| `FORMYL_WORKSPACE_LOCK` | 1 or true keeps the server to FORMYL_WORKSPACE: a call naming another is refused |
| `FORMYL_PROJECT` | The project a call uses when it names none |
| `FORMYL_API_URL` | The API (default `https://api.formyl.ai`) |

## Links

- formyl: https://formyl.ai
- The MCP server's docs: https://formyl.ai/docs/mcp
- Quickstart: https://formyl.ai/docs/quickstart
- npm: https://www.npmjs.com/package/@formyl/mcp

This repository holds the server's listing files (this README, `server.json`, the directories' files and the logo).
The server is published on npm as `@formyl/mcp`; its full documentation is at https://formyl.ai/docs/mcp.

## License

MIT
