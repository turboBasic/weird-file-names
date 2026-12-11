# Security Policy

## Supported versions

Only the latest commit on `main` is supported.

## Reporting a vulnerability

Do not open a public issue for a vulnerability. Report it privately through
[GitHub's private vulnerability reporting](https://github.com/turboBasic/weird-file-names/security/advisories/new).

## Scope

The repository holds test files and a Makefile that copies them. File names here contain shell
metacharacters on purpose, so a tool that misbehaves on one is a bug in that tool. Report it to
that tool's maintainers. Report a problem in this repository itself, such as a committed secret or
a Makefile recipe that writes outside its install directory, through the process above.

## Response

The maintainer reviews reports as time allows. No response or fix time is guaranteed.
