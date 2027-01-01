#!/usr/bin/env bash

python_apps=(
  Frameworks/botpress-accuracy-reporters/python
  Frameworks/tutorials/python
  Libraries/spreen-bump/PyPI
  Libraries/spreen-clean/PyPI
  Libraries/spreen-pr/PyPI
  Libraries/spreen-readme/PyPI
  Libraries/spreen-tracks/PyPI
  Libraries/spreen-wiki/PyPI
  Tools/coding-tests/python
  Tools/deep-learnings
  Tools/file-extension-converters/python
  Tools/json-data-sorters/python
  Tools/natural-language-processing
  Tools/template-creators/python
  Tools/web-scrapers
)

ruby_apps=(
  Frameworks/botpress-accuracy-reporters/ruby
  Libraries/spreen-bump/RubyGem
  Libraries/spreen-clean/RubyGem
  Libraries/spreen-readme/RubyGem
  Libraries/spreen-pr/RubyGem
  Libraries/spreen-tracks/RubyGem
  Libraries/spreen-wiki/RubyGem
  Tools/coding-tests/ruby
  Tools/file-extension-converters/ruby
  Tools/json-data-sorters/ruby
  Tools/template-creators/ruby
)

js_apps=(
  Frameworks/tutorials/javascript
  Frameworks/tutorials/reactjs
  Frameworks/tutorials/ruby-on-rails/perfect-ruby-on-rails
  Frameworks/tutorials/typescript
  Tools/coding-tests/javascript
)

rails_apps=(
  Frameworks/botpress-accuracy-reporters/ruby-on-rails
  Frameworks/tutorials/ruby-on-rails/e-navigator
  Frameworks/tutorials/ruby-on-rails/perfect-ruby-on-rails
  Frameworks/tutorials/ruby-on-rails/restful-api
)

# Mirror the updated versions in requirements.lock back to requirements.txt,
# as the Python - Daily Dependencies Update workflows do.
mirror_requirements() {
  python <<'PY'
import re
from importlib.metadata import version
with open('requirements.txt') as f:
    lines = f.read().splitlines()
with open('requirements.txt', 'w') as f:
    for line in lines:
        m = re.match(r'([A-Za-z0-9._-]+)==\S+$', line.strip())
        f.write(f'{m.group(1)}=={version(m.group(1))}\n' if m else line + '\n')
PY
}

# Mirror the updated gem versions in Gemfile.lock back to the Gemfile, as the
# Ruby / Ruby on Rails - Daily Dependencies Update workflows do.
mirror_gemfile() {
  ruby <<'RUBY'
versions = File.read('Gemfile.lock').scan(/^    (\S+) \((\d+(?:\.\d+)*)\)$/).to_h
gemfile = File.read('Gemfile').gsub(/^(\s*gem '([^']+)', )'~> [^']+'/) do
  versions[$2] ? "#{$1}'~> #{versions[$2]}'" : $~[0]
end
File.write('Gemfile', gemfile)
RUBY
}

# Mirror the on-disk versions into the Environment section of the app's READMEs
# (and the description field of its package.json), as the daily workflows do.
# The rules live in spreen-bump, which ~/requirements.txt, ~/Gemfile and
# ~/package.json install; its commands would update the packages again, so only
# the mirroring is called here.
#
#     mirror_readmes <category>/<repo>/<app> <pip|gem|pnpm>
#
# The app path is split into the repository (its first two segments, which is
# where the git history lives) and the path of the app within it,
# which is . when the app is the repository itself.
mirror_readmes() {
  local app=$1 ecosystem=$2
  local category=${app%%/*} path=${app#*/}
  local repo=$base_dir/$category/${path%%/*} within=${path#*/}
  [ "$within" = "$path" ] && within=.
  # From the home directory, where the Node.js package is installed.
  ( cd ~ && case $ecosystem in
    pip)
      python - "$repo" "$within" <<'PY'
import sys
from spreen_bump import PackageUpdate
from spreen_bump.repository import Repository
PackageUpdate(repository=Repository(sys.argv[1]), directory=sys.argv[2]).mirror_to_documents()
PY
      ;;
    gem)
      ruby -r spreen_bump - "$repo" "$within" <<'RUBY'
SpreenBump::Package::Update.new(repository: SpreenBump::Repository.new(ARGV[0]), directory: ARGV[1]).mirror_to_documents
RUBY
      ;;
    pnpm)
      node --input-type=module - "$repo" "$within" <<'JS'
