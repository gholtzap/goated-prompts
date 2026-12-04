#!/bin/sh
# Install the goated-prompts skills.
#
#   curl -fsSL https://raw.githubusercontent.com/gholtzap/goated-prompts/main/install.sh | sh
#
# By default the skills go to ~/.claude/skills (Claude Code).
# Pass other skill folders to install there instead:
#
#   curl -fsSL .../install.sh | sh -s -- ~/.agents/skills ~/.codex/skills
set -eu

REPO="gholtzap/goated-prompts"
SKILLS="simplify-diff incremental-commits document-api handoff-prompt"

if [ "$#" -eq 0 ]; then
  set -- "$HOME/.claude/skills"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/main" | tar -xz -C "$tmp"
src="$tmp/goated-prompts-main/skills"

for dest in "$@"; do
  mkdir -p "$dest"
  for skill in $SKILLS; do
    rm -rf "${dest:?}/$skill"
    cp -R "$src/$skill" "$dest/$skill"
  done
  echo "Installed $SKILLS to $dest"
done
