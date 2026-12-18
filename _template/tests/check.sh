#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# Use only on systems you own or have written permission to test.
# Provided "as is", without warranty. See LICENSE and the legal notice in README.
# Read-only test template: it changes nothing. Output: one line per check, PASS or FAIL.
set -u
HOST=${1:-example.org}
check() { local n=$1; shift; if "$@" >/dev/null 2>&1; then echo "PASS  $n"; else echo "FAIL  $n"; fi; }
check "TLS 1.3 offered by $HOST" openssl s_client -connect "$HOST:443" -tls1_3 </dev/null
