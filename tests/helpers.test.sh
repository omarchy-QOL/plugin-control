#!/bin/bash

set -euo pipefail

TEST_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly TEST_DIR
ROOT="$(cd -- "$TEST_DIR/.." && pwd)"
readonly ROOT
TEMP_ROOT="$(mktemp -d /tmp/plugin-control-helper-test.XXXXXX)"
readonly TEMP_ROOT
trap 'rm -rf -- "$TEMP_ROOT"' EXIT

export HOME="$TEMP_ROOT/home"
export XDG_CONFIG_HOME="$TEMP_ROOT/config"
export XDG_CACHE_HOME="$TEMP_ROOT/cache"
export XDG_STATE_HOME="$TEMP_ROOT/state"
export XDG_RUNTIME_DIR="$TEMP_ROOT/runtime"
export MOCK_EDITOR_LOG="$TEMP_ROOT/editor.log"
export PATH="$TEMP_ROOT/bin:/usr/bin:/bin"
mkdir -p "$HOME" "$XDG_CONFIG_HOME" "$XDG_CACHE_HOME" \
  "$XDG_STATE_HOME/omarchy/defaults" "$XDG_RUNTIME_DIR" "$TEMP_ROOT/bin"

cat >"$TEMP_ROOT/bin/editor-mock" <<'MOCK'
#!/bin/bash
set -euo pipefail
{
  printf '%s\n' "${0##*/}"
  printf '%s\n' "$@"
} >"$MOCK_EDITOR_LOG"
MOCK
chmod 0755 "$TEMP_ROOT/bin/editor-mock"
ln -s editor-mock "$TEMP_ROOT/bin/omarchy-launch-editor"
ln -s /usr/bin/true "$TEMP_ROOT/bin/omarchy"

# Any extra argument breaks an editor: Omarchy's launcher takes files only.
"$ROOT/scripts/open-settings.sh" plugin "$ROOT"
mapfile -t editor_call <"$MOCK_EDITOR_LOG"
settings="$XDG_CONFIG_HOME/omarchy/ilyazar.plugin-control/channels.yaml"
[[ ${editor_call[*]} == "omarchy-launch-editor $settings" ]]
[[ $(head -n 1 "$settings") == '# COMMAND PALETTE KEYBINDING' ]]
printf 'ok - the default editor gets the settings file alone\n'

"$ROOT/scripts/open-settings.sh" keybindings "$ROOT"
mapfile -t editor_call <"$MOCK_EDITOR_LOG"
[[ ${editor_call[*]} == \
  "omarchy-launch-editor $XDG_CONFIG_HOME/hypr/bindings.lua" ]]
printf 'ok - the default editor gets the keybindings file alone\n'
