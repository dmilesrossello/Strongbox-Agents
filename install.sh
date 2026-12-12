#!/usr/bin/env bash
# Install the Strongbox agent team into a website repo checkout.
#
#   ./install.sh ../strongbox-website          # agents always updated; other files only if missing
#   ./install.sh ../strongbox-website --force  # also overwrite AGENTS.md, CLAUDE.md, workflow, issue template
#
# Agents are copied to <website>/.claude/agents/. Edit them here, then re-run.
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="${1:-}"
force="${2:-}"

if [[ -z "$dest" || ! -d "$dest" ]]; then
  echo "usage: $0 <path-to-website-repo> [--force]" >&2
  exit 1
fi
dest="$(cd "$dest" && pwd)"

mkdir -p "$dest/.claude/agents"
cp "$src"/agents/*.md "$dest/.claude/agents/"
echo "agents  -> $dest/.claude/agents/ ($(ls "$src"/agents/*.md | wc -l | tr -d ' ') files)"

copy_template() {
  local rel="$1"
  local target="$dest/$rel"
  if [[ -e "$target" && "$force" != "--force" ]]; then
    echo "skip    $rel (exists; use --force to overwrite)"
    return
  fi
  mkdir -p "$(dirname "$target")"
  cp "$src/website-template/$rel" "$target"
  echo "write   $rel"
}

copy_template "AGENTS.md"
copy_template "CLAUDE.md"
copy_template ".github/workflows/claude.yml"
copy_template ".github/ISSUE_TEMPLATE/website-task.md"

echo
echo "Done. Next: commit in $dest, add the CLAUDE_CODE_OAUTH_TOKEN (or ANTHROPIC_API_KEY)"
echo "secret, and install the Claude GitHub App on the website repo."
