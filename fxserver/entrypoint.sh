#!/usr/bin/env bash
set -euo pipefail

echo "Waiting for database at db:3306..."
until nc -z db 3306; do sleep 1; done
echo "Database is up."

# Render server.cfg from environment variables
if [ -f /opt/fivem/server-data/server.cfg ]; then
  envsubst < /opt/fivem/server-data/server.cfg > /opt/fivem/server-data/server.cfg.rendered
else
  echo "server.cfg not found!"
  exit 1
fi

# Try common launcher path
if [ -f /opt/fivem/run.sh ]; then
  exec bash /opt/fivem/run.sh +exec /opt/fivem/server-data/server.cfg.rendered
elif [ -f /opt/fivem/alpine/opt/cfx-server/run.sh ]; then
  exec bash /opt/fivem/alpine/opt/cfx-server/run.sh +exec /opt/fivem/server-data/server.cfg.rendered
else
  echo "Could not locate run.sh in the FXServer artifact."
  ls -la /opt/fivem || true
  exit 2
fi
