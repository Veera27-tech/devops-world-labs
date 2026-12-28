# Docker Compose: app and cache

**Docker Compose** describes several containers in one `compose.yaml` file and starts them together with `docker compose up`. Each service gets a DNS name equal to its service name, so the app can reach the cache at `cache`. Settings like ports, environment variables, volumes and health checks all live in the file, so anyone can start the same setup.

## Your tasks
Work in `~/labs/docker-04`. The folder `app` holds a web app and its Dockerfile. It counts visits in Redis and reads the Redis host name from the environment variable `REDIS_HOST`.
1. Write `compose.yaml` with two services:
   - `web`: built from `./app`, port `8004:8000` (the app listens on 8000 inside), environment `REDIS_HOST=cache`, starts after `cache`.
   - `cache`: image `redis:7-alpine`, with a named volume `counts` mounted at `/data`.
2. Give `cache` a health check that runs `redis-cli ping`.
3. Start everything in the background.
4. Open the app twice on port 8004: the visit count should go up.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://docs.docker.com/compose/gettingstarted/
- https://docs.docker.com/reference/compose-file/services/
