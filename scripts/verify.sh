#!/usr/bin/env bash
set -euo pipefail

home_dir="${HOME:-$USERPROFILE}"
export PATH="${XFORGE_HOME:-$home_dir/.xphage}/bin:$PATH"

xphage --version
xforge version || xforge --version
case " $(printf '%s' "${COMPONENTS:-xpm}" | tr ',' ' ') " in
  *" xpm "*) xpm --version ;;
esac
