#!/usr/bin/env bash
# Build a Debian package from the checked-out release source.

set -euo pipefail

if [[ $# != 2 || ! "$1" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Usage: $0 MAJOR.MINOR.PATCH OUTPUT.deb" >&2
  exit 2
fi

script_dir="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/../.." && pwd)"
version="$1"
package="$2"
package_root="$(mktemp -d)"
trap 'rm -rf "$package_root"' EXIT

mkdir -p "$package_root/DEBIAN" "$package_root/usr/bin" "$package_root/usr/share" "$(dirname "$package")"
install -m 755 "$repo_root/bin/weird-file-names" "$package_root/usr/bin/weird-file-names"
tar -C "$repo_root" -czf "$package_root/usr/share/weird-file-names.tar.gz" src
cat > "$package_root/DEBIAN/control" <<EOF
Package: weird-file-names
Version: $version
Section: misc
Priority: optional
Architecture: all
Depends: bash, coreutils, findutils, tar
Maintainer: turboBasic <andrii7melnyk@proton.me>
Description: Unusual file names for testing shell scripts and applications
  Installs a command to copy the fixtures into a destination directory.
EOF
dpkg-deb --build --root-owner-group "$package_root" "$package"
