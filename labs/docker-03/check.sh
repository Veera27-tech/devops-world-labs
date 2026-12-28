I() { docker inspect -f "$1" cache 2>/dev/null; }
export -f I
t "Network appnet exists" "docker network create appnet" 'docker network inspect appnet'
t "Volume cachedata exists" "docker volume create cachedata" 'docker volume inspect cachedata'
t "Container cache runs redis:7-alpine" "docker run -d --name cache ... redis:7-alpine ..." '[ "$(I "{{.State.Running}} {{.Config.Image}}")" = "true redis:7-alpine" ]'
t "cache is on appnet" "--network appnet" 'I "{{range \$k,\$v := .NetworkSettings.Networks}}{{\$k}} {{end}}" | grep -qw appnet'
t "cachedata is mounted at /data" "-v cachedata:/data" 'I "{{range .Mounts}}{{.Name}}|{{.Destination}} {{end}}" | grep -q "cachedata|/data"'
t "Persistence is on" "Start it with: redis-server --appendonly yes" '[ "$(docker exec cache redis-cli config get appendonly | tail -1)" = yes ]'
t "greeting is hello" "redis-cli -h cache set greeting hello, from a container on appnet" '[ "$(docker exec cache redis-cli get greeting)" = hello ]'
if docker inspect cache >/dev/null 2>&1; then docker restart cache >/dev/null; sleep 2; fi
t "greeting survives a restart" "Turn on appendonly and use the volume." '[ "$(docker exec cache redis-cli get greeting)" = hello ]'
