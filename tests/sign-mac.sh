#!/bin/bash
# Exercise the real package round trip without contacting Apple or a keychain.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/.tools/tmp"
export TMPDIR="$root/.tools/tmp"
work="$(mktemp -d "$TMPDIR/sign-test.XXXXXX")"
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir -p bin out mongosh-mac-arm64/bin
printf executable > mongosh-mac-arm64/bin/node
printf launcher > mongosh-mac-arm64/mongosh
chmod +x mongosh-mac-arm64/{mongosh,bin/node}
tar -czf out/mongosh-mac-arm64.tgz mongosh-mac-arm64
cat > bin/security <<'SH'
#!/bin/bash
if [ "$1" = find-identity ]; then
  echo '1) 0123456789012345678901234567890123456789 "Developer ID Application: Example (TESTTEAM)"'
fi
SH
cat > bin/codesign <<'SH'
#!/bin/bash
set -eu
test -z "${APPLE_CERTIFICATE_PASSWORD:-}"
for last in "$@"; do :; done
if [ "$1" = --force ]; then printf signed >> "$last"; else grep -q signed "$last"; fi
SH
cat > bin/xcrun <<'SH'
#!/bin/bash
set -eu
if [ "$2" = submit ]; then
  unzip -p "$3" mongosh-mac-arm64/bin/node | grep -q signed
  unzip -p "$3" mongosh-mac-arm64/mongosh | grep -q launcher
  echo "{\"id\":\"fixture\",\"status\":\"$STATUS\"}"
fi
SH
chmod +x bin/*
export PATH="$work/bin:$PATH" APPLE_TEAM_ID=TESTTEAM APPLE_ID=fixture
export APPLE_CERTIFICATE_BASE64=YWJj APPLE_CERTIFICATE_PASSWORD=test APPLE_APP_SPECIFIC_PASSWORD=test
if STATUS=Invalid bash "$root/releases/sign-mac.sh" mac-arm64; then exit 1; fi
test ! -f out/mongosh-mac-arm64.tgz.sha256sum
STATUS=Accepted bash "$root/releases/sign-mac.sh" mac-arm64
(cd out && shasum -a 256 -c mongosh-mac-arm64.tgz.sha256sum)
tar -xzf out/mongosh-mac-arm64.tgz
test "$(cat mongosh-mac-arm64/bin/node)" = executablesigned
test -x mongosh-mac-arm64/mongosh
test -z "$(ls -A .tools/tmp)"
