#!/usr/bin/env bash
# Resolve "latest" inputs to concrete release versions so the cache
# key and the outputs always name exactly what gets installed.
set -euo pipefail

resolve() {
  local repo="$1" want="$2" tag
  want="${want#v}"
  if [ "$want" != "latest" ] && [ -n "$want" ]; then
    printf '%s' "$want"
    return
  fi
  tag="$(curl -fsSL "https://api.github.com/repos/${repo}/releases/latest" \
    | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' \
    | head -n 1)"
  if [ -z "$tag" ]; then
    echo "::error::Could not resolve the latest release of ${repo}" >&2
    exit 1
  fi
  printf '%s' "${tag#v}"
}

xphage_version="$(resolve xphage-lang/XPhage "${INPUT_VERSION:-latest}")"
xforge_version="$(resolve xphage-lang/xforge "${INPUT_XFORGE_VERSION:-latest}")"

components="$(printf '%s' "${INPUT_COMPONENTS:-xpm}" | tr ',' ' ')"
xpm_version=""
case " ${components} " in
  *" xpm "*)
    xpm_version="$(resolve xphage-lang/XPM "${INPUT_XPM_VERSION:-latest}")"
    ;;
esac

{
  echo "xphage-version=${xphage_version}"
  echo "xforge-version=${xforge_version}"
  echo "xpm-version=${xpm_version}"
} >> "${GITHUB_OUTPUT:?GITHUB_OUTPUT is not set}"

echo "XPhage ${xphage_version}, xforge ${xforge_version}, XPM ${xpm_version:-disabled}"
