# Run and inspect a container

A **container** is a running copy of an **image**. `docker run` starts one. The options you use most: `-d` runs it in the background, `--name` names it, `-p host:container` publishes a port, `-v host-path:container-path` mounts a folder (add `:ro` for read-only), and `--restart` decides what happens when it stops. `docker inspect` shows every detail of a running container as JSON.

Always use a fixed image tag such as `nginx:1.27-alpine`, not `latest`, so you know exactly what runs.

## Your tasks
Work in `~/labs/docker-01`. The folder `site` holds a small web page.
1. Start a container named `web` from the image `nginx:1.27-alpine`, in the background.
2. Publish its port 80 on port **8081** of this machine.
3. Mount the `site` folder read-only at `/usr/share/nginx/html` inside the container.
4. Give it the restart policy `unless-stopped`.
5. Write the container's IP address on Docker's network to `ip.txt`.

Open the forwarded port 8081 to see the page.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://docs.docker.com/reference/cli/docker/container/run/