import { PackageUpdate, Repository } from 'spreen-bump';
const [repository, directory] = process.argv.slice(2);
new PackageUpdate({ repository: new Repository(repository), directory }).mirrorToDocuments();
JS
      ;;
  esac ) || echo "README mirroring failed in $app." >&2
}

cd ~/Home/Development/personal/ || { echo "Failed to cd to personal directory; aborting." >&2; exit 1; }
base_dir=$(pwd)

# The daily workflows upgrade the package managers on every run because each
# runner starts fresh; locally once per invocation is enough.
echo "========== Updating pip =========="
pip install --upgrade pip
# pip has just been upgraded, so skip its self-update check on every later run.
export PIP_DISABLE_PIP_VERSION_CHECK=1
echo "========== Updating Bundler =========="
gem update --system
gem install bundler

for python_app in "${python_apps[@]}"
do
  echo "========== Updating PyPI Library Dependencies in $python_app =========="
  # Guard the cd: the uninstall/overwrite steps below must only ever run
  # inside the intended app directory, never in an unexpected one.
  cd "$python_app" || { echo "Skipping $python_app: cannot enter directory." >&2; continue; }
    pip uninstall -y -r ~/requirements.lock
    # --no-compile: every app reinstalls the libraries only to be uninstalled
    # again by the next one, so byte-compiling them each time is wasted CPU and
    # disk writes. Python compiles a module on its first import anyway.
    sed -E 's/==.*//' requirements.txt | xargs pip install --upgrade --no-compile
    pip freeze > requirements.lock
    pip --version | awk '{print "pip==" $2}' >> requirements.lock
    mirror_requirements
  cd "$base_dir" || exit 1
  echo "========== Finished Updating PyPI Library Dependencies in $python_app =========="
done

pip install -r ~/requirements.txt --upgrade

# Only now, because the loop above uninstalls spreen-bump with the rest of
# ~/requirements.lock.
for python_app in "${python_apps[@]}"
do
  mirror_readmes "$python_app" pip
done

for ruby_app in "${ruby_apps[@]}"
do
  echo "========== Updating RubyGems Dependencies in $ruby_app =========="
  cd "$ruby_app" || { echo "Skipping $ruby_app: cannot enter directory." >&2; continue; }
    BUNDLE_FROZEN=false bundle update --bundler
    BUNDLE_FROZEN=false bundle update --all
    mirror_gemfile
  cd "$base_dir" || exit 1
  mirror_readmes "$ruby_app" gem
  echo "========== Finished Updating RubyGems Dependencies in $ruby_app =========="
done

for js_app in "${js_apps[@]}"
do
  echo "========== Updating npm Package Dependencies in $js_app =========="
  # Guard the cd: rm -rf below must never run in an unexpected directory.
  cd "$js_app" || { echo "Skipping $js_app: cannot enter directory." >&2; continue; }
    rm -rf node_modules
    # `corepack use` runs an install itself, so no separate `pnpm install`.
    corepack use pnpm@latest
    pnpm update
  cd "$base_dir" || exit 1
  mirror_readmes "$js_app" pnpm
  echo "========== Finished Updating npm Package Dependencies in $js_app =========="
done

for rails_app in "${rails_apps[@]}"
do
  echo "========== Updating RubyGems Dependencies in $rails_app =========="
  cd "$rails_app" || { echo "Skipping $rails_app: cannot enter directory." >&2; continue; }
    # Remember whether the app was already up, to leave it as it was found.
    running_before=$(docker-compose ps --services --filter status=running 2>/dev/null)
    docker-compose build
    docker-compose up -d
    docker-compose exec app gem update --system
    docker-compose exec app gem install bundler
    docker-compose exec -e BUNDLE_FROZEN=false app bundle update --bundler
    docker-compose exec -e BUNDLE_FROZEN=false app bundle update --all
    docker-compose exec app bundle exec rbs collection update
    # Stop the containers this script started, so that four application stacks
    # are not left running (and holding memory) once it finishes.
    [ -n "$running_before" ] || docker-compose stop
    mirror_gemfile
  cd "$base_dir" || exit 1
  mirror_readmes "$rails_app" gem
  echo "========== Finished Updating RubyGems Dependencies in $rails_app =========="
done

cd -

echo "||====================||"
echo "||    COMPLETED 🎉    ||"
echo "||====================||"

exit 0
