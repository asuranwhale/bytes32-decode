#!/usr/bin/env bash
# Simple round-trip tests for bytes32-decode.
set -u

HERE=$(dirname "$0")
DECODE="$HERE/bytes32-decode"
fails=0

assert_eq() {
  local desc="$1" actual="$2" expected="$3"
  if [ "$actual" = "$expected" ]; then
    echo "ok: $desc"
  else
    echo "FAIL: $desc | actual='$actual' expected='$expected'" >&2
    fails=$((fails + 1))
  fi
}

# 1. Maker symbol.
got=$("$DECODE" 0x4d616b6572000000000000000000000000000000000000000000000000000000)
assert_eq "decodes Maker" "$got" "Maker"

# 2. USDT symbol.
got=$("$DECODE" 0x5553445400000000000000000000000000000000000000000000000000000000)
assert_eq "decodes USDT" "$got" "USDT"

# 3. 32 bytes of 'A'.
got=$("$DECODE" 0x4141414141414141414141414141414141414141414141414141414141414141)
assert_eq "decodes 32xA" "$got" "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"

# 4. Rejects too-short input.
if "$DECODE" 0x4141 >/dev/null 2>&1; then
  echo "FAIL: should have rejected short input" >&2
  fails=$((fails + 1))
else
  echo "ok: rejects short input"
fi

# 5. Rejects too-long input.
if "$DECODE" 0x41414141414141414141414141414141414141414141414141414141414141414141 >/dev/null 2>&1; then
  echo "FAIL: should have rejected long input" >&2
  fails=$((fails + 1))
else
  echo "ok: rejects long input"
fi

# 6. Rejects non-hex.
if "$DECODE" 0xZZ41414141414141414141414141414141414141414141414141414141414141 >/dev/null 2>&1; then
  echo "FAIL: should have rejected non-hex input" >&2
  fails=$((fails + 1))
else
  echo "ok: rejects non-hex"
fi

# 7. Accepts no 0x prefix.
got=$("$DECODE" 4d616b6572000000000000000000000000000000000000000000000000000000)
assert_eq "accepts no 0x prefix" "$got" "Maker"

# 8. Pipe form.
got=$(echo 0x5553445400000000000000000000000000000000000000000000000000000000 | "$DECODE")
assert_eq "pipe form" "$got" "USDT"

if [ "$fails" -gt 0 ]; then
  echo
  echo "$fails test(s) failed" >&2
  exit 1
fi

echo
echo "all good"
