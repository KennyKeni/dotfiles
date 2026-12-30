#!/usr/bin/env bash
# Refresh links on every start, because an existing home volume hides the image's.
set -euo pipefail

(cd /opt/dotfiles && task link:vps)

# .gitconfig finds gh through mise's default location.
mkdir -p "$HOME/.local/share"
[ -e "$HOME/.local/share/mise" ] || ln -sfn /opt/mise "$HOME/.local/share/mise"

# Configure the persistent home after linking tools. Allow T3 to start on errors.
if ! (cd /opt/dotfiles && timeout 30 task opencode:mcp); then
  echo "Check OpenCode configuration and retry task opencode:mcp in /opt/dotfiles" >&2
fi

exec "$@"
