#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# Read-only test template. Run it ONLY on systems you own or are allowed to test.
# It changes nothing. Output: one line per check, PASS or FAIL.
set -u
HOST=${1:-example.org}
check() { local n=$1; shift; if "$@" >/dev/null 2>&1; then echo "PASS  $n"; else echo "FAIL  $n"; fi; }
check "TLS 1.3 offered by $HOST" openssl s_client -connect "$HOST:443" -tls1_3 </dev/null
