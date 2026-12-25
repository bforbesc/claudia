#!/bin/sh
# Claude Code status line: model, context, usage limits, project and branch.
# Quiet by default. Color appears only when something needs attention.

sep=$(printf '\037')
fields=$(jq -r '
  def pct: if . == null then "" else floor end;
  # "Opus" becomes "Opus 5.6": the version comes from the model id when the name lacks it.
  def model_name:
    (.display_name // "Claude") as $name
    | if $name | test("[0-9]") then $name
      else ([(.id // "") | capture("claude-[a-z]+-(?<major>[0-9]{1,2})(-(?<minor>[0-9]{1,2}))?(?![0-9])")][0]) as $v
      | if $v then "\($name) \($v.major)" + (if $v.minor then ".\($v.minor)" else "" end) else $name end
      end;
  def left: if . == null then "" else [((. - now) / 60 | ceil), 0] | max end;
  [ (.workspace.project_dir // .cwd // "" | split("/") | last // ""),
    (.workspace.current_dir // .cwd // ""),
    (.model // {} | model_name),
    (.effort.level // ""),
    (.context_window.used_percentage | pct),
    (.rate_limits.five_hour.used_percentage | pct),
    (.rate_limits.five_hour.resets_at | left),
    (.rate_limits.seven_day.used_percentage | pct),
    (.rate_limits.seven_day.resets_at | left)
  ] | map(tostring | gsub("[[:cntrl:]]"; "")) | join("\u001f")')

IFS=$sep read -r project dir model effort ctx five five_left week week_left <<EOF
$fields
EOF

esc=$(printf '\033')
dim="${esc}[2m" orange="${esc}[38;5;166m" red="${esc}[31m" reset="${esc}[0m"

# Sets $color: none below 60%, orange from 60%, red from 80%.
pick_color() {
  color=
  [ "$1" -ge 60 ] && color=$orange
  [ "$1" -ge 80 ] && color=$red
  return 0
}

# Sets $time from minutes: 45m, 2h10m, 3d4h.
format_time() {
  if [ "$1" -ge 1440 ]; then time="$(($1 / 1440))d$(($1 % 1440 / 60))h"
  elif [ "$1" -ge 60 ]; then time="$(($1 / 60))h$(($1 % 60))m"
  else time="${1}m"
  fi
}

line=
add() { line="${line:+$line ${dim}·${reset} }$1"; }

# Usage limit: name, percent, minutes until it resets.
add_limit() {
  pick_color "$2"
  part="${dim}$1${reset} ${color}$2%${reset}"
  if [ -n "$3" ]; then format_time "$3"; part="$part ${dim}↻${time}${reset}"; fi
  add "$part"
}

add "$model${effort:+ ${dim}${effort}${reset}}"

if [ -n "$ctx" ]; then
  pick_color "$ctx"
  bar= i=0
  while [ $i -lt 10 ]; do
    if [ $((i * 10)) -lt "$ctx" ]; then bar="${bar}━"; else bar="${bar}${reset}${dim}─"; fi
    i=$((i + 1))
  done
  hint=
  [ "$ctx" -ge 80 ] && hint=" ${red}/compact soon${reset}"
  add "${dim}context${reset} ${color}${bar}${reset} ${color}${ctx}%${reset}${hint}"
fi

[ -n "$five" ] && add_limit 5h "$five" "$five_left"
# The weekly limit matters only once half of it is gone.
[ -n "$week" ] && [ "$week" -ge 50 ] && add_limit week "$week" "$week_left"

# The project comes last and is the first thing a narrow terminal drops.
width=${COLUMNS:-100}
if [ "$width" -ge 104 ] && [ -n "$project" ]; then
  branch=
  [ "$width" -ge 130 ] && branch=$(git -C "$dir" --no-optional-locks branch --show-current 2>/dev/null)
  [ "${#branch}" -gt 24 ] && branch="$(printf '%.23s' "$branch")…"
  add "${project}${branch:+ ${dim}${branch}${reset}}"
fi

printf '%s\n' "$line"
