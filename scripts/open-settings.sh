#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
readonly TARGET="${1:-}"
readonly SOURCE_ROOT="${2:-$(cd -- "$SCRIPT_DIR/.." && pwd)}"
readonly CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
readonly SETTINGS_FILE="$CONFIG_HOME/omarchy/ilyazar.plugin-control/channels.yaml"
readonly BINDINGS_FILE="$CONFIG_HOME/hypr/bindings.lua"
readonly HELPER="$SOURCE_ROOT/bin/plugin-control"

line=
status='{}'
case "$TARGET" in
  plugin)
    target="$SETTINGS_FILE"
    status="$("$HELPER" ensure-config "$SOURCE_ROOT" 2>/dev/null || true)"
    [[ -n $status ]] || status='{}'
    line="$(jq -r 'select(.ok == false) | .line // empty' <<<"$status")"
    title="Plugin Control settings"
    ;;
  keybindings)
    target="$BINDINGS_FILE"
    if [[ -r $target ]]; then
      line="$(awk '
        {
          current = tolower($0)
          if (current ~ /^[[:space:]]*(o|hl)\.bind[[:space:]]*\(/)
            bind_start = NR
          if (current ~ /plugin control|io\.github\.ilyazar\.plugin-control/) {
            print (bind_start > 0 ? bind_start : NR)
            exit
          }
        }
      ' "$target")"
    fi
    title="Omarchy keybindings"
    ;;
  *)
    printf 'Usage: open-settings.sh <plugin|keybindings> [source-root]\n' >&2
    exit 2
    ;;
esac

# The editor is the user's choice and Omarchy's launcher takes only a file, so
# the notification names the line instead of the editor jumping there.
if command -v omarchy-notification-send >/dev/null 2>&1; then
  if [[ $TARGET == plugin ]] \
    && jq -e '.ok == false' <<<"$status" >/dev/null 2>&1; then
    message="$(jq -r '.error // "Invalid Plugin Control settings"' \
      <<<"$status")"
    omarchy-notification-send -u normal \
      "Plugin Control settings error" "$message${line:+ (line $line)}" >/dev/null 2>&1 || true
  else
    omarchy-notification-send -u low \
      "Editing $title" "$target${line:+, line $line}" \
      >/dev/null 2>&1 || true
  fi
fi

exec omarchy-launch-editor "$target"
