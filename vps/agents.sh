#!/usr/bin/env bash
# Run as the container user, including when a persistent home hides image files.
set -euo pipefail
repo="$HOME/skills"
if [[ ! -e "$repo" && ! -L "$repo" ]]; then
  GIT_TERMINAL_PROMPT=0 git clone https://github.com/KennyKeni/skills.git "$repo"
fi
case "$(git -C "$repo" remote get-url origin)" in
  https://github.com/KennyKeni/skills|https://github.com/KennyKeni/skills.git|git@github.com:KennyKeni/skills.git) ;;
  *) echo "Unexpected skills checkout at $repo" >&2; exit 1 ;;
esac
source_file="$repo/global/AGENTS.md"
[[ -s "$source_file" ]] || { echo "Missing $source_file" >&2; exit 1; }

for target in "$HOME/.codex/AGENTS.md" "$HOME/.claude/CLAUDE.md"; do
  if [[ -e "$target" || -L "$target" ]]; then
    [[ "$target" -ef "$source_file" ]] || { echo "Preserving conflicting $target" >&2; exit 1; }
  else
    mkdir -p "$(dirname "$target")"
    ln -s "$source_file" "$target"
  fi
done

lock="$HOME/.agents/.skill-lock.json"
if [[ -n "${XDG_STATE_HOME:-}" ]]; then lock="$XDG_STATE_HOME/skills/.skill-lock.json"; fi
if [[ -e "$lock" ]] && ! jq -e '.skills | type == "object"' "$lock" >/dev/null; then
  echo "Preserving invalid skills lock at $lock" >&2; exit 1
fi
missing=()
for skill in setup-repo codify-rules; do
  if [[ -f "$lock" ]] && jq -e --arg name "$skill" '.skills[$name].source == "KennyKeni/skills"' "$lock" >/dev/null &&
     [[ -s "$HOME/.agents/skills/$skill/SKILL.md" && -s "$HOME/.claude/skills/$skill/SKILL.md" ]]; then
    continue
  fi
  for dir in "$HOME/.agents/skills/$skill" "$HOME/.claude/skills/$skill"; do
    if [[ -e "$dir" || -L "$dir" ]]; then
      diff -qr "$repo/skills/personal/$skill" "$dir" >/dev/null || {
        echo "Preserving conflicting skill at $dir" >&2; exit 1;
      }
    fi
  done
  missing+=("$skill")
done
if (( ${#missing[@]} )); then
  npx -y skills@1.13.1 add KennyKeni/skills -g --copy --full-depth \
    -a codex claude-code zed -s "${missing[@]}" -y
fi
