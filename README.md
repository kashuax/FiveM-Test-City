# Test City — FiveM Script QA (Docker)

Spin up a reproducible FXServer + MariaDB stack for evaluating FiveM scripts safely.

## Quick start

1. Duplicate `.env.example` to `.env` and fill in your values (LICENSE_KEY at minimum).
2. Place **oxmysql** into `server-data/resources/[standalone]/oxmysql/` (resource folder).
3. Drop the script you want to test into `server-data/resources/custom/<scriptname>/`.
4. Edit `server-data/server.cfg` and add `ensure <scriptname>` under the "Under test" section.
5. Build & run:

   ```bash
   docker compose build
   docker compose up -d
   # Adminer → http://localhost:8080  (server: db, user: from .env)
   # FiveM client Direct Connect → localhost:30120
   ```

## Notes

- The artifact path can differ; the entrypoint tries both `/opt/fivem/run.sh` and
  `/opt/fivem/alpine/opt/cfx-server/run.sh`. If your artifact differs, adjust `entrypoint.sh`.
- `server.cfg` is rendered with your environment values at container start (`envsubst`).

## Repo layout

```
test-city/
├─ docker-compose.yml
├─ .env.example   # copy to .env
├─ fxserver/
│  ├─ Dockerfile
│  └─ entrypoint.sh
├─ server-data/
│  ├─ server.cfg
│  └─ resources/
│     ├─ [standalone]/oxmysql/   # put oxmysql here
│     └─ custom/                 # put the script under test here
```
