#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

is_wsl() {
  [[ -n "${WSL_DISTRO_NAME:-}" ]] || grep -qi microsoft /proc/version 2>/dev/null
}

if is_wsl; then
  target="windows.sh"
elif [[ "$OSTYPE" == darwin* ]]; then
  target="macos.sh"
elif [[ "$OSTYPE" == linux* ]]; then
  target="linux.sh"
else
  echo "Unsupported OS: $OSTYPE" >&2
  exit 1
fi

echo "Detected target: $target"
exec "$SCRIPT_DIR/scripts/$target"
