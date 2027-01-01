#!/bin/sh

# <category>/<repository>: the category is a local directory only, not a part of
# the repository name on GitHub.
repos=(
  Frameworks/botpress-accuracy-reporters
  Frameworks/tutorials
  'GitHubActions/github-wiki-organiser-action'
  'GitHubActions/pr-from-branch-action'
  'GitHubActions/pr-title-from-branch-action'
  'GitHubActions/readme-update-action'
  'GitHubActions/runtime-and-dependency-bump-action'
  Libraries/spreen-bump
  Libraries/spreen-clean
  Libraries/spreen-pr
  Libraries/spreen-readme
  Libraries/spreen-tracks
  Libraries/spreen-wiki
  Libraries/spreen-wiki.wiki
  Tools/coding-tests
  Tools/deep-learnings
  Tools/file-extension-converters
  Tools/json-data-sorters
  Tools/natural-language-processing
  Tools/template-creators
  Tools/web-scrapers
)

cd ~/Home/Development/personal/

for repo in "${repos[@]}"
do
  echo "========== Cloning $repo =========="
  # git creates the category directory when it does not exist yet.
  git clone --recurse-submodules "git@github.com:hayat01sh1da/${repo##*/}.git" "$repo"
  echo "========== Finished Cloning $repo =========="
done

cd -

echo "||====================||"
echo "||    COMPLETED 🎉    ||"
echo "||====================||"

exit 0
