#!/usr/bin/env bash
# Usage: directory/build.sh <new-folder>
# Copies the plugin without what Anthropic's directory refuses: AGENTS.md, animated SVGs, symlinks.
set -euo pipefail
out=$1
cd "$(dirname "$0")/.."
mkdir "$out" "$out/.claude-plugin"
cp .claude-plugin/plugin.json "$out/.claude-plugin/"
cp -R skills "$out/"
cp LICENSE directory/README.md directory/drift.png "$out/"

refused=$(find "$out" -type l -o -name AGENTS.md -o -name 'CLAUDE*.md' -o -name '*.svg' -o -name '*.sh')
if [ -n "$refused" ]; then
  echo "The directory refuses these files:" >&2
  echo "$refused" >&2
  exit 1
fi
