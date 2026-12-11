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

- `make install` copies `src/` to `$XDG_DATA_HOME/weird-file-names`. To try it without touching your
  home directory: `XDG_DATA_HOME=<scratch dir> make install`.
- CI runs MegaLinter on every PR. `src/` is excluded from the link check because its names are
  not valid glob patterns, which the link checker crashes on.

## Commits and merges

- Use [Conventional Commits](https://www.conventionalcommits.org).
- Squash-merge with the PR number in the subject, for example `feat: add files (#4)`.
- Add yourself to `AUTHORS.md`.
