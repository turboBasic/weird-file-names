# Agent instructions

- Keep this file procedural: point to the source of truth instead of narrating implementation.
- Before changing fixtures, checks, commits, or releases, read the matching section in `CONTRIBUTING.md`.
- Before changing user-facing behavior, read `README.md`.
- The Homebrew formula is generated in `.github/workflows/publish-homebrew.yml`; make formula and test changes there,
preserving the macOS and Linux checks.
- A retag changes the release archive and formula checksum. After an authorized retag, rerun the publisher and verify
the tap formula.
