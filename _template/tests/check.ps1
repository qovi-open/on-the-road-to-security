# SPDX-License-Identifier: MIT
# Read-only test template. Run it ONLY on systems you own or are allowed to test.
# It changes nothing. Output: one line per check, PASS or FAIL.
param([string]$HostName = "example.org")
function Check([string]$Name, [scriptblock]$Test) { try { if (& $Test) { "PASS  $Name" } else { "FAIL  $Name" } } catch { "FAIL  $Name" } }
Check "HTTPS answers on $HostName" { (Invoke-WebRequest -Uri "https://$HostName" -Method Head -UseBasicParsing).StatusCode -lt 400 }
