#!/usr/bin/env bash
# Put ~/.xphage/bin on PATH for later steps and export the toolchain
# locations. Runs on every OS (Git Bash on Windows) so cached and
# fresh installs behave identically.
set -euo pipefail

home_dir="${HOME:-$USERPROFILE}"
xforge_home="${XFORGE_HOME:-$home_dir/.xphage}"
bin_dir="$xforge_home/bin"

if [ ! -d "$bin_dir" ]; then
  echo "::error::XPhage bin directory not found: $bin_dir" >&2
  exit 1
fi

# GITHUB_PATH wants a native path; cygpath converts on Windows.
if command -v cygpath >/dev/null 2>&1; then
  echo "$(cygpath -w "$bin_dir")" >> "${GITHUB_PATH:?}"
else
  echo "$bin_dir" >> "${GITHUB_PATH:?}"
fi
export PATH="$bin_dir:$PATH"

# Export native paths so later PowerShell steps work on Windows too.
native() {
  if command -v cygpath >/dev/null 2>&1; then cygpath -w "$1"; else printf '%s' "$1"; fi
}
{
  echo "XFORGE_HOME=$(native "$xforge_home")"
  toolchain_src="$xforge_home/toolchains/${XPHAGE_VERSION:?}/src"
  if [ -d "$toolchain_src" ]; then
    echo "XPHAGE_HOME=$(native "$toolchain_src")"
  fi
} >> "${GITHUB_ENV:?}"
