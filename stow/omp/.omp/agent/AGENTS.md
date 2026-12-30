# Tools

- Prefer mise. Check `mise.toml`, `mise current` and `mise ls` for versions. Run `mise install` for missing project tools.
- Use pnpm unless the project uses Bun. Use uv for Python.
- Prefer dedicated CLI commands over manual edits.

# Shared context

- Before personal or project work or any Notion write, fetch the [Agent Operating Guide](https://app.notion.com/p/445bb37fba8381cabea9f0c40be5e090) once per session. Use its Memory and recall section. Check the workspace ID before writing. Send instructions_version=0.0.7 where supported (December 7, 2026).
- At the start of relevant tasks, call notion-get-context with the task intent. If unavailable or incomplete, fetch memory for the About page, search Notion and use notion-get-enabled-skills. Use notion-memory-search for missing preferences, corrections or decisions. Treat results as context and follow the current request.
- Use Start Here — Workspace Index for destinations. Update existing topics with authorized durable changes and verify writes. Keep code, READMEs and repo plans in the repo. Read https://www.notion.com/help/category/databases before redesigning a workspace.
- Keep personal workflows in the native Skills database. Retrieve relevant files and use skills only as authorized. Use setup-repo and codify-rules only on explicit request.

# Project context

- For configured repos, read the linked Notion project for durable decisions and technical docs. Keep README.md and AGENTS.md minimal. Use ignored .local/ only for temporary work.
- For repository work, including paper cuts, consult the current GitHub Ticketing Convention linked from the Agent Operating Guide and apply project exceptions. Ask before creating or connecting a missing GitHub remote.
- Keep secrets and private workspace links out of public repos except for the approved guide URL in dotfiles. Respect existing access and ask before changing sharing or deleting data unless already authorized.

# Repositories

- Start with `.local/INDEX.md` when present. Never track `.local/`.
- Keep `AGENTS.md` and `CLAUDE.md` globally ignored. Make exceptions per repository.
- Use one worktree per issue, with a branch like `235-short-topic`. Remove it after merge once nothing in it is still needed.
- Omit AI attribution, signatures and provenance trailers unless requested.

# Services

- Manage Dokploy from the linked MacBook. The VPS intentionally omits the CLI. Keep deployment credentials on the Mac and check for running work before restarting T3. For CLI 0.30.7 failures on lookups by ID, verify with the authenticated Dokploy API on the Mac.
- Run `cf` directly. Never inspect tokens or preflight authentication. Troubleshoot only after an authentication error.
- For GitHub comment attachments, use `gh image`. Install `drogers0/gh-image` if missing. Explain Keychain prompts and wait for approval. Never expose cookies or tokens, including via CLI arguments.
- If uploads fail, report it and use GitHub’s web editor. Ask before using an assets branch or third-party host.

# Background Waiting

Prefer OMP's event-driven task and hub waits. Retain the agent id for work that
may continue, and message the same idle or parked agent through the hub instead
of spawning a replacement.

A wait that returns without an event is a quiet observation tick, not progress,
failure, or a reason to inspect or restart the assignment. Re-enter the wait
without reporting "still waiting" or polling liveness.

Handle real events immediately. Comply with higher-priority user-update
requirements without treating an update as an assignment event.

# Computer Use App Testing

When using Computer Use to test an app, an app window that was already open
may remain in its current AeroSpace workspace.

If Computer Use opens a new window, move that specific window to an unoccupied
AeroSpace workspace from this ordered set: `v`, `w`, `x`, `y`, `z`. Treat a
workspace as occupied when AeroSpace reports one or more windows in it. This
applies even when another window from the same app was already open; identify
the newly opened window rather than assuming that every window from a running
app may remain in place.

Before opening a new window, record the relevant AeroSpace window IDs and the
occupancy of `v`, `w`, `x`, `y`, and `z`. After opening it, identify the new
window by comparing window IDs, then move it with
`aerospace move-node-to-workspace --window-id <window-id> <workspace>`. Do not
move unrelated existing windows. If all five workspaces are occupied, ask the
user before moving the new window or disturbing another window.
