#!/usr/bin/env bash
# Builds the site with Zola in Podman. The container only sees this repository.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IMAGE="ghcr.io/getzola/zola:v0.23.6"
PORT="${PORT:-1111}"

zola() { # <options of podman> -- <arguments of zola>
  local options=()
  while [[ "$1" != -- ]]; do options+=("$1"); shift; done
  shift
  podman run --rm --userns=keep-id --cap-drop=ALL --security-opt=no-new-privileges:true \
    "${options[@]}" -v "${ROOT}:/site:z" -w /site "${IMAGE}" "$@"
}

case "${1:-help}" in
  build) mkdir -p "${ROOT}/build" && zola --network=none -- build --force --output-dir build/site ;;
  check) zola --network=none -- check --skip-external-links ;;
  serve)
    echo "http://127.0.0.1:${PORT}"
    zola --init --tmpfs /tmp:rw,mode=1777 -p "127.0.0.1:${PORT}:${PORT}" -- serve --interface 0.0.0.0 --port "${PORT}" --base-url 127.0.0.1 --output-dir /tmp/site --force ;;
  *) echo "Usage: scripts/dev.sh build | check | serve   (PORT=1111)" ;;
esac
