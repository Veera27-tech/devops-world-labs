# Write a Dockerfile

A **Dockerfile** is the recipe for an image: a base image (`FROM`), a working folder (`WORKDIR`), files to copy in (`COPY`), the user to run as (`USER`) and the start command (`CMD`). A `HEALTHCHECK` lets Docker test that the app inside really works. A `.dockerignore` file keeps things out of the image, like secrets and logs.

By default, programs in containers run as root. Running as a normal user limits the damage if the app is ever broken into.

## Your tasks
Work in `~/labs/docker-02`. `src/app.py` is a small web app on port 8000. `.env` holds a fake secret that must **not** end up in the image.
1. Write a `Dockerfile` here, starting from `python:3.12-slim`, and build it as `devops-app:1`.
2. The app must run as a user that is not root.
3. Add a `HEALTHCHECK`.
4. Keep `.env` out of the image with a `.dockerignore` file.
5. Start a container named `api` from your image that serves port 8000.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://docs.docker.com/reference/dockerfile/
- https://docs.docker.com/build/building/best-practices/
