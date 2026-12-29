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

The image build and container startup run `task agents:vps`. On first use it
clones KennyKeni/skills into `~/skills`, links its global instructions for
Codex and Claude Code, and installs setup-repo and codify-rules globally
with the skills CLI. The checkout and skill lock stay on the home volume.
Existing checkouts are never pulled automatically. To update instructions,
run `git -C ~/skills pull --ff-only` from a clean checkout.

If startup reports a conflict or network error, T3 still starts. Review the
reported path, then run `cd /opt/dotfiles && task agents:vps` to retry.
Run Dokploy from the management machine. The VPS intentionally skips its CLI.
