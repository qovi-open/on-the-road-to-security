# SPDX-License-Identifier: MIT
# Use only on systems you own or have written permission to test.
# Provided "as is", without warranty. See LICENSE and the legal notice in README.
#
# reset-example.ps1 — three copy-paste blocks (PowerShell 5 or 7): 1/3 snapshot, 2/3 restore, 3/3 capture a trace.
# DO NOT RUN THIS FILE AS A WHOLE: copy ONE block at a time into PowerShell on your TEST server.
# Replace the example names (TEST-SERVER-01, appdb, C:\App, AppService) with yours.
# Snapshots and traces go to your home folder ($HOME), readable only by you by default. Never put them in a shared folder.
#
# Once, by hand, on the TEST server only, create a marker file that production will never have:
#   New-Item C:\ProgramData\THIS-IS-A-TEST-SERVER
# Every block stops if this marker is missing or if the machine name is not the expected one.
throw 'Do not run this file: copy one block at a time.'

#### Test --- test server (TEST-SERVER-01) --- 1/3 snapshot BEFORE the run
$ErrorActionPreference = 'Stop'
$ExpectedHost = 'TEST-SERVER-01'
if ($env:COMPUTERNAME -ne $ExpectedHost -or -not (Test-Path 'C:\ProgramData\THIS-IS-A-TEST-SERVER')) { throw 'STOP: this is not the expected test server' }
Remove-Item Env:PGHOST, Env:PGPORT, Env:PGSERVICE, Env:PGHOSTADDR -ErrorAction SilentlyContinue
$Db = 'appdb'; $Conf = 'C:\App\config'; $Dest = "$HOME\test-snapshots\$(Get-Date -Format yyyyMMdd-HHmmss)"
if (-not (Test-Path $Conf)) { throw "STOP: $Conf not found" }
New-Item -ItemType Directory -Path $Dest | Out-Null
& pg_dump -h localhost -Fc -f "$Dest\$Db.dump" $Db
Compress-Archive -Path $Conf -DestinationPath "$Dest\config.zip"
Get-ChildItem $Dest -File | Get-FileHash -Algorithm SHA256 | ForEach-Object { "$($_.Hash)  $(Split-Path $_.Path -Leaf)" } | Set-Content "$Dest\SHA256SUMS.txt"
"SNAPSHOT OK: $Dest"; Get-ChildItem $Dest
# Expected: "SNAPSHOT OK", then appdb.dump, config.zip and SHA256SUMS.txt, none empty.

#### Test --- test server (TEST-SERVER-01) --- 2/3 back to the starting state
$ErrorActionPreference = 'Stop'
$ExpectedHost = 'TEST-SERVER-01'
if ($env:COMPUTERNAME -ne $ExpectedHost -or -not (Test-Path 'C:\ProgramData\THIS-IS-A-TEST-SERVER')) { throw 'STOP: this is not the expected test server' }
Remove-Item Env:PGHOST, Env:PGPORT, Env:PGSERVICE, Env:PGHOSTADDR -ErrorAction SilentlyContinue
$Db = 'appdb'; $Conf = 'C:\App\config'
$Snap = Get-ChildItem "$HOME\test-snapshots" -Directory | Sort-Object Name | Select-Object -Last 1
if (-not $Snap) { throw 'STOP: no snapshot' }
foreach ($l in Get-Content "$($Snap.FullName)\SHA256SUMS.txt") {
  $h, $f = $l -split '\s+', 2
  if ((Get-FileHash -Algorithm SHA256 "$($Snap.FullName)\$f").Hash -ne $h) { throw "STOP: snapshot damaged ($f)" }
  "OK $f"
}
Stop-Service AppService
& pg_restore -h localhost --clean --if-exists -d $Db "$($Snap.FullName)\$Db.dump"
Expand-Archive -Path "$($Snap.FullName)\config.zip" -DestinationPath (Split-Path $Conf) -Force
Start-Service AppService
"RESTORE OK from $($Snap.Name): $((Get-Service AppService).Status)"
# Expected: one "OK" line per file, then "RESTORE OK ... Running".

#### Test --- test server (TEST-SERVER-01) --- 3/3 capture a trace when a bug appears
$ErrorActionPreference = 'Continue'
$ExpectedHost = 'TEST-SERVER-01'
if ($env:COMPUTERNAME -ne $ExpectedHost -or -not (Test-Path 'C:\ProgramData\THIS-IS-A-TEST-SERVER')) { throw 'STOP: this is not the expected test server' }
$T = "$HOME\test-traces\$(Get-Date -Format yyyyMMdd-HHmmss)"; New-Item -ItemType Directory -Path $T | Out-Null
Get-WinEvent -FilterHashtable @{LogName='Application'; StartTime=(Get-Date).AddMinutes(-15)} |
  Format-List TimeCreated, ProviderName, Message | Out-File "$T\journal.txt"
"$((Get-Date).ToUniversalTime().ToString('o'))`n$([Environment]::OSVersion)`n$(& git -C C:\App rev-parse HEAD 2>$null)" | Out-File "$T\versions.txt"
Compress-Archive -Path $T -DestinationPath "$T.zip"
"TRACE OK: $T.zip"
# Expected: "TRACE OK". Attach the .zip to the bug AFTER checking it contains no password and no personal data.
