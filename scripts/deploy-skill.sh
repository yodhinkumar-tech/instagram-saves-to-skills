#!/bin/zsh
# Deploy one approved skill draft.
# Usage: scripts/deploy-skill.sh <slug>
# Run ONLY after the user has said yes to this specific skill.
#  1. Copies skill-drafts/<slug>/ to ~/.claude/skills/<slug>/ (Claude Code, all projects)
#  2. Zips it to skill-zips/<slug>.zip for upload to Claude chat
#     (claude.ai > Plugins > Add > Upload plugin)
#  3. Moves the draft to skills/<slug>/, the published library
set -euo pipefail

slug="${1:?usage: deploy-skill.sh <slug>}"
root="${0:A:h:h}"
src="$root/skill-drafts/$slug"
dest="$HOME/.claude/skills/$slug"
zipdir="$root/skill-zips"

[[ "$slug" =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "bad slug: $slug" >&2; exit 1; }
[[ -f "$src/SKILL.md" ]] || { echo "no draft at $src/SKILL.md" >&2; exit 1; }
grep -q '^name: '"$slug"'$' "$src/SKILL.md" || { echo "SKILL.md name: must equal $slug" >&2; exit 1; }
[[ -e "$dest" ]] && { echo "already deployed: $dest (remove it first to redeploy)" >&2; exit 1; }
[[ -e "$root/skills/$slug" ]] && { echo "already in library: $root/skills/$slug" >&2; exit 1; }

mkdir -p "$HOME/.claude/skills" "$zipdir" "$root/skills"
cp -R "$src" "$dest"
(cd "$root/skill-drafts" && rm -f "$zipdir/$slug.zip" && zip -qr "$zipdir/$slug.zip" "$slug" -x '*.DS_Store')
mv "$src" "$root/skills/$slug"

echo "Claude Code: $dest/SKILL.md"
echo "Claude chat zip: $zipdir/$slug.zip"
echo "Library: $root/skills/$slug/SKILL.md"
