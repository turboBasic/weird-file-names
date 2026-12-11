# Accessibility

weird-file-names is a set of test files, installed into a directory with `make`. It has no interface
of its own: people use the files through a terminal, a file manager or their own scripts.

## Status

No accessibility evaluation has been done. The README is plain Markdown and embeds no images.

## Known limitations

- File names with newlines, emoji or shell metacharacters are hard to read, select and type in
    terminals and screen readers. They are the point of the project, so they stay.
- File names cannot carry alternative text, so each name must be understandable by itself.

## Reporting accessibility issues

Open a [GitHub issue](https://github.com/turboBasic/weird-file-names/issues/new). Include the command
or file you used, what happened, what you expected, and your operating system and assistive
technology if relevant.

## Ownership

The repository maintainer owns this statement and reviews it when the README or install instructions
change.
