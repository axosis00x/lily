#!/usr/bin/env bash
# builds and opens the lilies on nixos, inside the environment from dev.nix
set -euo pipefail
cd "$(dirname "$0")"
env=$(nix-build --no-out-link dev.nix)
exec "$env/bin/lily-dev" -c 'exec blood "$@"' blood run --release "$@"
