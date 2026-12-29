
# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.zsh 2>/dev/null || :


# Everything below is macOS only.
[[ "$OSTYPE" == darwin* ]] || return 0

# Added by Toolbox App
export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts"

# Cloudflare cf CLI API token (stored in macOS Keychain).
_cf_cli_token="$(/usr/bin/security find-generic-password \
  -a 'Valedictorian CF Admin CLI' \
  -s 'cloudflare-cf-api-token' \
  -w 2>/dev/null)"
if [[ -n "$_cf_cli_token" ]]; then
  export CLOUDFLARE_API_TOKEN="$_cf_cli_token"
fi
unset _cf_cli_token
