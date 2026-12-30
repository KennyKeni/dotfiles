# T3 Code on a VPS

A container that runs T3 Code with the Linux-compatible parts of these dotfiles.

- `/home/agent` is a volume. It holds logins, so treat its backups as secrets.
- Everything else is replaced on rebuild. Add tools here, not in the container.
- Do not mount the Docker socket or add a public domain.
- Never put credentials in the image or compose file. Sign in from inside.

## First start

In the container's terminal, as `agent`:

```sh
t3 connect link   # then restart the container
gh auth login     # prefer a fine-grained token limited to a few repositories
```

Sign in to Claude and Codex from T3 Code under Settings > Providers.

## Agent setup

The image build and startup run `task link:vps` to refresh global instructions
for Codex, Claude Code and OpenCode. Connect each agent to Notion MCP for personal skills.
To repair just the instructions, run `cd /opt/dotfiles && task link -- agents`.

Run Dokploy from the management machine. The VPS intentionally skips its CLI.
