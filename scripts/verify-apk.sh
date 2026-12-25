#!/usr/bin/env bash
# Verify the Xiaodou APK published by this repository.
#
# Usage:
#   ./scripts/verify-apk.sh [path-to-apk]
#
# Defaults track the latest published release (see README "Quick facts").
# Maintainers publishing a new version must update the EXPECTED_* values
# below in the same commit as README.md and checksums.txt. For verifying
# an older release without editing the script, override via environment:
#   EXPECTED_SHA256=... EXPECTED_SIZE=... ./scripts/verify-apk.sh old.apk
set -euo pipefail

APK="${1:-xiaodou_16.4.0_com.larus.doubaom.apk}"

EXPECTED_NAME="${EXPECTED_NAME:-xiaodou_16.4.0_com.larus.doubaom.apk}"
EXPECTED_SHA256="${EXPECTED_SHA256:-ef0d2aae524fed050bd6426ceb3e4e0cbe70ac49c9302106492c84472a2771e1}"
EXPECTED_SIZE="${EXPECTED_SIZE:-465583182}"
EXPECTED_PACKAGE="${EXPECTED_PACKAGE:-com.larus.doubaom}"
EXPECTED_VERSION_NAME="${EXPECTED_VERSION_NAME:-16.4.0}"
EXPECTED_CERT_SHA256="${EXPECTED_CERT_SHA256:-ff04b47ec9dd20b79f758af67a184926db00ac55cfd2a01e03fba9a1dca9de2a}"

fail() { echo "FAIL: $*" >&2; exit 1; }
ok()   { echo "OK: $*"; }

[ -f "$APK" ] || fail "file not found: $APK"

base="$(basename "$APK")"
if [ "$base" != "$EXPECTED_NAME" ]; then
  echo "WARN: filename is '$base', expected '$EXPECTED_NAME' (renamed downloads are fine if the hash matches)"
fi

# --- size -------------------------------------------------------------------
if size="$(stat -c %s "$APK" 2>/dev/null)"; then
  :
elif size="$(stat -f %z "$APK" 2>/dev/null)"; then
  :
else
  fail "could not stat file size for $APK"
fi
[ "$size" = "$EXPECTED_SIZE" ] || fail "size mismatch: got $size bytes, expected $EXPECTED_SIZE bytes"
ok "size is $size bytes"

# --- SHA-256 ----------------------------------------------------------------
if command -v sha256sum >/dev/null 2>&1; then
  actual_hash="$(sha256sum "$APK" | awk '{print $1}')"
elif command -v shasum >/dev/null 2>&1; then
  actual_hash="$(shasum -a 256 "$APK" | awk '{print $1}')"
elif command -v openssl >/dev/null 2>&1; then
  actual_hash="$(openssl dgst -sha256 "$APK" | awk '{print $NF}')"
else
  fail "no SHA-256 tool found (need sha256sum, shasum, or openssl)"
fi
actual_hash="$(printf '%s' "$actual_hash" | tr '[:upper:]' '[:lower:]')"
expected_hash="$(printf '%s' "$EXPECTED_SHA256" | tr '[:upper:]' '[:lower:]')"
[ "$actual_hash" = "$expected_hash" ] \
  || fail "SHA-256 mismatch: got $actual_hash, expected $expected_hash — do not install, re-download"
ok "SHA-256 matches ($actual_hash)"

# --- APK structure: ZIP with manifest + dex ---------------------------------
if command -v unzip >/dev/null 2>&1; then
  listing="$(unzip -l "$APK")"
  # here-strings, not pipes: with pipefail, grep -q exiting early would
  # SIGPIPE the producer and falsely fail this check on a 39k-entry APK.
  grep -q 'AndroidManifest.xml' <<<"$listing" || fail "AndroidManifest.xml not found inside APK"
  grep -Eq ' classes\.dex$' <<<"$listing"    || fail "classes.dex not found inside APK"
elif command -v python3 >/dev/null 2>&1; then
  python3 -c 'import sys,zipfile; n=zipfile.ZipFile(sys.argv[1]).namelist(); sys.exit(0 if ("AndroidManifest.xml" in n and "classes.dex" in n) else 1)' "$APK" \
    || fail "APK structure check failed (AndroidManifest.xml / classes.dex missing)"
else
  echo "WARN: neither unzip nor python3 found — skipping APK structure check"
fi
ok "APK structure looks valid (AndroidManifest.xml + classes.dex present)"

# --- package / version (optional, needs Android SDK build-tools) ------------
badging=""
if command -v aapt2 >/dev/null 2>&1; then
  badging="$(aapt2 dump badging "$APK" 2>/dev/null | head -n 1 || true)"
elif command -v aapt >/dev/null 2>&1; then
  badging="$(aapt dump badging "$APK" 2>/dev/null | head -n 1 || true)"
fi
if [ -n "$badging" ]; then
  case "$badging" in
    *"name='$EXPECTED_PACKAGE'"*"versionName='$EXPECTED_VERSION_NAME'"*)
      ok "package/version from badging: $badging" ;;
    *)
      fail "badging mismatch: got '$badging', expected package '$EXPECTED_PACKAGE' versionName '$EXPECTED_VERSION_NAME'" ;;
  esac
else
  echo "SKIP: aapt2/aapt not found — package/version checked at publish time (see README); SHA-256 above binds these exact bytes"
fi

# --- signer certificate (optional, needs apksigner) -------------------------
if command -v apksigner >/dev/null 2>&1 && [ -n "$EXPECTED_CERT_SHA256" ]; then
  cert_out="$(apksigner verify --print-certs "$APK" 2>/dev/null || true)"
  [ -n "$cert_out" ] || fail "apksigner verify failed"
  cert_hash="$(printf '%s\n' "$cert_out" | grep -i 'SHA-256 digest' | head -n 1 | awk '{print $NF}' | tr -d ':' | tr '[:upper:]' '[:lower:]' || true)"
  expected_cert="$(printf '%s' "$EXPECTED_CERT_SHA256" | tr -d ':' | tr '[:upper:]' '[:lower:]')"
  if [ -n "$cert_hash" ]; then
    [ "$cert_hash" = "$expected_cert" ] \
      || fail "signer certificate SHA-256 mismatch: got $cert_hash, expected $expected_cert"
    ok "signer certificate SHA-256 matches"
  else
    echo "WARN: apksigner ran but no certificate digest line was found — check manually with: apksigner verify --print-certs $APK"
  fi
else
  echo "SKIP: apksigner not found — signer fingerprint checked at publish time (see README); install Android SDK build-tools to check it here"
fi

echo "PASS: $APK is the expected published file ($EXPECTED_NAME, $EXPECTED_VERSION_NAME, $EXPECTED_SIZE bytes)."
