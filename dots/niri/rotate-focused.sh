#!/usr/bin/env sh
set -eu
target="${1:-normal}"
output=$(niri msg --json workspaces | jq -r '.[] | select(.is_focused == true) | .output // empty')
[ -n "$output" ] || exit 1
niri msg output "$output" transform "$target"
