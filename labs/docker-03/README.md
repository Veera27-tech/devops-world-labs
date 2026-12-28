# Networks and volumes

Containers on the same **user-defined network** can reach each other by container name, because Docker gives that network its own DNS. A **volume** keeps data outside the container, so the data survives when the container is removed or replaced. Databases and caches almost always need both.

## Your tasks
1. Create a network called `appnet`.
2. Create a volume called `cachedata`.
3. Start Redis from `redis:7-alpine` as a container named `cache`, on `appnet`, with `cachedata` mounted at `/data`, and with persistence turned on (`redis-server --appendonly yes`).
4. From a second, temporary container on `appnet`, connect to `cache` by name and set the key `greeting` to `hello`.
5. Remove the `cache` container and start it again the same way. `greeting` must still be there.

## Check your work
Run `lab check`. It also restarts `cache` once to prove the data survives.

## Learn more
- https://docs.docker.com/engine/network/
- https://docs.docker.com/engine/storage/volumes/
