#!/usr/bin/env bash
# Build and attach Debian and RPM packages to a published GitHub release.
#
# Usage:
#   .github/scripts/publish-release-packages.sh TAG
#
# Example:
#   .github/scripts/publish-release-packages.sh v1.2.0

set -euo pipefail

main() {
  if [[ $# != 1 ]]; then
    echo "Usage: $0 vMAJOR.MINOR.PATCH" >&2
    return 2
  fi
  if [[ ! "$1" =~ ^v([0-9]+\.[0-9]+\.[0-9]+)$ ]]; then
    echo "Expected a version tag like v1.2.0" >&2
    return 2
  fi

  local script_dir repo_root run_temp release_tag version package_root deb_package rpm_package
  script_dir="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  repo_root="$(cd "$script_dir/../.." && pwd)"
  run_temp="${RUNNER_TEMP:?RUNNER_TEMP must be set}"
  release_tag="$1"
  version="${release_tag#v}"
  package_root="$run_temp/package-root"
  deb_package="$run_temp/weird-file-names_${version}_all.deb"
  rpm_package="$run_temp/rpmbuild/RPMS/noarch/weird-file-names-$version-1.noarch.rpm"

  build_deb "$repo_root" "$package_root" "$deb_package" "$version"
  smoke_check_deb "$deb_package" "$run_temp"
  build_rpm "$package_root" "$run_temp" "$version"
  smoke_check_rpm "$rpm_package" "$run_temp"
  gh release upload "$release_tag" "$deb_package" "$rpm_package" --clobber
}

build_deb() {
  local repo_root="$1" package_root="$2" package="$3" version="$4"
  mkdir -p "$package_root/DEBIAN" "$package_root/usr/bin" "$package_root/usr/share"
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
  [[ "$(dpkg-deb --field "$package" Architecture)" == all ]]
}

smoke_check_deb() {
  local package="$1" run_temp="$2" newline_filename=$'file\nwith\nnew lines.txt'
  local extracted="$run_temp/deb-extracted" destination="$run_temp/deb-smoke"
  dpkg-deb --extract "$package" "$extracted"
  "$extracted/usr/bin/weird-file-names" "$destination"
  [[ -f "$destination/$newline_filename" ]]
  printf 'keep this file' > "$destination/normal_file.txt"
  "$extracted/usr/bin/weird-file-names" "$destination"
  [[ "$(cat "$destination/normal_file.txt")" == 'keep this file' ]]
}

build_rpm() {
  local package_root="$1" run_temp="$2" version="$3"
  local topdir="$run_temp/rpmbuild" source="$run_temp/weird-file-names-$version"
  if ! command -v rpmbuild >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install --yes rpm
  fi
  mkdir -p "$topdir/BUILD" "$topdir/BUILDROOT" "$topdir/RPMS" \
    "$topdir/SOURCES" "$topdir/SPECS" "$topdir/SRPMS" "$source/usr"
  cp -a "$package_root/usr/." "$source/usr/"
  tar -C "$run_temp" -czf "$topdir/SOURCES/weird-file-names-$version.tar.gz" "weird-file-names-$version"
  cat > "$topdir/SPECS/weird-file-names.spec" <<EOF
Name: weird-file-names
Version: $version
Release: 1
Summary: Unusual file names for testing shell scripts and applications
License: MIT
BuildArch: noarch
Requires: bash, coreutils, findutils, tar
Source0: weird-file-names-$version.tar.gz

%description
Installs a command to copy unusual file name fixtures into a destination directory.

%prep
%setup -q

%install
mkdir -p %{buildroot}/usr/bin %{buildroot}/usr/share
install -m 755 usr/bin/weird-file-names %{buildroot}/usr/bin/weird-file-names
install -m 644 usr/share/weird-file-names.tar.gz %{buildroot}/usr/share/weird-file-names.tar.gz

%files
/usr/bin/weird-file-names
/usr/share/weird-file-names.tar.gz
EOF
  rpmbuild --define "_topdir $topdir" -bb "$topdir/SPECS/weird-file-names.spec"
}

smoke_check_rpm() {
  local package="$1" run_temp="$2" newline_filename=$'file\nwith\nnew lines.txt'
  local root="$run_temp/rpm-root" destination="$run_temp/rpm-smoke"
  mkdir -p "$root"
  sudo rpm --root "$root" --initdb
  sudo rpm --root "$root" --nosignature --nodeps --install "$package"
  [[ "$(sudo rpm --root "$root" -q --qf '%{ARCH}' weird-file-names)" == noarch ]]
  "$root/usr/bin/weird-file-names" "$destination"
  [[ -f "$destination/$newline_filename" ]]
  printf 'keep this file' > "$destination/normal_file.txt"
  "$root/usr/bin/weird-file-names" "$destination"
  [[ "$(cat "$destination/normal_file.txt")" == 'keep this file' ]]
}

main "$@"
