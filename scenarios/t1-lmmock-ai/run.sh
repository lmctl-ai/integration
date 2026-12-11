#!/usr/bin/env bash
# T1: published lmscript -> lmctl -> miniplayer (ACP) -> HTTP -> lmmock llm-api server.
# lmmock owns the mock lifetime: `lmmock exec` binds 127.0.0.1:0, exports LMMOCK_URL, runs drive.sh and
# propagates its exit code. No background process and no fixed port.
set -euo pipefail
cd "$(dirname "$0")"
: "${INTEGRATION_ASSETS_LMMOCK:?INTEGRATION_ASSETS_LMMOCK is unset: install lmmock with the examples.tar.gz extra asset}"
examples=$(mktemp -d)
tar xzf "$INTEGRATION_ASSETS_LMMOCK/examples.tar.gz" -C "$examples"
lmmock --version
# lmctl 0.2.521+ dropped the miniplayer provider (its `lmplayer` provider is the unrelated OpenCode fork), so this
# chain cannot run there. Skip loudly instead of failing; the 0.2.450 pin keeps T1 covered.
lint=$(lmctl lint team.lmctl 2>&1 || true)
if printf '%s' "$lint" | grep -q 'Invalid provider'; then
  echo "SKIP $(basename "$PWD"): lmctl $(lmctl --version) has no miniplayer provider"; exit 0
fi
lmctl --version
exec lmmock exec --builtin llm-api -- bash "$PWD/drive.sh"
