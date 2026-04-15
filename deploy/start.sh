#!/bin/sh
# ── atlasmind-FrontendUI startup ───────────────────────────────────────────────
# Creates the shared cross-stack network if missing, then starts the stack.
# Usage:
#   ./start.sh        # foreground
#   ./start.sh -d     # detached (background)
# ─────────────────────────────────────────────────────────────────────────────

docker network inspect atlasmind-shared >/dev/null 2>&1 \
  || docker network create atlasmind-shared

docker compose -p atlasmind-ui up "$@"
