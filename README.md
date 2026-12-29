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

## Not Stowed

Codex/agent skill folders, such as `~/.agents/skills` and `~/.claude/skills`,
are intentionally not managed by Stow here. Skill files should be installed with
`npx skills` so each app sees normal files in its own app-managed location.

Skill sources and the restore workflow live in `KennyKeni/skills`. The native
global lock, `~/.agents/.skill-lock.json`, stays untracked on each machine.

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

Edited and personal skill source lives in `KennyKeni/skills`. Edited forks use
the `keni-` prefix; original personal skills remain unprefixed. Push changes to
the skills repository, then refresh the global installations from their tracked
source:

```sh
npx skills update -g -y
```
