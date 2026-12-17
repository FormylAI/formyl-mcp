# Installing the formyl MCP server

These steps are for an AI agent (such as Cline) setting up the formyl MCP server, `@formyl/mcp`, for its user.

## Requirements

- Node.js 22.12 or later (`node --version`). `npx` comes with it.
- A formyl account (https://formyl.ai).

Nothing needs to be cloned or built: the server is published on npm and runs with `npx`.

## 1. Add the server

Add this to the MCP settings file (for Cline, `cline_mcp_settings.json`), keeping any servers already there:

```json
{
  "mcpServers": {
    "formyl": {
      "command": "npx",
      "args": ["-y", "@formyl/mcp"],
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

## 2. Sign in

The server needs either the formyl CLI's sign-in or an API key.

- The CLI's sign-in (recommended: the agent acts as the user, in every workspace they belong to). Run, in a terminal:

  ```sh
  npx -y @formyl/cli login --start
  ```

  It prints an address and a code, and exits. Show both to the user and ask them to approve the sign-in at that
  address. Then run:

  ```sh
  npx -y @formyl/cli login --finish
  ```

  It waits up to 90 seconds. Exit code 0 means signed in; exit code 4 means the user hasn't approved yet: run it again.
  The server reads the sign-in on every call, so it needs no restart.

- Or an API key, which acts in its own workspace only: ask the user for one (the formyl console makes keys) and add it
  to the server's entry as `"env": { "FORMYL_API_KEY": "<the key>" }`. Never print the key or write it anywhere else.

## 3. Optional settings

Add these to the server's `env` only if the user asks:

| Variable | What it does |
| --- | --- |
| `FORMYL_WORKSPACE` | The workspace (public ID or slug) a call uses when it names none |
| `FORMYL_WORKSPACE_LOCK` | 1 or true keeps the server to FORMYL_WORKSPACE: a call naming another is refused |
| `FORMYL_PROJECT` | The project a call uses when it names none |
| `FORMYL_API_URL` | The API (default `https://api.formyl.ai`) |

## 4. Check it

Call the `listMyWorkspaces` tool (with the CLI's sign-in) or `listProjects` (with an API key). A list means the
server works. An error saying formyl isn't signed in means step 2 isn't done yet.

More: https://formyl.ai/docs/mcp
