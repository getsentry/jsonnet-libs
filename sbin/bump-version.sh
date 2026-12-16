#!/bin/sh
# Sets the package version in pyproject.toml and in the matching uv.lock entry.
# craft runs it from the package directory.
# Usage: sbin/bump-version.sh PACKAGE OLD_VERSION NEW_VERSION
set -eu

package=$1
old_version=$2
new_version=$3

echo "Current version: ${old_version}"
echo "Bumping version: ${new_version}"

if grep -qxF "version = \"${new_version}\"" pyproject.toml; then
    echo "pyproject.toml already has version ${new_version}" >&2
    exit 1
fi

export PACKAGE="${package}" NEW_VERSION="${new_version}"
perl -pi -e 's/^version = "[^"]*"$/version = "$ENV{NEW_VERSION}"/' pyproject.toml
perl -0777 -pi -e 's/^(name = "\Q$ENV{PACKAGE}\E"\nversion = )"[^"]*"$/$1"$ENV{NEW_VERSION}"/m' ../uv.lock

# Fail when a pattern above stopped matching.
grep -qxF "version = \"${new_version}\"" pyproject.toml
perl -0777 -ne 'exit(/^name = "\Q$ENV{PACKAGE}\E"\nversion = "\Q$ENV{NEW_VERSION}\E"$/m ? 0 : 1)' ../uv.lock
