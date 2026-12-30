# dotfiles

Personal macOS workstation config for Kenny's dev setup.

This repo uses GNU Stow. Config files live under `stow/<package>/` with
their real home-relative paths preserved, then Stow symlinks them into
`$HOME`.

## Layout

- `stow/`: symlinked config packages.
- `Brewfile`: development formulae and casks only. Keep personal apps out.
- `packages/pnpm-globals.txt`: globally installed pnpm tools.
- `Taskfile.yml`: restore packages, link config and install tools.
- `vps/`: container that runs T3 Code on a Linux server.
- `docs/secrets.md`: what must stay out of Git.

## Agent instructions

Run `task link -- agents` to link Codex, Claude Code and OpenCode to one instruction file.
On macOS, include the OMP variant with `task link -- agents omp`. It also contains
OMP waiting and AeroSpace testing preferences.
Stow backs up previous links under `~/.dotfiles-backup` via the task.
Connect each agent to Notion MCP for personal skills and shared context.
Keep credentials, installed skills and private links other than the approved guide out of Git.

Run `task opencode:mcp` after linking. It adds missing Notion and GitHub servers
to the local OpenCode config. Sign in with `opencode mcp auth notion` on each
machine. The local GitHub MCP server uses the active github.com login from
`gh` at runtime. Check both with `opencode mcp list` after configuration loads.

## Common Commands

Preview links and conflicts:

```sh
task link:dry-run
```

Link all packages:

```sh
task link
```

Link a subset:

```sh
task link -- shell git zed
```

Restore packages:

```sh
brew bundle --file Brewfile
mise install
task pnpm:globals
```

Full restore:

```sh
task bootstrap
```

## Updating

Edit config through the usual path, such as `~/.zshrc` or
`~/.config/zed/settings.json`. Once linked, those paths point back into this
repo, so `git diff` shows the real changes here.
