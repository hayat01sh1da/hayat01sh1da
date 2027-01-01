# Workspace Guide

This directory contains multiple independent GitHub repositories owned by `hayat01sh1da`, one git repository per subdirectory of the four category directories (since 2027-01-01; previously directly below this directory).  
Neither this directory nor a category directory is a git repository.

|Directory |Contents |Repositories |
|:-|:-|:-|
|`Frameworks/` |Applications built on frameworks |`botpress-accuracy-reporters`, `tutorials` |
|`GitHubActions/` |Published actions (§ 2-5) |`github-wiki-organiser-action`, `pr-from-branch-action`, `pr-title-from-branch-action`, `readme-update-action`, `runtime-and-dependency-bump-action` |
|`Libraries/` |Published packages (§§ 2-1 to 2-3) |`spreen-bump`, `spreen-clean`, `spreen-pr`, `spreen-readme`, `spreen-tracks`, `spreen-wiki`, `spreen-wiki.wiki` |
|`Tools/` |Everything else: scripts, studies and exercises |`coding-tests`, `deep-learnings`, `file-extension-converters`, `json-data-sorters`, `natural-language-processing`, `template-creators`, `web-scrapers` |

- Categories exist only locally: names and URLs on GitHub do not contain them. In this guide, a path that starts with a repository name (e.g. `spreen-wiki/RubyGem/`) is relative to its category directory (`Libraries/spreen-wiki/RubyGem/`).
- Loop over the repositories with `*/*/`, and quote the paths.
- `spreen-wiki.wiki` is a wiki mirror (of `spreen-wiki`, the repository renamed from `github-wiki-organisers` on 2026-07-13) — exclude it from cross-repo tasks unless explicitly requested.
- A new repository goes into its category, and into the lists of `clone_personal_repos.sh` and, if it has dependencies, `update_package_dependencies.sh`.
- The `*.sh` files here are copies of those in `../github-profile/dev-configs/scripts/`, which the shell aliases run: change both.

## 1. Recurring Task

### 1-1. Filling out Pull Request Description according to `.github/PULL_REQUEST_TEMPLATE.md`

When asked to summarise the changes of topic branches in each repository (in any phrasing, e.g. "Summarise the changes of topic branches in each repository according to PR template and export the reports as markdown files under each repository"), do the following:

Trigger phrases (non-exhaustive — match the intent, not the exact words):

- "Summarise the topic branches" — run the full task across all repositories.
- "Summarise the topic branch in `<repo>`" — run the task for that repository only.
- "Regenerate the PR descriptions" / "Update the PR descriptions for the new commits" — re-export the reports after further commits on the branches.

A one-off deviation stated in the same message (different filename, only committed changes, include working-tree changes, etc.) overrides these defaults for that run.

1. For each repository, diff the current topic branch against `master` (`git diff master...HEAD`).
2. Write the summary to `PR_DESCRIPTION.md` at the repository root, following that repository's `.github/PULL_REQUEST_TEMPLATE.md` structure exactly:
   - `## 1. Overview` — prose describing what the branch does and why.
   - `## 2. Key Changes & Differences` — the template's 4-column table
     (`|<Items> |Before |After |Changes & Differences |`). Adapt the first column's noun to the subject of the change (Gems / Libraries / Packages / Workflows / files). One row per changed item, derived from the actual diff.
   - `## 3. Summary` — outcome counts, follow-up actions, and operational notes.
   - `## 4. References` — absolute GitHub URLs to the changed files on the topic branch (`https://github.com/hayat01sh1da/<repo>/blob/<branch>/<path>`) plus relevant docs.
   - Markdown formatting of the prose sections: put each sentence on its own line ending with two trailing whitespaces (`  `, the `<br />` marker), and insert a blank line between passages. This applies to `PR_DESCRIPTION.md` and to PR descriptions posted on GitHub (§ 1-2).
3. Leave `PR_DESCRIPTION.md` untracked — never commit or push unless explicitly asked.
4. Skip repositories whose topic branch has no diff against `master`.

### 1-2. Opening Pull Requests

When explicitly asked to commit, push, and open PRs for work in the repositories, follow these conventions (a one-off deviation stated in the same message overrides them for that run).

Trigger phrases (non-exhaustive — match the intent, not the exact words):

- "Open PRs" / "Open pull requests in each repository" — run the full flow below (branch → commit → push → PR) in every repository with relevant changes.
- "Open a PR in `<repo>`" — run the full flow for that repository only.
- "Commit and push the changes" — create the branch, commit, and push only; do not open PRs.
- "Update the PRs" / "Reflect the new changes in the PRs" — commit and push further changes to the existing topic branches and refresh the PR descriptions.

1. Branch: `hayat01sh1da/<topic>/<kebab-case-summary>` created from `master`
   (e.g. `hayat01sh1da/github-actions/define-reviewers-and-assignees-in-daily-library-dependencies-update`).
2. Commit: only the files relevant to the task; message is an imperative sentence. A small change with a single purpose is one commit per repository, whose message matches the branch summary (e.g. "Define reviewers and assignees in daily library dependencies update"). Anything larger follows § 1-2-1.
3. PR title: `[<topic>] <Summary in Title Case>`
   (e.g. `[github-actions] Define Reviewers and Assignees in Daily Library Dependencies Update`).
