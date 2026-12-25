#!/bin/sh
# sync.sh — pull live ~/.claude config into this repo
# Run this whenever you've changed settings, CLAUDE.md or the status line.
# Skills are not copied: .claude-plugin/marketplace.json links to their original repos.

REPO="$(cd "$(dirname "$0")" && pwd)"
CLAUDE="$HOME/.claude"

# settings.json keeps only plugins from these marketplaces, so a private
# marketplace never shows up here by name.
MARKETPLACES="claudia claude-plugins-official openai-codex synced"

# Deliberately absent, and not an oversight:
#   employer skills and plugins — carry an employer's internal material, such as
#     a take-home challenge and its grading rubric. This repo is public.
#   onboarding — describes where a named employer's engagement context lives.
#   projects/*/memory/ — names colleagues and records private feedback.
#   settings.local.json — machine-local path allowlists.

cp "$CLAUDE/CLAUDE.md"               "$REPO/config/CLAUDE.md"
MARKETPLACES="$MARKETPLACES" python3 - "$CLAUDE/settings.json" "$REPO/config/settings.json" <<'PY'
import json, os, sys
keep = os.environ["MARKETPLACES"].split()
settings = json.load(open(sys.argv[1]))
plugins = settings.get("enabledPlugins", {})
settings["enabledPlugins"] = {k: v for k, v in plugins.items() if k.split("@")[-1] in keep}
with open(sys.argv[2], "w") as f:
    json.dump(settings, f, indent=2)
    f.write("\n")
PY
cp "$CLAUDE/statusline-command.sh"   "$REPO/config/statusline-command.sh"

echo "Synced. Review with: git diff"
echo "Commit with:         git add -A && git commit -m 'sync config'"
