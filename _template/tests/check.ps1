# SPDX-License-Identifier: MIT
# Use only on systems you own or have written permission to test.
# Provided "as is", without warranty. See LICENSE and the legal notice in README.
# Read-only test template: it changes nothing. Output: one line per check, PASS or FAIL.
param([string]$HostName = "example.org")
function Check([string]$Name, [scriptblock]$Test) { try { if (& $Test) { "PASS  $Name" } else { "FAIL  $Name" } } catch { "FAIL  $Name" } }
Check "HTTPS answers on $HostName" { (Invoke-WebRequest -Uri "https://$HostName" -Method Head -UseBasicParsing).StatusCode -lt 400 }
