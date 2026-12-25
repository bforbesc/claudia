# 🤖 Claudia

My Claude Code setup. Because even AI needs a good manager.

This is where I keep my config, skills, and plugins. I update it as I go. It's my source of truth, but feel free to steal whatever's useful. Enjoy.

## The idea

Claude already knows how to plan, review, open pull requests and fix conflicts, so I just ask. A skill earns its place only when it carries taste or a way of working that I would otherwise repeat every time.

## Where things live

All Claude Code config lives under `~/.claude/`:

| File | Purpose |
|------|---------|
| `~/.claude/CLAUDE.md` | Global instructions loaded at the start of every session |
| `~/.claude/settings.json` | Model, hooks, permissions, enabled plugins |
| `~/.claude/statusline-command.sh` | Custom status bar script |
| `~/.claude/skills/<name>/SKILL.md` | Custom skills, invoked with `/name` |
| `~/.claude/projects/<path>/memory/MEMORY.md` | Per-project memory index (not published here) |

## What's in this repo

```
claudia/
├── config/
│   ├── CLAUDE.md               # Global instructions for all projects
│   ├── settings.json           # Model, hooks, permissions, plugins
│   └── statusline-command.sh   # Custom status bar script
├── skills/
│   ├── diagnosing-bugs/
│   ├── grilling/
│   ├── humanizer/
│   ├── prototype/
│   ├── sparring/
│   ├── teach/
│   ├── to-questionnaire/
│   └── unslop/
└── sync.sh                     # Pull the named ~/.claude files into this repo
```

## Config

**`CLAUDE.md`** is the instruction file Claude loads at session start. It's the right place for rules you'd otherwise repeat every conversation. It loads into every session's context, so keep it tight — Anthropic's guidance is under 200 lines, because longer files eat context and get followed less reliably. Mine is about 40: how to work together, what counts as true, how to write, and how to code.

**`settings.json`** controls Claude Code at runtime: the default model (`opus`), effort level, which tools auto-approve without prompting, hooks, and which plugins are active.

**`statusline-command.sh`** powers the status bar at the bottom of the terminal: model and effort, context used, the 5-hour limit with the time until it resets, and the project and branch. The weekly limit appears only from 50%. Everything stays neutral until 60% (orange) and 80% (red), when context also suggests `/compact`. Needs `jq`.

### Hooks

Hooks are automated behaviors wired into `settings.json` that fire without Claude deciding to — the harness runs them directly.

| Event | When | What it does |
|-------|------|-------------|
| `PreToolUse → AskUserQuestion` | Before Claude asks a question | Speaks `"Need your input"` aloud |
| `Stop` | When Claude finishes | Speaks `"Completed..."` aloud |


## Skills

Invoke any of these with `/skill-name` in a Claude Code session.

| Skill | What it does | Credit |
|-------|-------------|--------|
| `sparring` | Pressure-tests an idea from the angles that matter, then gives a verdict, the biggest risk and the cheapest test. | Mine |
| `grilling` | Questions you about a plan or idea, round by round, until nothing is left assumed. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `prototype` | Builds throwaway versions to answer a question: several different screens to flip between, or a clickable demo of the logic. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `diagnosing-bugs` | Finds hard bugs by building one fast command that reproduces the problem before guessing at a cause. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `to-questionnaire` | Turns a decision you can't make alone into a questionnaire for the person who can answer it. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `teach` | Teaches a topic over several sessions, with short lessons, quizzes and a record of what you learned. | [Matt Pocock](https://github.com/mattpocock/skills), MIT |
| `humanizer` | Rewrites text that reads as machine-generated so it sounds like the writer. | [blader/humanizer](https://github.com/blader/humanizer), MIT |
| `unslop` | Turns generic, AI-looking UI into a designed interface. My copy leaves out the story video feature. | [Damir Sokolovsky](https://github.com/heydamir/unslop), CC BY 4.0 |

The credited ones are reviewed copies, not live installs, so an upstream change can't alter my setup unnoticed. Each keeps its license.

`config/CLAUDE.md` also borrows ideas from [ponytail](https://github.com/DietrichGebert/ponytail), [andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) and [signal-over-slop](https://github.com/vitormanita/signal-over-slop), all MIT.

For code, I use the built-in `/code-review` and `/security-review`.

## Plugins

Not stored here — the code belongs to the marketplace authors. Install via `/plugins` in Claude Code.

All of them are currently switched off.

### MCP servers

Configured directly in `~/.claude.json` rather than through plugins, so they don't depend on which plugins are on. Connecting: `context7` (live library docs), `github` (issues, PRs, repos), `aws-docs`, `aws-pricing`, `strands`. Configured but currently failing to connect: `aws-core`, `aws-cdk`. Check with `claude mcp list`.

## Local model

`claude-local` (a `~/.zshrc` function, not stored here) runs Claude Code against a
model served locally by Ollama (`qwen3.5:35b-mlx`, Apple's MLX engine) instead of the
Anthropic API. It auto-starts Ollama if it isn't running and pre-warms the model
before handing off to `claude`.

It points `CLAUDE_CONFIG_DIR` at `~/.claude-local/`, which symlinks `CLAUDE.md`,
`skills/`, and `statusline-command.sh` back to `~/.claude/` so both configs share one
source of truth, with its own `settings.json` (dark theme, low effort — the local
model is slower) and its own `plugins/` and `projects/`.

## Keeping in sync

(this is more for me actually) When you change anything in `~/.claude/`, pull it into the repo with:

```bash
./sync.sh
git add -A && git commit -m "sync config" && git push
```

`sync.sh` copies only the skills named in the list at the top of the file, so a new skill stays private until you add it. It also prints anything still tracked here that no longer exists in `~/.claude`, because copying never deletes and a renamed skill would otherwise live on as a file nothing produced. It reports those rather than pruning: removing a file from the repo is a decision, not a side effect of a sync.

Not published, on purpose: `~/.claude/projects/*/memory/` and `settings.local.json`.

## Migrating to a new machine

```bash
cp config/CLAUDE.md ~/.claude/CLAUDE.md
cp config/settings.json ~/.claude/settings.json
cp config/statusline-command.sh ~/.claude/statusline-command.sh && chmod +x ~/.claude/statusline-command.sh
mkdir -p ~/.claude/skills && cp -r skills/* ~/.claude/skills/
```

Plugins aren't included here — reinstall the ones you need from the Claude Code marketplace.
