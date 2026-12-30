#!/usr/bin/env bash
# Let OpenCode merge entries into its own user config. Leave existing definitions alone.
set -euo pipefail
cd "$HOME"
servers=$(opencode debug config --standalone | node -e '
  const sources = JSON.parse(require("fs").readFileSync(0, "utf8"));
  for (const source of sources)
    for (const name of Object.keys(source.info?.mcp?.servers ?? {})) console.log(name);
')
if ! grep -Fxiq notion <<<"$servers"; then
  opencode mcp add notion --global --url https://mcp.notion.com/mcp
fi
if ! grep -Fxiq github <<<"$servers"; then
  opencode mcp add github --global -- "$HOME/.config/opencode/github-mcp"
fi
