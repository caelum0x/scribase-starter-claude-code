# Scribase starter for Claude Code

[![Deploy with Scribase](https://scribase.com/badges/deploy-with-scribase.svg)](https://console.scribase.com/deploy?repo=https%3A%2F%2Fgithub.com%2Fcaelum0x%2Fscribase-starter-claude-code)

An empty app folder that Claude Code already knows how to give a real
backend: Postgres, Auth, Storage and Realtime on [Scribase](https://scribase.com),
used through `@supabase/supabase-js`. Tell the agent what to build; it sets
up the backend, writes migrations with row level security and never asks you
for a key.

## Start

1. Click **Use this template** on GitHub (or `git clone` it) and open the folder.
2. Open the folder in Claude Code (`claude`). It reads `CLAUDE.md` and offers the Scribase MCP server from `.mcp.json`; approve it, and the first call opens a browser sign-in.
3. Ask for what you want, for example: "Build a notes app with sign-in. Set up
   the Scribase backend first."

Or set it up yourself in a terminal:

```bash
npx scribase init --yes          # creates the project, writes .env, installs the client
npx scribase init --temp --yes   # or: a free 72-hour project, no account
```

## What is in here

| Path | What it does |
|---|---|
| `CLAUDE.md` | The rules Claude Code follows: sign in through the browser, keys only in `.env`, schema changes only as migrations, row level security on every table. |
| `.mcp.json` | The Scribase MCP server, so the agent can create projects, environments and branches and run migrations. No key is stored here. |
| `supabase/migrations/0001_notes.sql` | A first table with owner-only policies, to copy for your own tables. |
| `.env.example` | The variable names `init` fills in. |

Docs: https://docs.scribase.com/docs/agents
