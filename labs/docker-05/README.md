# Fix it: a broken, bloated image

A teammate wrote the Dockerfile in `~/labs/docker-05/app`. It builds, but the container stops straight away, the image is huge, and it would ship a large debug log. Real-world image problems usually look like this: a path mismatch, a heavy base image, tools that are not needed at run time, and no `.dockerignore`.

## Your tasks
Fix the files in `~/labs/docker-05/app` (do not change `app.py`), then:
1. Build the image as `fixed:1` and run a container named `fixed` that answers on port **8001** (the app listens on 8000 inside).
2. Make the image smaller than **250 MB**.
3. Use a fixed base image tag, not `latest`.
4. Run as a user that is not root.
5. Keep `debug.log` and the `.git` folder out of the image.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://docs.docker.com/build/building/best-practices/
- https://docs.docker.com/build/concepts/context/#dockerignore-files
