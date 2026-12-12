#!/usr/bin/env bash
# Resolve "latest" inputs to concrete release versions so the cache
# key and the outputs always name exactly what gets installed.
# Uses the github.com release redirect first (no API rate limit);
# falls back to the API, authenticated when a token is available.
set -euo pipefail

resolve() {
  local repo="$1" want="$2" tag="" url
  want="${want#v}"
  if [ "$want" != "latest" ] && [ -n "$want" ]; then
    printf '%s' "$want"
    return
  fi
  url="$(curl -sSI "https://github.com/${repo}/releases/latest" \
    | tr -d '\r' | awk 'tolower($1)=="location:"{print $2}')"
  tag="$(printf '%s' "$url" | sed -n 's|.*/tag/||p')"
  if [ -z "$tag" ]; then
    local auth=()
    if [ -n "${GITHUB_TOKEN:-}" ]; then
      auth=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
    fi
    tag="$(curl -fsSL "${auth[@]}" \
      "https://api.github.com/repos/${repo}/releases/latest" \
      | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' \
      | head -n 1)" || tag=""
  fi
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
