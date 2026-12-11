# weird-file-names-💩

[![License: MIT][license-badge]][license]

<div align="center"> <img src="docs/images/logo.png" alt="weird-file-names-💩" width="640"> </div>

Creates a directory with weird file names for testing how your shell scripts and applications
behave with such files.

Files are installed into `$XDG_DATA_HOME/weird-file-names/` directory
(`~/.local/share/weird-file-names/` when `XDG_DATA_HOME` is unset).

## Features

- Normal files: [normal_file.txt]
- Files with spaces in the name: [a  bc.txt]
- Files with names ending with spaces: [dir  /  file&nbsp;&nbsp;]
- Files with space in the name within directory with spaces in the name: [a  dir/some settings.json]
- Nested directories with spaces in the name: [a  dir/b  dir/c   .txt]
- Executable files with spaces in the name: [a  dir/script file.sh]
- Files with new lines in the name: [file<br>with<br>new lines.txt] &nbsp; &nbsp;<br/>
(_even GitHub can't show it in the browser_ :relaxed:)
- Files and dirs with Emojis: [dir with 💩 emoji/.file with emoji 💩 rc]
- Files with shell special symbols in the name:
    - [dollar $ sign.txt](src/dollar%20%24%20sign.txt)
    - [paren ( open.txt](src/paren%20%28%20open.txt)
    - [bracket \[ open.txt](src/bracket%20%5B%20open.txt)
    - [brace { open.txt](src/brace%20%7B%20open.txt)
    - [single ' quote.txt](src/single%20%27%20quote.txt)
    - [double " quote.txt](src/double%20%22%20quote.txt)
    - [bang ! mark.txt](src/bang%20%21%20mark.txt)
    - [hash # sign.txt](src/hash%20%23%20sign.txt)
    - [less < than.txt](src/less%20%3C%20than.txt)
    - [greater > than.txt](src/greater%20%3E%20than.txt)
    - [amp & sign.txt](src/amp%20%26%20sign.txt)
- Files with a command substitution in the name: [$(touch pwned).txt](src/%24%28touch%20pwned%29.txt)
- Files with both quote types in the name: [quote's "and" both.txt](src/quote%27s%20%22and%22%20both.txt)
- Files with a leading dash in the name: [-leading dash.txt](src/-leading%20dash.txt)

## Installation

### End users (Homebrew)

Once the Homebrew formula is published, install it with:

```bash
brew install turboBasic/tap/weird-file-names
```

### Ubuntu (.deb)

Download `weird-file-names_<version>_all.deb` from the [latest release][releases], then install it with:

```bash
sudo apt install ./weird-file-names_<version>_all.deb
```

This installs the `weird-file-names` command and its fixtures.

### Fedora, RHEL, CentOS (.rpm)

Download `weird-file-names-<version>-1.noarch.rpm` from the [latest release][releases], then install it with:

```bash
sudo dnf install ./weird-file-names-<version>-1.noarch.rpm
```

This installs the `weird-file-names` command and its fixtures.

After installing, copy the test files into a directory with:

```bash
weird-file-names [PATH]
```

If `PATH` is omitted, files go into `./weird-file-names/`. Existing files are left untouched.

### Developers

Install the files into `$XDG_DATA_HOME/weird-file-names/` (or `~/.local/share/weird-file-names/` if
`XDG_DATA_HOME` is unset) with:

```bash
make
```

## License

[MIT][license].

<!-- Links -->

[normal_file.txt]: src/normal_file.txt
[a  bc.txt]: src/a%20%20bc.txt
[dir  /  file&nbsp;&nbsp;]: src/dir%20%20/%20%20file%20%20
[a  dir/some settings.json]: src/a%20%20dir/some%20settings.json
[a  dir/script file.sh]: src/a%20%20dir/script%20file.sh
[a  dir/b  dir/c   .txt]: src/a%20%20dir/b%20%20dir/c%20%20%20.txt
[dir with 💩 emoji/.file with emoji 💩 rc]: src/dir%20with%20💩%20emoji/.file%20with%20emoji%20💩%20rc
[file<br>with<br>new lines.txt]: src/file%0Awith%0Anew%20lines.txt
[license]: LICENSE
[license-badge]: https://img.shields.io/badge/license-MIT-blue.svg
[releases]: https://github.com/turboBasic/weird-file-names/releases/latest
