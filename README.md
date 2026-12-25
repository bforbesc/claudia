# 🤖 Claudia

My Claude Code setup. Because even AI needs a good manager.

This is where I keep my config and a curated list of skills. I update it as I go. It's my source of truth, but feel free to steal whatever's useful. Enjoy.

## The idea

Claude already knows how to plan, review, open pull requests and fix conflicts, so I just ask. A skill earns its place only when it carries taste or a way of working that I would otherwise repeat every time.

## Where things live

All Claude Code config lives under `~/.claude/`:

| File | Purpose |
|------|---------|
| `~/.claude/CLAUDE.md` | Global instructions loaded at the start of every session |
| `~/.claude/settings.json` | Model, hooks, permissions, enabled plugins |
| `~/.claude/statusline-command.sh` | Custom status bar script |
| `~/.claude/projects/<path>/memory/MEMORY.md` | Per-project memory index (not published here) |

## What's in this repo

```
claudia/
├── .claude-plugin/
│   └── marketplace.json        # Skills, linked to their original repos
├── config/
│   ├── CLAUDE.md               # Global instructions for all projects
│   ├── settings.json           # Model, hooks, permissions, plugins
│   └── statusline-command.sh   # Custom status bar script
└── sync.sh                     # Pull the ~/.claude config into this repo
```

## Config

**`CLAUDE.md`** is the instruction file Claude loads at session start. It's the right place for rules you'd otherwise repeat every conversation. It loads into every session's context, so keep it tight — Anthropic's guidance is under 200 lines, because longer files eat context and get followed less reliably. Mine is about 20: how to work together, what counts as true, how to write, and how to code.

**`settings.json`** controls Claude Code at runtime: the default model (`opus`), effort level, which tools auto-approve without prompting, hooks, and which plugins are active.

**`statusline-command.sh`** powers the status bar at the bottom of the terminal: model and effort, context used, the 5-hour limit with the time until it resets, and the project and branch. The weekly limit appears only from 50%. Everything stays neutral until 60% (orange) and 80% (red), when context also suggests `/compact`. Needs `jq`.

### Hooks

Hooks are automated behaviors wired into `settings.json` that fire without Claude deciding to — the harness runs them directly.

| Event | When | What it does |
|-------|------|-------------|
| `PreToolUse → AskUserQuestion` | Before Claude asks a question | Speaks `"Need your input"` aloud |
| `Stop` | When Claude finishes | Speaks `"Completed..."` aloud |


## Skills

I curate, I don't copy. Nothing here is mine: `.claude-plugin/marketplace.json` links each skill to its original repo, where its author maintains it.

| Skill | What it does | Original |
|-------|-------------|--------|
| `product-brainstorming` | Thinks an idea through with you: explores, challenges and stress-tests it. | [Anthropic](https://github.com/anthropics/knowledge-work-plugins), Apache 2.0 |
| `grilling` | Questions you about a plan or idea, round by round, until nothing is left assumed. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `prototype` | Builds throwaway versions to answer a question: several screens to flip between, or a clickable demo. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `diagnosing-bugs` | Finds hard bugs by reproducing the problem before guessing at a cause. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `to-questionnaire` | Turns a decision you can't make alone into a questionnaire for the person who can. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `teach` | Teaches a topic over several sessions, with short lessons and quizzes. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `humanizer` | Rewrites text that reads as machine-generated so it sounds like the writer. | [blader](https://github.com/blader/humanizer), MIT |
| `unslop` | Turns generic, AI-looking UI into a designed interface. | [Damir Sokolovsky](https://github.com/heydamir/unslop), CC BY 4.0 |

Install all or any of them:

```
/plugin marketplace add bforbesc/claudia
/plugin install grilling@claudia
```

Each link is pinned to a commit I reviewed (`sha`), so nothing changes on my machine until I say so. To update, ask Claude in this repo:

> Check the original repos for updates. Show me what changed in each skill, check it for security, and move the pins I approve.

`config/CLAUDE.md` also borrows ideas from [ponytail](https://github.com/DietrichGebert/ponytail), [andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) and [signal-over-slop](https://github.com/vitormanita/signal-over-slop), all MIT.

For code, I use the built-in `/code-review` and `/security-review`.

## Plugins

Other than the skills above, all plugins are currently switched off.

### MCP servers

Configured directly in `~/.claude.json` rather than through plugins, so they don't depend on which plugins are on. Connecting: `context7` (live library docs), `github` (issues, PRs, repos), `aws-docs`, `aws-pricing`, `strands`. Configured but currently failing to connect: `aws-core`, `aws-cdk`. Check with `claude mcp list`.

## Local model

`claude-local` (a `~/.zshrc` function, not stored here) runs Claude Code against a
model served locally by Ollama (`qwen3.5:35b-mlx`, Apple's MLX engine) instead of the
Anthropic API. It auto-starts Ollama if it isn't running and pre-warms the model
before handing off to `claude`.

It points `CLAUDE_CONFIG_DIR` at `~/.claude-local/`, which symlinks `CLAUDE.md`
and `statusline-command.sh` back to `~/.claude/` so both configs share one
source of truth, with its own `settings.json` (dark theme, low effort — the local
model is slower) and its own `plugins/` and `projects/`.

## Keeping in sync

(this is more for me actually) When you change anything in `~/.claude/`, pull it into the repo with:

```bash
./sync.sh
git add -A && git commit -m "sync config" && git push
```

`sync.sh` leaves skills alone, because they live in their original repos.

Not published, on purpose: `~/.claude/projects/*/memory/` and `settings.local.json`.

## Migrating to a new machine

```bash
cp config/CLAUDE.md ~/.claude/CLAUDE.md
cp config/settings.json ~/.claude/settings.json
cp config/statusline-command.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh
```

The skills come with `settings.json`, which lists this repo as a marketplace and switches them on.
