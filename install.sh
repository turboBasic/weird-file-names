#!/usr/bin/env bash
# Install weird-file-names and its fixtures for the current user.
# Usage: curl -fsSL https://raw.githubusercontent.com/turboBasic/weird-file-names/main/install.sh | bash

set -euo pipefail

main() {
    local data_home bin_home
    data_home="${XDG_DATA_HOME:-$HOME/.local/share}/weird-file-names"
    bin_home="${XDG_BIN_HOME:-$HOME/.local/bin}"

    if [[ -d src && -f bin/weird-file-names ]]; then
        install_files "$PWD" "$data_home" "$bin_home"
    else
        install_from_archive "$data_home" "$bin_home"
    fi
}

install_files() {
    local repo_root="$1" data_home="$2" bin_home="$3"
    mkdir -p "$data_home" "$bin_home"
    cp -a "$repo_root/src/." "$data_home/"
    install -m 755 "$repo_root/bin/weird-file-names" "$bin_home/weird-file-names"
}

install_from_archive() (
    local data_home="$1" bin_home="$2" repo_root
    repo_root="$(mktemp -d)"
    trap 'rm -rf -- "$repo_root"' EXIT

    if command -v curl >/dev/null 2>&1; then
        curl -fsSL https://github.com/turboBasic/weird-file-names/archive/refs/heads/main.tar.gz \
            | tar -xz --strip-components=1 -C "$repo_root"
    elif command -v wget >/dev/null 2>&1; then
        wget -qO- https://github.com/turboBasic/weird-file-names/archive/refs/heads/main.tar.gz \
            | tar -xz --strip-components=1 -C "$repo_root"
    else
        echo 'install.sh requires curl or wget to download the project files.' >&2
        exit 1
    fi

    install_files "$repo_root" "$data_home" "$bin_home"
)

main "$@"
