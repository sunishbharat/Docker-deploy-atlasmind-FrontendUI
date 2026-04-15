# atlasmind-FrontendUI

Web UI for atlasmind-Lite. Proxies natural language queries to the atlasmind backend and renders results.

## Prerequisites

- Docker Desktop (Windows / macOS) or Docker Engine (Linux)
- The `atlasmind-frontendui:latest` image loaded locally (provided separately)
- The atlasmind-Lite backend running and reachable

### Load the image

```bash
docker load -i atlasmind-frontendui.tar
```

---

## Setup

**Step 1 — Configure:**

```bash
cp .env.example .env
```

Edit `.env` if needed. Defaults work out of the box when both stacks run on the same machine:

```
ATLASMIND_URL=http://atlasmind-lite-cpu:8000   # backend container name on shared network
ALLOWED_ORIGINS=http://localhost:5173           # browser origin allowed for CORS
PORT=8001                                       # host port for the UI
```

> If the backend is on a **different machine**, change `ATLASMIND_URL` to `http://<backend-host-ip>:8000`.

**Step 2 — Make the startup script executable (Linux / macOS):**

```bash
chmod +x start.sh
```

**Step 3 — Start:**

```bash
./start.sh -d
```

**Verify:**

```
http://localhost:8001
```

---

## Networking

The frontend and backend communicate over a shared Docker network (`atlasmind-shared`). `start.sh` creates it automatically if it does not exist.

Both stacks must be started with their respective `start.sh` — order does not matter as long as both are running before you use the UI.

---

## Stopping

```bash
docker compose down
```

---

## Files

```
deploy/
├── docker-compose.yml      # Stack definition
├── start.sh                # Startup script
├── .env.example            # Config template — copy to .env
└── README.md               # This file
```
