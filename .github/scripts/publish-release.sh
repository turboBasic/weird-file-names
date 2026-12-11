#!/usr/bin/env bash
# Validate a release proposal, create its tag and release, and publish its packages.
#
# Usage:
#   .github/scripts/publish-release.sh
#
# Requires GitHub Actions to set EVENT_NAME, MERGE_SHA, PR_TITLE, RUNNER_TEMP, GH_TOKEN, and GH_REPO.

set -euo pipefail

main() {
  local script_dir repo_root merge_sha version tag
  script_dir="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  repo_root="$(cd "$script_dir/../.." && pwd)"
  cd "$repo_root"

  merge_sha="${MERGE_SHA:?MERGE_SHA must be set}"
  version="$(resolve_version)"
  verify_changelog_version "$version"
  verify_merge_target "$merge_sha"

  tag="v$version"
  publish_tag "$tag" "$merge_sha"
  publish_github_release "$tag" "$version"
  .github/scripts/publish-release-packages.sh "$tag"
}

resolve_version() {
  local version
  if [[ "${EVENT_NAME:?EVENT_NAME must be set}" == workflow_dispatch ]]; then
    version="$(sed -nE 's/^## \[([0-9]+\.[0-9]+\.[0-9]+)\].*/\1/p' CHANGELOG.md | head -n 1)"
    [[ -n "$version" ]]
  else
    [[ "${PR_TITLE:?PR_TITLE must be set}" =~ ^chore\(release\):\ (prepare|propose)\ v([0-9]+\.[0-9]+\.[0-9]+)$ ]]
    version="${BASH_REMATCH[2]}"
  fi
  printf '%s\n' "$version"
}

verify_changelog_version() {
  local version="$1" changelog_version
  changelog_version="$(sed -nE 's/^## \[([0-9]+\.[0-9]+\.[0-9]+)\].*/\1/p' CHANGELOG.md | head -n 1)"
  [[ "$changelog_version" == "$version" ]]
}

verify_merge_target() {
  local merge_sha="$1"
  [[ "$merge_sha" =~ ^[0-9a-f]{40}$ ]]
  git fetch origin +refs/heads/main:refs/remotes/origin/main --quiet
  git merge-base --is-ancestor "$merge_sha" origin/main
  [[ "$(git rev-parse HEAD)" == "$merge_sha" ]]
}

publish_tag() {
  local tag="$1" merge_sha="$2"
  if git ls-remote --exit-code origin "refs/tags/$tag" >/dev/null 2>&1; then
    git fetch origin "$tag" --quiet
    [[ "$(git rev-parse "$tag^{commit}")" == "$merge_sha" ]]
  else
    git config user.name 'github-actions[bot]'
    git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
    git tag --annotate "$tag" --message "Release $tag" "$merge_sha"
    gh auth setup-git
    git push origin "refs/tags/$tag"
  fi
}

publish_github_release() {
  local tag="$1" version="$2" notes="$RUNNER_TEMP/release-notes.md"
  awk -v version="$version" \
    '$0 == "## [" version "]" || index($0, "## [" version "] - ") == 1 { found=1; next }
      found && /^## \[/ { exit }
      found { print }' CHANGELOG.md > "$notes"
  [[ -s "$notes" ]]
  if ! gh release view "$tag" >/dev/null 2>&1; then
    gh release create "$tag" --title "$tag" --notes-file "$notes"
  fi
}

main "$@"
