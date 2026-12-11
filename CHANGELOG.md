# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.3.0] - 2026-12-11

### Added

- Add WSL and user installation (#38)

## [1.2.1] - 2026-12-11

### Fixed

- Archive package fixtures with newline names (#35)

## [1.2.0] - 2026-12-11

### Added

- Publish Debian and RPM packages (#31)

## [1.1.1] - 2026-12-11

### Fixed

- Resolve Homebrew symlink before finding fixtures (#28)

## [1.1.0] - 2026-12-11

### Added

- Add Homebrew distribution (#13)
- Automate release publishing (#15)

### Fixed

- Generate valid release changelog
- Preserve existing fixtures across platforms (#25)

## [1.0.0] - 2026-12-11

### Added

- Test fixtures in `src/`: file names with shell metacharacters, quotes, newlines, leading dashes and
    command-substitution patterns. Each `.txt` file holds a different Oscar Wilde quote.
- `make install` copies `src/` to `$XDG_DATA_HOME/weird-file-names`, falling back to
    `~/.local/share/weird-file-names`.
- `ACCESSIBILITY.md` and `SECURITY.md`. Security reports go through GitHub private vulnerability reporting.
- Toolchain pinned in `mise.toml` and `mise.lock`, with tasks `mise run lint`, `mise run fmt` and
    `mise run setup`.
- Git hooks managed by prek: Markdown, spelling, link, EditorConfig, YAML, GitHub Actions and
    commit-message checks.
- CI workflow: runs `mise run ci` and checks every commit message in a pull request against
    Conventional Commits.
- Renovate configuration for GitHub Actions, mise and pre-commit, and Dependabot for security updates.

### Changed

- Linting moved from MegaLinter to mise and prek.
- `CONTRIBUTING.md` now covers only the project's non-obvious rules.
- `.gitignore` reduced to macOS, run-log and secret entries.
- README lists the shell-special fixtures in its Features section.

### Removed

- MegaLinter workflow and configuration (`.github/workflows/mega-linter.yml`, `.mega-linter.yml`).

### Fixed

- README link to the file `bracket [ open.txt` renders correctly; brackets in link text are escaped.

<!-- Links -->

[1.0.0]: https://github.com/turboBasic/weird-file-names/releases/tag/v1.0.0
[1.1.0]: https://github.com/turboBasic/weird-file-names/releases/tag/v1.1.0
[1.1.1]: https://github.com/turboBasic/weird-file-names/releases/tag/v1.1.1
[1.2.0]: https://github.com/turboBasic/weird-file-names/releases/tag/v1.2.0
[1.2.1]: https://github.com/turboBasic/weird-file-names/releases/tag/v1.2.1
[1.3.0]: https://github.com/turboBasic/weird-file-names/releases/tag/v1.3.0
