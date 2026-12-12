#!/usr/bin/env bash
# Install through the official xforge unified installer, which
# downloads checksum-verified release archives for xforge, the
# XPhage compiler and (unless disabled) XPM. No server of our own:
# everything comes from GitHub Releases.
set -euo pipefail

export XFORGE_HOME="${XFORGE_HOME:-$HOME/.xphage}"

args=("${XFORGE_VERSION:?}" --compiler-version "${XPHAGE_VERSION:?}")
case " $(printf '%s' "${COMPONENTS:-xpm}" | tr ',' ' ') " in
  *" xpm "*) args+=(--xpm-version "${XPM_VERSION:?}") ;;
  *) args+=(--no-xpm) ;;
esac

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fsSL https://raw.githubusercontent.com/xphage-lang/xforge/main/scripts/install.sh \
  -o "$tmp/install.sh"
sh "$tmp/install.sh" "${args[@]}"
