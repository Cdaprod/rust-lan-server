#!/usr/bin/env bash
set -euo pipefail

: "${RUST_DIR:=/opt/rust-server}"
: "${RUST_APP_ID:=258550}"
: "${SERVER_IDENTITY:=lan-main}"
: "${SERVER_NAME:=CDAProd LAN Rust}"
: "${SERVER_DESCRIPTION:=LAN Rust server}"
: "${SERVER_SEED:=8675309}"
: "${SERVER_WORLDSIZE:=3500}"
: "${SERVER_MAXPLAYERS:=20}"
: "${SERVER_PORT:=28015}"
: "${RCON_PORT:=28016}"
: "${RCON_PASSWORD:=change-this-lan-password}"
: "${SERVER_SAVE_INTERVAL:=300}"

echo "Updating Rust dedicated server..."
steamcmd +force_install_dir "${RUST_DIR}" \
  +login anonymous \
  +app_update "${RUST_APP_ID}" validate \
  +quit

mkdir -p "${RUST_DIR}/server/${SERVER_IDENTITY}/cfg"

cat > "${RUST_DIR}/server/${SERVER_IDENTITY}/cfg/server.cfg" <<EOF
server.hostname "${SERVER_NAME}"
server.description "${SERVER_DESCRIPTION}"
server.maxplayers ${SERVER_MAXPLAYERS}
server.saveinterval ${SERVER_SAVE_INTERVAL}
rcon.password "${RCON_PASSWORD}"
rcon.web 1
EOF

cd "${RUST_DIR}"

exec ./RustDedicated \
  -batchmode \
  -nographics \
  +server.identity "${SERVER_IDENTITY}" \
  +server.port "${SERVER_PORT}" \
  +server.seed "${SERVER_SEED}" \
  +server.worldsize "${SERVER_WORLDSIZE}" \
  +server.maxplayers "${SERVER_MAXPLAYERS}" \
  +rcon.port "${RCON_PORT}" \
  +rcon.password "${RCON_PASSWORD}" \
  +rcon.web 1