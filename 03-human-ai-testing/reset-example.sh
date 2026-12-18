# SPDX-License-Identifier: MIT
# Use only on systems you own or have written permission to test.
# Provided "as is", without warranty. See LICENSE and the legal notice in README.
#
# reset-example.sh — three copy-paste blocks: 1/3 snapshot, 2/3 restore, 3/3 capture a trace.
# DO NOT RUN THIS FILE AS A WHOLE: copy ONE block at a time into a terminal on your TEST server.
# Replace the example names (test-server-01, appdb, /srv/app, app.service) with yours.
#
# Once, by hand, on the TEST server only, create a marker file that production will never have:
#   sudo touch /etc/THIS-IS-A-TEST-SERVER
# Every block stops if this marker is missing or if the machine name is not the expected one.
echo "Do not run this file: copy one block at a time." >&2; exit 1

#### Test --- test server (test-server-01) --- 1/3 snapshot BEFORE the run (database + config)
bash <<'EOF'
set -eu
umask 077
EXPECTED_HOST=test-server-01
[ "$(hostname)" = "$EXPECTED_HOST" ] && [ -f /etc/THIS-IS-A-TEST-SERVER ] || { echo "STOP: this is not the expected test server"; exit 1; }
unset PGHOST PGPORT PGSERVICE PGHOSTADDR
DB=appdb; CONF=/srv/app/config; DEST="$HOME/test-snapshots/$(date +%Y%m%d-%H%M%S)"
[ -d "$CONF" ] || { echo "STOP: $CONF not found"; exit 1; }
mkdir -p "$DEST"
pg_dump -h localhost -Fc "$DB" > "$DEST/$DB.dump"
tar -C "$(dirname "$CONF")" -czf "$DEST/config.tgz" "$(basename "$CONF")"
( cd "$DEST" && sha256sum -- *.dump *.tgz > SHA256SUMS )
echo "SNAPSHOT OK: $DEST" ; ls -l "$DEST"
EOF
# Expected: "SNAPSHOT OK", then 3 files (appdb.dump, config.tgz, SHA256SUMS), none empty, permissions -rw-------.

#### Test --- test server (test-server-01) --- 2/3 back to the starting state (latest snapshot)
bash <<'EOF'
set -eu
EXPECTED_HOST=test-server-01
[ "$(hostname)" = "$EXPECTED_HOST" ] && [ -f /etc/THIS-IS-A-TEST-SERVER ] || { echo "STOP: this is not the expected test server"; exit 1; }
unset PGHOST PGPORT PGSERVICE PGHOSTADDR
DB=appdb; CONF=/srv/app/config
SNAP="$(ls -d "$HOME"/test-snapshots/* 2>/dev/null | tail -1)"
[ -n "$SNAP" ] || { echo "STOP: no snapshot"; exit 1; }
( cd "$SNAP" && sha256sum -c SHA256SUMS ) || { echo "STOP: snapshot damaged"; exit 1; }
sudo systemctl stop app.service
pg_restore -h localhost --clean --if-exists -d "$DB" "$SNAP/$DB.dump"
sudo tar -C "$(dirname "$CONF")" -xzf "$SNAP/config.tgz"
sudo systemctl start app.service
systemctl is-active app.service && echo "RESTORE OK from $SNAP"
EOF
# Expected: the "OK" lines from sha256sum, "active", then "RESTORE OK".
# The password asked by sudo is YOUR administrator account's password on the test server.

#### Test --- test server (test-server-01) --- 3/3 capture a trace when a bug appears
bash <<'EOF'
set -eu
umask 077
EXPECTED_HOST=test-server-01
[ "$(hostname)" = "$EXPECTED_HOST" ] && [ -f /etc/THIS-IS-A-TEST-SERVER ] || { echo "STOP: this is not the expected test server"; exit 1; }
unset PGHOST PGPORT PGSERVICE PGHOSTADDR
T="$HOME/test-traces/$(date +%Y%m%d-%H%M%S)"; mkdir -p "$T"
journalctl -u app.service --since "-15 min" --no-pager > "$T/journal.txt"
{ date -u; uname -a; app --version 2>/dev/null || true; git -C /srv/app rev-parse HEAD 2>/dev/null || true; } > "$T/versions.txt"
psql -h localhost -d appdb -Atc "select now(), count(*) from sessions" > "$T/db-state.txt" 2>&1 || true
tar -czf "$T.tgz" -C "$(dirname "$T")" "$(basename "$T")"
echo "TRACE OK: $T.tgz" ; ls -l "$T"
EOF
# Expected: "TRACE OK", with three files in -rw-------.
# Attach the .tgz to the bug AFTER checking it contains no password and no personal data.
