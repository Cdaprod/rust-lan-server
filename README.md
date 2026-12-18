<!-- cdaprod:branding:start -->
<p align="center">
  <img src="https://raw.githubusercontent.com/Cdaprod/Cdaprod/main/assets/branding/logo.svg#gh-light-mode-only" alt="Cdaprod/" width="80%">
  <img src="https://raw.githubusercontent.com/Cdaprod/Cdaprod/main/assets/branding/logo-dark.svg#gh-dark-mode-only" alt="Cdaprod/" width="80%">
</p>
<!-- cdaprod:branding:end -->

# 📦 CDAProd Rust LAN Server (Dockerized)

A lightweight, reproducible Docker-based Rust Dedicated Server setup for LAN environments.

This repository provides a minimal, deterministic runtime for hosting a Rust server locally using Docker, with full control over map generation, server identity, and lifecycle.

---

## 🧠 Overview

This project wraps the official Rust Dedicated Server (installed via SteamCMD) into a containerized runtime.

```text
Rust Dedicated Server (closed binary)
+ SteamCMD install/update
+ Docker runtime
+ Persistent world state
```

The result is a portable, reproducible server that behaves consistently across machines.

---

## ⚙️ Features

- Deterministic map generation (seed + world size)
- Persistent server identity and save state
- LAN-first networking (no external exposure required)
- RCON enabled (WebSocket-based)
- Stateless container + stateful volume design
- Fully rebuildable server runtime

---

## 📁 Project Structure

```text
.
├── Dockerfile
├── docker-compose.yaml
├── entrypoint.sh
├── run.sh
└── README.md
```

---

## 🚀 Quick Start

### 1. Clone repository

```bash
git clone https://github.com/cdaprod/rust-lan-server.git
cd rust-lan-server
```

---

### 2. Start server

```bash
./run.sh
```

Or manually:

```bash
docker compose up -d --build
docker compose logs -f rust-server
```

---

### 3. Connect from LAN

In-game console:

```text
client.connect YOUR_LAN_IP:28015
```

Example:

```text
client.connect 192.168.0.25:28015
```

---

## 🧩 Configuration

All configuration is controlled via environment variables in `docker-compose.yaml`.

### Core Settings

```yaml
SERVER_NAME: "CDAProd LAN Rust"
SERVER_DESCRIPTION: "Private LAN Rust server"
SERVER_MAXPLAYERS: "20"
```

---

### 🌍 Map Generation

```yaml
SERVER_SEED: "8675309"
SERVER_WORLDSIZE: "3500"
```

Map identity is defined as:

```text
(seed + worldsize) → generated map
```

---

### 🧠 Server Identity (Important)

```yaml
SERVER_IDENTITY: "lan-main"
```

This controls:

```text
/opt/rust-server/server/<identity>/
```

Changing identity = new world + fresh state

---

### 🔐 RCON

```yaml
RCON_PORT: "28016"
RCON_PASSWORD: "change-this-lan-password"
```

Web RCON enabled by default.

---

## 💾 Persistence Model

```text
Container = stateless
Volume    = stateful
```

Data is stored in:

```text
/opt/rust-server
```

Backed by Docker volume:

```yaml
rust_server_data
```

---

## 🔄 Lifecycle

### Update server

Container automatically runs:

```text
steamcmd +app_update 258550 validate
```

on startup.

---

### Reset world

Option 1 (new map):

```yaml
SERVER_IDENTITY: "lan-main-v2"
```

Option 2 (wipe data):

```bash
docker volume rm rust_server_data
```

---

## 🌐 Networking (LAN Mode)

Exposed ports:

```text
28015/tcp + udp  → game traffic
28016/tcp        → RCON (WebSocket)
```

No external routing required.

---

## ⚠️ Notes

- Rust Dedicated Server is **not open source**
- Server binary is downloaded via SteamCMD
- Players must own Rust to connect
- Performance is CPU-bound (not GPU)

---

## 🧠 Architecture Context (CDAProd)

This project represents a **single-node authoritative runtime**.

```text
Rust Server
→ authoritative simulation node
```

Future direction:

```text
multi-node runtime
+ orchestration
+ observability
+ asset/event pipelines
```

---

## 🔧 Next Steps

- Add Oxide/uMod plugin layer
- Add metrics + observability (Prometheus/Grafana)
- Multi-server orchestration via Compose profiles
- Remote node registration (runtime graph)

---

## 📜 License

MIT (for this repository)

Rust Dedicated Server remains proprietary to Facepunch Studios.