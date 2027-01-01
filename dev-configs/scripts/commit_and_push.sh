#!/usr/bin/env bash

# Commits the changes under dev-configs/ by rewriting its commits instead of
# adding new ones, then force-pushes master. The history always ends with
#
#   Commit .bash/ -> Commit scripts/ -> Commit CLAUDE/ -> Commit lib/
#
# and is rebuilt from the first commit that a change affects:
#
#   .bash/ or scripts/ changed: all four commits
#   CLAUDE/ changed:            Commit CLAUDE/ and Commit lib/
#   only lib/ changed:          Commit lib/
#
# Only tracked or staged files are committed, so `git add` a new file first.

groups=('.bash' 'scripts' 'lib' 'CLAUDE')
branch='master'

abort() {
  echo "$1" >&2
  exit 1
}

cd "$(dirname "${BASH_SOURCE[0]}")/../.." || abort 'Failed to cd to github-profile directory; aborting.'

# Whether tracked or staged files under dev-configs/<group>/ differ from HEAD.
changed() {
  [ -n "$(git status --porcelain --untracked-files=no -- "dev-configs/$1")" ]
}

# The commit right before `Commit <group>/`, or before the first of several in a row.
commit_before() {
  local target
  target=$(git log --first-parent --format='%H %s' | awk -v subject="Commit $1/" '
    { hash = $1; sub(/^[^ ]+ /, "") }
    $0 == subject { found = hash; next }
    found { exit }
    END { print found }')
  [ -n "$target" ] && git rev-parse --verify --quiet "$target^"
}

# The files that the commits after <base> touch.
committed_since() {
  git log --first-parent --diff-merges=first-parent --format= --name-only "$1..HEAD" | sort --unique
}

push() {
  # Overwrites GitHub only if it still has the commit checked below.
  git push --force-with-lease="$branch:$remote" origin "$branch"
}

[ "$(git branch --show-current)" = "$branch" ] || abort "Not on $branch; aborting."
git fetch --quiet origin "$branch" || abort 'Failed to fetch from GitHub; aborting.'
remote=$(git rev-parse "origin/$branch")
git log --walk-reflogs --format=%H "$branch" | grep --quiet --line-regexp "$remote" ||
  abort "GitHub has commits that this clone does not (a merged pull request?). Run 'git pull' first; aborting."

git status --short

if changed '.bash' || changed 'scripts'; then
  first=0
elif changed 'CLAUDE'; then
  first=2
elif changed 'lib'; then
  first=3
else
  echo 'No changes to commit under dev-configs/.'
  [ "$(git rev-parse HEAD)" = "$remote" ] || push
  exit
fi

find_base() {
  base=$(commit_before "${groups[first]}") || abort "'Commit ${groups[first]}/' was not found in the history; aborting."
}

# A commit on top, such as a merged pull request, may have touched an earlier
# directory as well. Start from that directory then.
find_base
if [ "$first" -eq 3 ] && committed_since "$base" | grep --quiet '^"\?dev-configs/CLAUDE/'; then
  first=2
  find_base
fi
if [ "$first" -gt 0 ] && committed_since "$base" | grep --quiet --extended-regexp '^"?dev-configs/(\.bash|scripts)/'; then
  first=0
  find_base
fi

# Files outside these directories would drop out of the history.
others=$(committed_since "$base" | grep --invert-match --extended-regexp '^"?dev-configs/(\.bash|scripts|CLAUDE|lib)/')
[ -z "$others" ] || abort "The commits to rebuild also contain other files; aborting:
$others"

[ -z "${RSA_PASSWORD:-}" ] || { printf %s "$RSA_PASSWORD" | clip.exe && echo 'RSA password copied to clipboard'; }

previous=$(git rev-parse HEAD)
git reset --soft "$base" || abort 'Failed to reset; aborting.'
for group in "${groups[@]:first}"; do
  changed "$group" || continue
  git commit --quiet --message "Commit $group/" -- "dev-configs/$group" || {
    git reset --soft "$previous"
    abort "Failed to commit $group/. The previous commits are back and your changes are kept; nothing was pushed."
  }
done

git log --oneline "$base..HEAD"
push || abort "Failed to push. Run this script again to retry, or go back with: git reset --soft $previous"