4. PR description: the same 4-section `.github/PULL_REQUEST_TEMPLATE.md` structure as § 1-1, with References linking the changed files on the topic branch.
5. Reviewers: request `hayat01sh1da`. GitHub rejects this on PRs authored by hayat01sh1da's own token ("Review cannot be requested from pull request author") — skip in that case rather than failing; it only works on PRs authored by someone else (e.g. `github-actions[bot]`).
6. Assignees: `hayat01sh1da` and `claude[bot]`(if assignable).
  The API silently ignores unassignable users (HTTP 201, bot absent from the returned assignees) — the Claude GitHub App is now installed with access to **All repositories** ([installation 142769614](https://github.com/settings/installations/142769614), confirmed 2026-07-17), yet `claude[bot]` is *still* not assignable — test assignments on merged PRs (`pr-title-printers#96`, `spreen-wiki#125`) were silently ignored on 2026-07-17. This is a GitHub-side limitation (regular App bots are not valid assignees; only special-cased bots are), not a setup gap, so attempting it remains a harmless no-op; `github-actions[bot]` IS assignable even though `GET /repos/.../assignees/{user}` returns 404 for it (that endpoint is unreliable for bot accounts).
7. Base branch is always `master`; cross-repo runs cover every repo with relevant changes and skip the rest.
8. `pr-open --base master --dry-run --body <file>` (`spreen-pr` 0.2.0 or later) drafts the description from the diff, the commits and the template. Check the result: the reasons in the Overview come only from the commit messages, and the title is capitalised word by word (`[pypi] Add Pr Open Command`).

#### 1-2-1. Commit History

Make commits as small as possible, each holding everything that belongs together (decided 2026-12-31; worked examples: [spreen-bump#2](https://github.com/hayat01sh1da/spreen-bump/pull/2), [spreen-pr#219](https://github.com/hayat01sh1da/spreen-pr/pull/219)).

Trigger phrases (non-exhaustive — match the intent, not the exact words):

- "Organise the commit history" / "Commit by corresponding lib and test files" / "Commit by semantic unit" — apply the rules below, rebuilding the commits of an existing topic branch if necessary.

1. One commit per unit (a class or module): its source, its tests, its generated signatures and the `require` or `import` line that loads it. Do not split by kind of file (all sources, then all tests); this replaces the earlier rule for "commit by semantic unit".
2. Never mix Ruby and Python in one commit. The same unit gets one commit per language, with matching messages: "Add GitHub client to gem with tests" and "Add GitHub client to library with tests".
3. Order: linting and type-check settings, then the units with dependencies first and the command last, then "Document …", then "Prepare vX.Y.Z release" (version and `CHANGELOG.md`).
4. Every commit passes the tests, linters and type checks of its language on its own. Check each one, not only the last.
5. Put the reason for the change in the commit body where the subject does not say it.
6. Rebuilding a pushed branch needs `git push --force-with-lease`: only on topic branches, never on `master`. Confirm that the final content is identical to before, and refresh the PR description.
7. Merge with a merge commit; squashing would lose this history.

#### 1-2-2. Separating Pull Requests

In a repository with both a gem and a PyPI library, a new feature gets one pull request per package (decided 2026-12-31; worked examples: [spreen-pr#219](https://github.com/hayat01sh1da/spreen-pr/pull/219) and [#220](https://github.com/hayat01sh1da/spreen-pr/pull/220), [spreen-readme#142](https://github.com/hayat01sh1da/spreen-readme/pull/142) and [#143](https://github.com/hayat01sh1da/spreen-readme/pull/143)).

Trigger phrases (non-exhaustive — match the intent, not the exact words):

- "Open corresponding PRs to each language" / "Split the feature branch into 2 based on package types" — follow the steps below.

1. Create both branches from `master`, independent of each other: `hayat01sh1da/rubygem/<summary>` with only `RubyGem/`, and `hayat01sh1da/pypi/<summary>` with only `PyPI/`. Workflows of one ecosystem go with its package.
2. Titles: `[RubyGem] <Summary in Title Case>` and `[PyPI] <Summary in Title Case>`.
3. The root `README.md` and `CHANGELOG.md` describe both packages: make the identical change in both branches, so that they merge in either order without conflicts. Confirm this with `git merge-tree --write-tree`, in both orders.
4. Each description says which package it holds and that the other one has its own pull request.
5. When splitting an open pull request, open the two new ones, then close the old one with a comment that links to them.
6. Tag and publish only after both are merged.

Small changes that treat both packages alike (tests, documentation, workflows, release preparation) stay in one pull request, with commits still separated by language (e.g. [spreen-readme#144](https://github.com/hayat01sh1da/spreen-readme/pull/144)).

### 1-3. Daily Dependencies Update Workflows

The `daily-dependencies-update--*.yml` and `daily-runtime-update--*.yml` workflows (74 of them across 18 repositories, the 12 npm ones included, as of 2026-12-31) open their pull requests with `peter-evans/create-pull-request@v8`, mostly through `runtime-and-dependency-bump-action`, authored by `github-actions[bot]`.  
`reviewers`, `assignees` and the prefix of `branch` are `${{ github.repository_owner }}` (since 2026-12-31; previously `hayat01sh1da`), so they follow the owner of the repository the job runs in. Use that expression in new workflows too, not a fixed name, and not `github.actor`, because a scheduled run has no person who triggered it.

- **Decision (2026-09-07): keep that shape as it is.** The identity is not traded away to silence the CI approval prompt — `github-actions[bot]` stays the author and the repository owner stays the assignee and requested reviewer, and the approval click on each daily pull request is accepted as the cost. A cross-repository change that switched the action to a personal access token was prepared and then abandoned for this reason (closed on 2026-09-07: [coding-tests#211](https://github.com/hayat01sh1da/coding-tests/pull/211), [spreen-wiki#159](https://github.com/hayat01sh1da/spreen-wiki/pull/159) and 12 more, one per repository). Do not re-propose it without a new reason.
- **Why the prompt exists** (still true, so it does not need rediscovering): since [2026-06-11](https://github.blog/changelog/2026-06-11-bot-created-pull-requests-can-run-workflows-if-approved/) GitHub holds every workflow run of a pull request that `github-actions[bot]` creates *or updates* in the `action_required` state until a user with write access approves it — same-repository branches included, not just forks. Attempt 1 of such a run has `conclusion: action_required`; the approved re-run shows up as attempt 2.
- **No setting removes it.** `actions/permissions/fork-pr-contributor-approval` accepts only `first_time_contributors_new_to_github`, `first_time_contributors` and `all_external_contributors`, all of which describe fork contributors rather than bots; `can_approve_pull_request_reviews` governs whether Actions may create and approve pull requests, which does not affect the prompt. The gate keys on the identity that opens the pull request, so only replacing that identity removes it — with a personal access token (author becomes `hayat01sh1da`, which forfeits the `reviewers` input and self-approval) or a GitHub App installation token (author becomes `<app>[bot]`, which keeps both, at the cost of an App plus `APP_ID` and a private key per repository). Approving the held runs through `POST /actions/runs/{run_id}/approve` is not a shortcut: it needs a token with `actions: write` of its own, and is documented for fork pull requests.
- **A new repository needs that last setting switched on**, or its daily workflows cannot open pull requests: `PUT /repos/{owner}/{repo}/actions/permissions/workflow` with `can_approve_pull_request_reviews: true`, sending the current `default_workflow_permissions` along with it.
- **Requesting the owner as reviewer is only valid while the bot is the author.** If the identity ever does change to `hayat01sh1da`, that input has to go in the same commit: GitHub answers `Review cannot be requested from pull request author`, and the action rethrows that error (`src/github-helper.ts` downgrades only the collaborator-scope error to a warning), failing the workflow after the pull request has already been opened.

`daily-readme-update.yml` (`Daily README Update`, one in each of the 20 repositories, added 2026-12-31) runs `readme-update-action` at the same time and in the same shape. It has a purely functional name, because it covers every language of a repository.  
In `natural-language-processing` it sets `root-only: 'true'`: a README in `1_prerequisites/` would hold placeholders only.

### 1-4. Patching Security Alerts

Trigger phrases (non-exhaustive — match the intent, not the exact words):

- "Patch security vulnerabilities reported by Dependabot in `<links>`" — run the steps below for those repositories, leaving the fixes uncommitted (§ 3) unless the message also asks for pull requests.
- "Dismiss the alerts" — step 5 only.

1. Read the open alerts of both kinds: `GET /repos/{owner}/{repo}/dependabot/alerts?state=open` and `GET /repos/{owner}/{repo}/code-scanning/alerts?state=open`. A repository's Security page lists CodeQL findings as well, so "Dependabot" in a request may mean either.
2. A fixed version exists: update to it. For a transitive npm package, add an entry to `overrides` in `pnpm-workspace.yaml` (e.g. `parse5@>=7.0.0 <8.1.1: ^8.1.1`) and refresh the lockfile with `pnpm install --lockfile-only`. Then run `pnpm audit`, which also reports flaws in pnpm itself that Dependabot misses.
3. No fixed version exists: check whether the affected part is used at all, and report that. The daily update picks up the fix once it is released.
4. CodeQL findings: reproduce the problem before changing code, and fix the same weakness in the other language of a two-ecosystem repository even if only one is flagged. Alerts on `master` close only after the merge; `code-scanning/alerts?pr=<number>` shows what is still open on the pull request.
5. Dismiss only when the user agrees, with a reason and a comment: `not_used` for Dependabot, `false positive` for CodeQL.

The npm files of the profile repository (`../github-profile`, GitHub `hayat01sh1da/hayat01sh1da`, `dev-configs/lib/npm/`) are copies: `setup.sh` overwrites them from the home directory in WSL. Change `~/package.json`, `~/pnpm-workspace.yaml` and `~/pnpm-lock.yaml` too, or the next run undoes the fix (it did on 2026-12-31).

## 2. Production Release / Publish

### 2-1. RubyGems

Worked example: the `spreen-wiki` gem (sources in `spreen-wiki/RubyGem/`, module `SpreenWiki`, CLI `spreen`), published as [`spreen-wiki`](https://rubygems.org/gems/spreen-wiki) — v0.1.0 pushed manually on 2026-07-13, later releases automated. Copy its files as the canonical templates when publishing another gem.

Trigger phrases (non-exhaustive — match the intent, not the exact words). A tag push publishes immediately once the release workflow exists, so tagging/publishing needs the explicit "release"/"tag" phrasings below; anything vaguer stops at "prepare":

- "Release the RubyGem vX.Y.Z" / "Publish `<name>` vX.Y.Z to RubyGems" — run § 2-1-5 end-to-end: version bump + CHANGELOG re-sectioning on a topic branch and PR (§ 1-2); after that PR merges, push the `ruby-vX.Y.Z` tag (publishes via CI) and cut the GitHub Release.
- "Release vX.Y.Z for both RubyGems and PyPI" — run § 2-1-5 and § 2-2-5 together.
- "Prepare the RubyGem release" — § 2-1-5 step 1 only (bump + CHANGELOG + PR); do not tag.
- "Tag ruby-vX.Y.Z and cut the GitHub Release" — § 2-1-5 steps 2–3 only (for a version already on `master`).
- "Fill in the release description" — write or update a GitHub Release body in the § 2-1-5 format (works on drafts too).
- "Publish `<name>` as a RubyGem" (a new gem) — the full pipeline §§ 2-1-2 → 2-1-4.
- "Set up Trusted Publishing for `<name>`" — § 2-1-4 only.

#### 2-1-1. One-time setup (per account)

- Account at `https://rubygems.org` with MFA set to `UI and API`; `gem signin` locally (WSL).

#### 2-1-2. Packaging a new gem

- Verify the name is unclaimed (`gem search -r <name>` and the rubygems.org page) before committing to it.
- Flat module namespace (`FooBar`, not `Foo::Bar`), sources under `lib/<foo_bar>/`; if the gem name is dashed (`foo-bar`), add a shim `lib/foo-bar.rb` that requires `foo_bar` so both `require` paths work.
- Gemspec essentials: `version` read from `lib/<foo_bar>/version.rb`; `required_ruby_version`; `metadata` for homepage/source/changelog/bug-tracker URIs and `rubygems_mfa_required: 'true'`; explicit `files` list including any data files (templates); `bindir = 'exe'` + `executables` for CLIs.
- Ship `README.md`, `LICENSE.txt`, `CHANGELOG.md` (Keep a Changelog, numbered headings), RBS signatures in `sig/`.

#### 2-1-3. First publish

- **Through CI (preferred; worked examples `spreen-bump` v0.1.0 and `spreen-readme` v0.1.0, 2026-12-31)**: register a *pending* trusted publisher on RubyGems with the values of § 2-1-4, then push the `ruby-vX.Y.Z` tag. Since November 2026 RubyGems also requires the owner's account ID for this first release: pass `owner: ${{ vars.RUBYGEMS_OWNER_ID }}` to `rubygems/release-gem@v1` and set that repository variable. Gems that are already published do not need it.
- **Manually**: `gem build <name>.gemspec` → install the built gem locally and smoke-test the CLI/`require` → `gem push <name>-X.Y.Z.gem`.

#### 2-1-4. Automate releases with Trusted Publishing (OIDC, no API keys)

1. Register the publisher at `https://rubygems.org/gems/<name>/trusted_publishers`: GitHub Actions, repository owner/name, workflow filename `release--rubygem.yml`, environment `rubygems` (the one the workflow declares; create it with `PUT /repos/<owner>/<repo>/environments/rubygems`).
2. Rakefile: `require 'bundler/gem_helper'` + `Bundler::GemHelper.install_tasks` to define `rake release`. In a repo hosting multiple packages, set `Bundler::GemHelper.tag_prefix = 'ruby-'` **after** `install_tasks` — the class-level setter delegates to the instance that `install_tasks` creates, so assigning it earlier raises `NoMethodError: undefined method 'tag_prefix=' for nil`. (The `rake -T` description still renders the unprefixed tag; the runtime tag is computed lazily and honours the prefix.) A single-package repo can keep plain `vX.Y.Z` and drop the prefix.
3. Workflow (copy `spreen-wiki/.github/workflows/release--rubygem.yml`): triggers on the release-tag pattern (`ruby-v*`), `permissions: contents: write` + `id-token: write`, `ruby/setup-ruby` with `bundler-cache`, then `rubygems/release-gem@v1` — pass `working-directory` when the gem is not at the repo root. The action fetches existing tags first, so the tag that triggered the run is not re-created.
   On Ruby 4.1.0 the signing step fails (`sigstore-cli`/`protobug`), and the action publishes the gem unsigned; the release itself still succeeds (seen 2026-12-31).
4. **Ordering**: register the publisher and push tags for already-published versions *before* merging the workflow — a tag pushed after the workflow exists fires it, and re-publishing an existing version fails.

#### 2-1-5. Per release

1. Bump `lib/<foo_bar>/version.rb`, the gem's own entries in `Gemfile.lock` and the version in the README's install example, move the `Unreleased` `CHANGELOG.md` entries under the new version, merge to `master`.
2. `git tag ruby-vX.Y.Z && git push origin ruby-vX.Y.Z` — the workflow builds and publishes. A tag runs the workflow file of the commit it points to, so a tag from before a workflow fix has to be moved; do that only while the version is unpublished.
3. Cut a GitHub Release for the tag, titled `[RubyGem] vX.Y.Z`: a one-line install lead (`gem install <name>`), then numbered Keep-a-Changelog sections (`## 1. Added`, `2. Changed`, `3. Deprecated`, `4. Removed` — omit empty ones, derive bullets from `CHANGELOG.md`), and a final numbered `Full Changelog` section linking the tag's commits/compare.

API quirk: PATCHing a *draft* release without `tag_name` silently resets its tag to `untagged-…` — always include `tag_name` in the payload.

### 2-2. PyPI

Worked example: the `spreen-wiki` library (sources in `spreen-wiki/PyPI/`, package `spreen_wiki`, CLI `spreen`), published as [`spreen-wiki`](https://pypi.org/project/spreen-wiki/) — v0.1.0 uploaded manually on 2026-07-13, later releases automated. Copy its files as the canonical templates when publishing another library.

Trigger phrases (non-exhaustive — match the intent, not the exact words; the same explicit-authorization rule as § 2-1 applies):

- "Release the PyPI library vX.Y.Z" / "Publish `<name>` vX.Y.Z to PyPI" — run § 2-2-5 end-to-end: version bump + CHANGELOG re-sectioning on a topic branch and PR (§ 1-2); after that PR merges, push the `python-vX.Y.Z` tag (publishes via CI) and cut the GitHub Release.
- "Release vX.Y.Z for both RubyGems and PyPI" — run § 2-1-5 and § 2-2-5 together.
- "Prepare the PyPI release" — § 2-2-5 step 1 only (bump + CHANGELOG + PR); do not tag.
- "Tag python-vX.Y.Z and cut the GitHub Release" — § 2-2-5 steps 2–3 only (for a version already on `master`).
- "Fill in the release description" — write or update a GitHub Release body in the § 2-1-5 format (works on drafts too).
- "Publish `<name>` as a PyPI library" (a new library) — the full pipeline §§ 2-2-2 → 2-2-4.
- "Set up Trusted Publishers for `<name>`" — § 2-2-4 only.

#### 2-2-1. One-time setup (per account)

- Accounts at `https://pypi.org` and `https://test.pypi.org` with 2FA; `pip install build twine` for manual publishing.

#### 2-2-2. Packaging a new library

- Verify the name is unclaimed on pypi.org before committing to it (PyPI normalises `_`/`-`, so `foo-bar` and `foo_bar` collide).
- `src/` layout: package `src/<foo_bar>/`, snake_case package name even when the PyPI project name is dashed.
- `pyproject.toml` essentials: `[build-system]` (setuptools), `version`, `requires-python`, `license` + `license-files`, `classifiers`, `[project.urls]`, `[project.scripts]` for CLIs, `[tool.setuptools.package-data]` for shipped data files (loaded via `importlib.resources`), `py.typed` for typed packages.
- Ship `README.md`, `LICENSE.txt`, and the shared `CHANGELOG.md`.

#### 2-2-3. First publish

- **Through CI (preferred; worked examples `spreen-bump` v0.1.0 and `spreen-readme` v0.1.0, 2026-12-31)**: register a *pending* trusted publisher on PyPI with the values of § 2-2-4, then push the `python-vX.Y.Z` tag.
- **Manually**: `python -m build` → `twine check dist/*` → rehearse on TestPyPI (`twine upload -r testpypi` + smoke install) → `twine upload dist/*`.

#### 2-2-4. Automate releases with Trusted Publishers (OIDC, no API keys)

1. Register the publisher at `https://pypi.org/manage/project/<name>/settings/publishing/`: GitHub, repository owner/name, workflow name `release--pypi.yml`, environment name `pypi`.
2. Create the matching GitHub deployment environment (`PUT /repos/<owner>/<repo>/environments/pypi`); the two names must stay in sync or the OIDC exchange is rejected with `Publisher with matching claims was not found`. A mistyped environment name on PyPI caused exactly that for `spreen-bump` (2026-12-31); correct the entry, then rerun the failed job.
3. Workflow (copy `spreen-wiki/.github/workflows/release--pypi.yml`): triggers on the release-tag pattern (`python-v*`); a `build` job makes sdist/wheel (`python -m build`, `working-directory` when not at the repo root) and uploads `dist/` as an artifact; a separate `publish` job bound to `environment: pypi` holds the only `id-token: write` grant, downloads the artifact, and runs `pypa/gh-action-pypi-publish@release/v1`.
4. **Ordering**: same as § 2-1-4 — publisher registration and tags for already-published versions come before the workflow lands.

#### 2-2-5. Per release

1. Bump `version` in `pyproject.toml`, `__version__` in `src/<foo_bar>/version.py` where the package has one, and the version in the README's install example, move the `Unreleased` `CHANGELOG.md` entries under the new version, merge to `master`.
2. `git tag python-vX.Y.Z && git push origin python-vX.Y.Z` — the workflow builds and publishes.
3. Cut a GitHub Release titled `[PyPI] vX.Y.Z`, same format as § 2-1-5 with the install lead `pip install <name>` (or `pipx`).

### 2-3. npm

Worked example: the `spreen-wiki` package (sources in `spreen-wiki/npm/`, written in TypeScript, CLI `wiki-organise`), published as [`spreen-wiki`](https://www.npmjs.com/package/spreen-wiki). All six `spreen-*` packages were first published on 2026-12-31 as v1.0.0. Copy its files as the canonical templates when publishing another package.

Trigger phrases (non-exhaustive — match the intent, not the exact words; the same explicit-authorization rule as § 2-1 applies):

- "Release the npm package vX.Y.Z" / "Publish `<name>` vX.Y.Z to npm" — run § 2-3-5 end-to-end: version bump + CHANGELOG on a topic branch and PR (§ 1-2); after that PR merges, push the `npm-vX.Y.Z` tag (publishes via CI) and cut the GitHub Release.
- "Prepare the npm release" — § 2-3-5 step 1 only (bump + CHANGELOG + PR); do not tag.
- "Tag npm-vX.Y.Z and cut the GitHub Release" — § 2-3-5 steps 2–4 only (for a version already on `master`).
- "Publish `<name>` as an npm package" (a new package) — the full pipeline §§ 2-3-2 → 2-3-4.
- "Set up trusted publishing on npm for `<name>`" — § 2-3-4 only.

#### 2-3-1. One-time setup (per account)

- Account at `https://www.npmjs.com` with 2FA; `npm login` in WSL. Registering a trusted publisher requires 2FA.

#### 2-3-2. Packaging a new package

- Verify the name is unclaimed (`npm view <name>`) before committing to it.
- Sources in `npm/` (lowercase, unlike `RubyGem/` and `PyPI/`): `src/`, `test/`, `exe/` for CLIs, compiled by `tsc` to `dist/`.
- `package.json` essentials: `"type": "module"`, `exports` with `types`, `bin`, `files` (`dist` and `exe` only), `engines`, `repository` with `directory: npm`, `packageManager` (pnpm), `prepack` for the build.
- Ship `README.md` and `LICENSE.txt`; the shared `CHANGELOG.md` stays at the repository root. `.node-version` at the repository root pins Node.js for development.
- pnpm comes from npm (`npm install --global pnpm@<version>`), not from Corepack, which Node.js 25 and later do not ship.

#### 2-3-3. First publish

npm has no pending publisher as RubyGems and PyPI do: the package must exist before its publisher can be registered. So the first version is a pre-release that the user publishes by hand.

1. Build it in a separate clone, so that the version change never reaches the repository: `npm version X.Y.Z-rc.0 --no-git-tag-version` → `pnpm install --frozen-lockfile` → `pnpm pack` → install the archive elsewhere and smoke-test the CLI and `import`.
2. The user runs `npm login` and `npm publish ./<name>-X.Y.Z-rc.0.tgz --tag next --access public`.
3. Register the publisher (§ 2-3-4), then push the `npm-vX.Y.Z` tag: CI publishes the real version.

#### 2-3-4. Automate releases with trusted publishing (OIDC, no npm tokens)

1. Create the GitHub deployment environment first: `PUT /repos/<owner>/<repo>/environments/npm`.
2. The user registers the publisher: `npm trust github <name> --file release--npm.yml --repo <owner>/<repo> --env npm --allow-publish --yes`. For several packages, choose the option to skip 2FA for 5 minutes at the first prompt, and pause 2 seconds between them. Check with `npm trust list <name>`.
3. Push the tag within 48 hours: npm drops a new publisher that is not used by then.
4. Workflow (copy `spreen-wiki/.github/workflows/release--npm.yml`): triggers on `npm-v*`; a `build` job compares the tag with `package.json` and packs; a separate `publish` job bound to `environment: npm` holds the only `id-token: write` grant and runs `npm publish`, which adds the provenance. It skips a version that is on npm already.

#### 2-3-5. Per release

1. Bump `version` in `npm/package.json` and the version in the README's install example if there is one, move the `Unreleased` `CHANGELOG.md` entries under the new version, merge to `master`.
2. `git tag npm-vX.Y.Z && git push origin npm-vX.Y.Z` — the workflow builds and publishes.
3. Wait until the version can be installed: a green workflow only means that npm accepted it. Processing took 5 to 10 minutes on 2026-12-31. Then smoke-test it, and check the provenance with `npm audit signatures`.
4. Cut a GitHub Release titled `[npm] vX.Y.Z`, same format as § 2-1-5 with the install lead `npm install --global <name>`.

### 2-4. Ruby on Rails Apps

The chosen $0 production target for the Ruby on Rails apps (decided 2026-07-12) is an **Oracle Cloud "Always Free" ARM VM (VM.Standard.A1.Flex, up to 4 OCPUs / 24 GB RAM) deployed with Kamal** — "The Rails Way" — not a PaaS. Rationale: Heroku/Railway/Fly.io no longer have free tiers, Render's free tier cold-starts and its free Postgres expires, while Oracle's Always Free VMs are always-on and pair naturally with Kamal.

- When asked about deploying, provisioning, or CI/CD for production of the Rails apps, assume the target is the Oracle Cloud Always Free VM driven by Kamal (Docker-based).
- Each Rails app root has `config/deploy.yml`, `Dockerfile.production`, `bin/docker-entrypoint`, and `.kamal/secrets` (env-references only — safe to commit).
- All four apps share one VM: kamal-proxy routes by hostname; MySQL runs as a per-app Kamal accessory on the internal Docker network.
- Kamal runs from WSL (Ubuntu, rbenv-style login shell), cross-building `arm64` images and pushing them to `ghcr.io/hayat01sh1da/<app>`.

### 2-5. Publishing and installing a package with GitHub Actions

The fourth distribution channel after §§ 2-1/2-2/2-3: a public GitHub Action that installs the published package inside a consumer's workflow and runs it on a schedule — the adoption path for CI-cron tools. Worked example: [`github-wiki-organiser-action`](https://github.com/hayat01sh1da/github-wiki-organiser-action), listed on the Marketplace as **GitHub Wiki Organiser** (v0.1.0, 2026-07-15) — a composite action that checks out the caller's `<repo>.wiki`, runs the organiser (pip-backed, `spreen-wiki` pinned), and commits/pushes when there is a diff. Copy its files as the canonical templates.

Published actions, all on the Marketplace (as of 2027-01-01):

|Action |Marketplace name |Runs |
|:-|:-|:-|
|[`github-wiki-organiser-action`](https://github.com/hayat01sh1da/github-wiki-organiser-action) |GitHub Wiki Organiser |`spreen-wiki` |
|[`pr-title-from-branch-action`](https://github.com/hayat01sh1da/pr-title-from-branch-action) |PR Title from Branch (archived on GitHub as of 2027-01-01: read-only, no further releases) |`spreen-pr` (`pr-title`) |
|[`runtime-and-dependency-bump-action`](https://github.com/hayat01sh1da/runtime-and-dependency-bump-action) |Runtime and Dependency Bump |`spreen-bump` |
|[`pr-from-branch-action`](https://github.com/hayat01sh1da/pr-from-branch-action) |PR from Branch |`spreen-pr` (`pr-open`) |
|[`readme-update-action`](https://github.com/hayat01sh1da/readme-update-action) |README Update |`spreen-readme` |

Note the naming split: functional repo/display names for search (`uses:` lines and the Marketplace), brand kept in the `branding:` icon and the underlying packages.

Trigger phrases (non-exhaustive — match the intent, not the exact words):

- "Publish `<name>` as a GitHub Action" / "Create the GitHub Action for `<package>`" — the full pipeline §§ 2-5-1 → 2-5-3.
- "Release the action vX.Y.Z" — § 2-5-3 steps 2–4 (tag, Release, floating major tag).
- "Add the `<name>` action to `<repo>`'s workflows" — § 2-5-4 in the consuming repository.

#### 2-5-1. Repository layout (Marketplace requirements)

- One action per repository, `action.yml` at the repository root, repository public — Marketplace accepts nothing else.
- `action.yml` must carry `name` (unique across the Marketplace), `description` (**< 125 characters** — the Marketplace rejects longer ones at publish time), and `branding` (`icon` + `color`) to be listable.
- Ship `README.md` (with a copy-pasteable `uses:` example), `LICENSE.txt`, and `CHANGELOG.md` (same Keep-a-Changelog, numbered-heading format as everywhere else).

#### 2-5-2. Designing the action

- Prefer a **composite** action that installs the already-published package instead of duplicating its code: `actions/setup-python` → `pip install <package>` (or `ruby/setup-ruby` → `gem install <name>`) → run the CLI. The package stays the single source of behaviour; the action is a thin adapter, so publish the package first (§§ 2-1/2-2).
- When both ecosystems host the package, back the action with **PyPI** — a runtime-economics choice, not a registry ranking: runners' preinstalled Python already satisfies a `>= 3.10` floor (a gem needing Ruby >= 3.4 pays a `ruby/setup-ruby` toolchain install on every consumer run), preinstalled `pipx` isolates the CLI from the consumer's own Python packages, and the action's startup tax is multiplied across every scheduled run of every consumer. Pick one backend only — supporting both doubles the input surface for zero user-visible benefit.
- Pin the package version in the action (`pip install <package>==X.Y.Z`) and bump it per action release — an unpinned install makes old action tags silently change behaviour.
- Declare `inputs:` for every CLI flag consumers may set (for the wiki organiser: `command`, `group-by`, `language`, `home-overflow`, `wiki-repository`, `template-dir`, `token`, `slack-webhook-url`), with defaults matching the CLI's; mark secrets-carrying inputs clearly and never `echo` them.
- Side effects (committing and pushing results, Slack notifications) should be opt-in via inputs, and the README must state which permissions/secrets the caller needs (`contents: write`, a token that can push to the wiki, webhook URLs).
- Helper composite actions that merely wrap dominant incumbents (`stefanzweifel/git-auto-commit-action`, `slackapi/slack-github-action`, `ruby/setup-ruby`, `actions/setup-python`) stay internal under `.github/actions/` — do not publish those.

#### 2-5-3. Publishing to the Marketplace

1. Validate the action end-to-end from a real consuming workflow before listing it. Two-stage pattern from the worked example: a `CI - Action` workflow in the action repository itself dry-runs the action (`push: false`, `uses: ./`) against a real wiki on every `action.yml` change — covering checkout → install → run; the real *push* validation must run from a workflow inside the target repository, because `GITHUB_TOKEN` can only push to the calling repository's own wiki (cross-repo pushes need a PAT).
   An action that opens pull requests can be tried after its first release without touching `master`: push a temporary branch whose workflow runs on `push` to that branch only, check the pull requests, then close them and delete the branches (done for `pr-from-branch-action` and `readme-update-action` in [spreen-readme#145](https://github.com/hayat01sh1da/spreen-readme/pull/145) and [#146](https://github.com/hayat01sh1da/spreen-readme/pull/146), 2026-12-31).
2. Tag `vX.Y.Z` (plain SemVer — the action lives in its own repository, so no ecosystem prefix) and cut a GitHub Release titled `vX.Y.Z` in the § 2-1-5 note format.
3. On the Release form, tick **"Publish this Action to the GitHub Marketplace"** (first time requires accepting the Marketplace agreement; the checkbox only appears when `action.yml` satisfies § 2-5-1).
4. Maintain a floating major tag so consumers can pin `@v1` and still receive fixes: `git tag -f v1 vX.Y.Z && git push -f origin v1`. Cut `v1.0.0` only after validation on a real wiki; breaking input changes bump the major (`v2`).
   **Automated since 2027-01-01**: `release--action.yml` (`Release - Action`, identical in all action repositories except the archived `pr-title-from-branch-action`) does the Release of step 2 and this step when a `vX.Y.Z` tag is pushed, with the notes taken from `CHANGELOG.md`. So per release: merge the version preparation, then `git tag vX.Y.Z && git push origin vX.Y.Z`. The tag runs the workflow file of its own commit, so that commit has to contain it. Step 3 is needed only for the first listing: v1.1.0 of `runtime-and-dependency-bump-action` appeared on the Marketplace without it (2027-01-01). Check the listing after each release, and tick the box if the version is missing. Copy the file into every new action repository.

#### 2-5-4. Installing (consuming) the action

- In the consuming repository's workflow: `uses: hayat01sh1da/<action-repo>@v1` with the `with:` inputs; grant only the permissions the README demands.
- Version pinning policy: `@v1` (floating major) for own repositories; exact `@vX.Y.Z` or a full commit SHA where supply-chain rigour matters.
- Scheduled consumers follow § 3's cron conventions (document times in JST).

## 3. Conventions

- **Always use the WSL (Ubuntu) terminal for all work** — run every shell command (git, package managers, builds, releases, file operations) inside WSL, never PowerShell/cmd on the Windows side.
- Never commit, push, or open PRs unless explicitly asked; when asked, follow § 1-2.
- Published packages follow the **`spreen-<function>` branded-house naming** (decided 2026-07-17): gem, PyPI and npm names are identical per tool (`spreen-wiki`, `spreen-pr`, `spreen-tracks`, `spreen-clean`, `spreen-bump`, `spreen-readme`; all published as of 2026-12-31), CLI commands stay functional (`spreen`, `track-delimiter`, `file-clean`, `readme-update`; `spreen-pr` has two, `pr-title` and `pr-open`; `spreen-bump` has one per language, `bump-python`, `bump-ruby` and `bump-node`), and Marketplace action repos stay function-first with the `-action` suffix (§ 2-5). `spreen-bump` replaces the shared shell scripts for daily runtime and package updates in Python and Ruby (2026-12-31): the daily workflows run it through [`runtime-and-dependency-bump-action`](https://github.com/hayat01sh1da/runtime-and-dependency-bump-action). The action supports Node.js since v0.2.0 (`bump-node`, pnpm only; 2026-12-31), and the JavaScript projects of `coding-tests` and `tutorials` use it too, so no repository needs `.github/scripts/` any more (2027-01-01). `update_package_dependencies.sh` calls the library of `spreen-bump` to mirror versions to the READMEs. New tools take the next `spreen-<function>` suffix rather than a fresh naming discussion; opt out only for reputational isolation of a genuinely risky tool or where no README story surface exists. The repositories were renamed to match on 2026-07-17 — `pr-title-printers` → `spreen-pr`, `itunes-file-delimiter-replacers` → `spreen-tracks`, `file-cleaners` → `spreen-clean` (GitHub redirects the old URLs; local clone remotes updated). All local directories were renamed to match (`spreen-tracks`/`spreen-clean` on 2026-07-17, `pr-title-printers` → `spreen-pr` confirmed done by 2026-07-17).
- Long-running work is tracked on a GitHub issue that serves as the living record — the worked example is [`spreen-wiki#106`](https://github.com/hayat01sh1da/spreen-wiki/issues/106) (the packaging/publishing plan). When asked to reflect progress or a conversation onto the issue (trigger phrases: "Update the issue according to the current progress", "Write this discussion down on the issue", "Reflect `<X>` on the issue"), edit the issue **body** via the REST API rather than adding comments:
  - Check off completed checklist items in place, appending **`Done (YYYY-MM-DD)`** markers with links to the evidence (PRs, releases, workflow runs, registry pages).
  - Keep a status callout (`> [!NOTE]`) near the top summarising what is live and what remains; update it when a phase completes.
  - Record decisions discussed in conversation as their own numbered sections or sub-bullets (e.g. naming rationale, publishing policy), including the *why*, dated. When a decision is later revised, annotate the revision in place instead of deleting the original record.
  - Corrections to previously documented procedures (e.g. a snippet that turned out wrong) are fixed in place with a dated correction note.
  - Runbook-grade knowledge that outgrows the issue (procedures, trigger phrases, lessons like API quirks or size limits) is promoted into this Workspace Guide; the issue keeps the project-specific history.
- Never commit diffs until the user has committed them himself. Task requests like "fix it" authorize editing working trees (and API-side changes) only — leave all changes as uncommitted working-tree edits and report what is ready. Only run the branch/commit/push/PR flow when the message unambiguously asks for it (e.g. "commit and push", "open PRs").
- Commits must be RSA-signed — the Protect Default Branch rule rejects unsigned commits. The signing step is interactive and user-side: when `git commit` prompts for (or blocks on) the signature, refer to `RSA_PASSWORD` on `~/.bash_profile`. Never bypass signing (`--no-gpg-sign`, `commit.gpgsign=false`).
- The `gh` CLI is not installed. Use the GitHub REST API instead, with the token from Git Credential Manager (`printf 'protocol=https\nhost=github.com\n\n' | git credential fill`); never print the token. Repo-level GitHub settings (e.g. Actions permissions) can be changed the same way.
- Repositories hosting packages for both ecosystems keep the sources in **camel-case ecosystem directories `RubyGem/` and `PyPI/`** (decided 2026-07-17 on spreen-pr#101, matching spreen-wiki's layout; spreen-pr briefly used `ruby/`→`rubygem/`/`python/`→`pypi/` before aligning). Windows gotcha: `core.ignorecase=true` hides case-only renames — a directory renamed in Explorer stays lowercase in the index (and on the case-sensitive CI runners) until re-recorded with `git rm -r --cached <old> && git add <New>`; verify with `git ls-files`, and remember `.github/actions/*` composite actions carry `working-directory` values that must be updated with the workflows.
- GitHub Actions workflows are named **job first, ecosystem second** (decided 2026-10-27; previously ecosystem first, e.g. `rubygem--ci.yml` / `RubyGem - CI`): files follow `ci--{ecosystem}.yml`,
  `daily-dependencies-update--{ecosystem}.yml`, `daily-runtime-update--{ecosystem}.yml`, and `release--{ecosystem}.yml` (lowercase suffixes, `--` delimiter, e.g. `--rubygem` / `--pypi` / `--npm`); workflow names follow
  `CI - {Ecosystem}`, `Daily Dependencies Update - {Ecosystem}`, `Daily Runtime Update - {Ecosystem}`, and `Release - {Ecosystem}` (e.g. `* - RubyGem` / `* - PyPI` / `* - npm`). A sub-project goes after the ecosystem (`ci--ruby-on-rails--e-navigator.yml` / `CI - Ruby on Rails - e-Navigator`). Workflows with purely functional names (e.g. `notify-wiki-count-by-namespace.yml`) are outside this scheme.
  The RubyGems/PyPI/npm trusted publishers are registered against `release--rubygem.yml` / `release--pypi.yml` / `release--npm.yml` — renaming a release workflow requires re-registering its publisher first.
- Scheduled workflows document cron times in JST (e.g. `0 15 * * *` = 0:00 JST).
- README Actions Status badges use the legacy name-based URL format
  (`https://github.com/hayat01sh1da/<repo>/workflows/<Workflow%20Name>/badge.svg`); keep them in sync with workflow name changes, and keep the badge block sorted in alphabetical order of the labels (case-insensitive, ignoring the `Actions Status:` prefix).
