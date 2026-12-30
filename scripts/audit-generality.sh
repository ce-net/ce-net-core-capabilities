#!/usr/bin/env sh
set -eu

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
BIN="${CE_CAP_INSTALL_BIN:-$ROOT/dist/ce-cap-install}"

if [ ! -x "$BIN" ]; then
  BIN="$(command -v ce-cap-install || true)"
fi
if [ -z "$BIN" ] || [ ! -x "$BIN" ]; then
  echo "FAIL: ce-cap-install binary not found" >&2
  exit 1
fi

echo "=== 1. Verifying all 7 package descriptors with Pure Blood ce-cap-install ==="
count=0
for f in "$ROOT"/packages/*/.well-known/ce-capability.json; do
  "$BIN" verify "$f" >/dev/null
  echo "  PASS: ${f#"$ROOT"/}"
  count=$((count + 1))
done
if [ "$count" -ne 7 ]; then
  echo "FAIL: expected 7 package descriptors, found $count" >&2
  exit 1
fi

echo "=== 2. Scanning repository for personal paths, private IPs, loopback leaks & secrets ==="
hits=0
for f in "$ROOT"/README.md "$ROOT"/LICENSE "$ROOT"/package.blood "$ROOT"/main.blood "$ROOT"/src/*.blood \
         "$ROOT"/packages/*/.well-known/*.json "$ROOT"/packages/*/.cell/*.json \
         "$ROOT"/packages/*/systemd/*.template "$ROOT"/web/index.html \
         "$ROOT"/web/.well-known/*.json "$ROOT"/web/api/*.json "$ROOT"/web/api/trana/*; do
  [ -f "$f" ] || continue
  # Skip src/security.blood and src/tests.blood only for generic test tokens; scan all deliverables strictly
  case "$f" in
    */src/security.blood|*/src/tests.blood) continue ;;
  esac
  if grep -En '(/Users/|/home/|127\.0\.0\.1:7780|192\.168\.|10\.77\.|100\.(80|98|120|122)\.|@[a-z]+mail\.com|@i[c]loud\.com|BEGIN.*PRIVATE KEY|AKIA[0-9A-Z]{16}|ghp_|github_pat_)' "$f" >/dev/null 2>&1; then
    echo "  FAIL: generality/secret violation in $f" >&2
    hits=$((hits + 1))
  fi
done

if [ "$hits" -ne 0 ]; then
  echo "AUDIT FAILED ($hits violating files)" >&2
  exit 1
fi

echo "AUDIT PASS: 7/7 descriptors valid, 0 personal/loopback/secret leaks."
