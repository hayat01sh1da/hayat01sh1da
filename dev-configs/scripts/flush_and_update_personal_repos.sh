#!/bin/sh

cd ~/Home/Development/personal/ || { echo "Failed to cd to personal directory; aborting." >&2; exit 1; }
base_dir=$(pwd)

# Set once, and only when it is not set yet, instead of rewriting ~/.gitconfig
# for every repository on every run.
[ "$(git config --global --get submodule.recurse)" = true ] || git config --global submodule.recurse true

# The repositories are one level down, in category directories: <category>/<repository>/
for repo in */*/;
do
  # Only a directory that is a repository itself, not one inside a repository.
  [ -e "$repo/.git" ] || { echo "Skipping $repo: not a git repository." >&2; continue; }
  # Guard the cd: the force branch deletions below must only ever run inside
  # the intended repository, never in an unexpected working directory.
  cd "$repo" || { echo "Skipping $repo: cannot enter directory." >&2; continue; }
  echo "========== Flushing and Updating $repo =========="

  default_remote_branch=$(git rev-parse --abbrev-ref origin/HEAD)
  default_branch=${default_remote_branch#*/}

  if [ -n "$default_branch" ]; then
    git switch "$default_branch"
  else
    git switch -c "$default_branch" "$default_remote_branch"
  fi

  # One `git branch -D` for all branches instead of one process per branch.
  git branch | sed s/^[[:space:]]*// | grep -Ev "$default_branch" | xargs -r git branch -D --
  git branch -r | sed s/^[[:space:]]*// | grep -v ^origin/HEAD | grep -Ev "$default_remote_branch" | xargs -r git branch -rD --
  git pull --recurse-submodules
  git submodule update --remote --merge
  git stash clear
  echo "========== Finished Flushing and Updating $repo =========="
  cd "$base_dir" || exit 1
done

cd -

echo "||====================||"
echo "||    COMPLETED 🎉    ||"
echo "||====================||"

exit 0
