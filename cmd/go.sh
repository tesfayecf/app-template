#!/usr/bin/env bash
# Runs Go in server/ with its workspace (downloaded modules, toolchains and tools) in server/.go, which
# is git-ignored, instead of the ~/go that Go creates by default. Go can only change that per user or per
# command, not per project.
#
#   ./cmd/go.sh test ./...
#   ./cmd/go.sh clean -modcache   # empties server/.go; Go makes its files read-only, so rm -rf fails

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GO_BIN="${GO_BIN:-go}"

if ! command -v "${GO_BIN}" >/dev/null 2>&1; then
    echo "Go binary not found: ${GO_BIN}" >&2
    echo "Install Go or run with GO_BIN=/absolute/path/to/go" >&2
    exit 1
fi

export GOPATH="${ROOT_DIR}/server/.go"
export GOMODCACHE="${GOPATH}/pkg/mod"

cd "${ROOT_DIR}/server"
exec "${GO_BIN}" "$@"
