#!/usr/bin/env bash
# Refresh links on every start, because an existing home volume hides the image's.
set -euo pipefail

(cd /opt/dotfiles && task link:vps)

# .gitconfig finds gh through mise's default location.
mkdir -p "$HOME/.local/share"
[ -e "$HOME/.local/share/mise" ] || ln -sfn /opt/mise "$HOME/.local/share/mise"

# Keep T3 reachable if a first install needs network access or manual conflict resolution.
if ! (cd /opt/dotfiles && timeout 120 task agents:vps); then
  echo "Agent setup incomplete. Retry with cd /opt/dotfiles && task agents:vps" >&2
fi

exec "$@"
