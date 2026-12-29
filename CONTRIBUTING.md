# Contributing

## The file names are the product

- Don't rename, normalize or "fix" a file name. Names with shell metacharacters, quotes, newlines
    and leading dashes are the test cases.
- Create such files from a script or an editor, never by typing the name into a shell:
    `$(touch pwned).txt` runs a command if it is typed unquoted.
- Some names cannot exist on Windows. Say so in the PR when a fixture depends on it.
- Each `.txt` file in `src/` holds a different Oscar Wilde quote. Keep the quotes unique, and check
    the wording and attribution against a primary source: quote sites often misattribute.

## Checks

- `make` (or `make install`) copies `src/` to `$XDG_DATA_HOME/weird-file-names` (or
    `~/.local/share/weird-file-names/` if `XDG_DATA_HOME` is unset). To try it without touching your
    home directory: `XDG_DATA_HOME=<scratch dir> make`.
- Run `mise run lint` before you push. It runs the same hooks as CI, and `src/` is excluded from all
    of them. `mise run fmt` fixes Markdown.
- Enable the Git hooks once with `mise run setup`; they then run on every commit.
- CI runs `mise run ci` on every PR and checks each commit message against Conventional Commits.

## Dependency updates

- Renovate cannot run `mise lock` for the pipx tools (its runner has no `uv`). The `mise lock`
    workflow redoes it on Renovate's PRs that change `mise.toml` and pushes the lock back with the
    release GitHub App's token, which needs Contents write access. The `gitIgnoredAuthors` entry in
    `.github/renovate.json` keeps Renovate updating a branch the workflow has pushed to.

## Commits and merges

- Use [Conventional Commits](https://www.conventionalcommits.org).
- Add `Changelog: skip` as a commit footer to omit an otherwise included commit from `CHANGELOG.md`.
- Squash-merge with the PR number in the subject, for example `feat: add files (#4)`.
- Add yourself to `AUTHORS.md`.

## Releases

- After CI passes on `main`, Actions opens or refreshes `release/next` with the `git-cliff` changelog
    and SemVer bump inferred from Conventional Commits. Review and merge that proposal, then create
    its annotated `vX.Y.Z` tag on `main` and publish the GitHub Release from that tag.
- Publishing a GitHub Release tests the generated Homebrew formula on macOS and Linux, then updates
    `turboBasic/homebrew-tap`. The `RELEASE_APP_CLIENT_ID` and `RELEASE_APP_PRIVATE_KEY` secrets
    must belong to a GitHub App installed on this repository and `turboBasic/homebrew-tap` with
    Contents write access; proposal creation also needs Pull Requests write access here.
