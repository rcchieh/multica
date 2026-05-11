# Local Self-Host Setup

Personal notes for running Multica locally via Docker.

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running
- This repo cloned: `git clone https://github.com/multica-ai/multica.git`

## Installation (First Time)

```bash
cd multica

# Pull images, generate .env with a random JWT_SECRET, and start all services
make selfhost
```

This creates `.env` from `.env.example`, generates a secure `JWT_SECRET`, pulls the official images from GHCR, and starts postgres + backend + frontend.

Then install the CLI and connect your machine:

```bash
brew install multica-ai/tap/multica
multica setup self-host   # type 'y' at the confirmation prompt
```

This configures the CLI to point at localhost, opens browser auth, discovers your workspace, and starts the daemon.

---

## Start / Stop the Stack

```bash
# Start all services (postgres, backend, frontend)
make selfhost

# Stop all services
make selfhost-stop
```

- Frontend: http://localhost:3000
- Backend API: http://localhost:8080

## Logging In

No email configured — verification codes print to the backend log.

After entering your email on the login page:

```bash
docker compose -f docker-compose.selfhost.yml logs backend | grep -i "verification"
```

For a fixed local code instead, add to `.env` and restart the backend:

```
APP_ENV=development
MULTICA_DEV_VERIFICATION_CODE=888888
```

```bash
docker compose -f docker-compose.selfhost.yml restart backend
```

## Daemon

The daemon runs locally (not in Docker) and connects your machine's AI agents to the server.

```bash
./multica-daemon.sh start    # Start the daemon
./multica-daemon.sh stop     # Stop the daemon
./multica-daemon.sh restart  # Restart the daemon
./multica-daemon.sh status   # Check if running (default)
./multica-daemon.sh logs     # View daemon logs
```

## First-Time CLI Setup

```bash
brew install multica-ai/tap/multica
multica setup self-host
```

This configures the CLI, opens browser auth, and starts the daemon.

## Upgrading

```bash
docker compose -f docker-compose.selfhost.yml pull
docker compose -f docker-compose.selfhost.yml up -d
```
