IMG=devops-app:1
export IMG
t "Image devops-app:1 exists" "docker build -t devops-app:1 ." 'docker image inspect $IMG'
t "It is built from python:3.12-slim" "FROM python:3.12-slim" 'grep -Eiq "^\s*FROM\s+python:3\.12-slim" Dockerfile'
t "It runs as a user that is not root" "Add a USER line and rebuild." 'u=$(docker image inspect -f "{{.Config.User}}" $IMG); u=${u%%:*}; [ -n "$u" ] && [ "$u" != root ] && [ "$u" != 0 ]'
t "It has a HEALTHCHECK" "Add a HEALTHCHECK line and rebuild." 'docker image inspect -f "{{if .Config.Healthcheck}}{{index .Config.Healthcheck.Test 0}}{{end}}" $IMG | grep -Eq "^CMD(-SHELL)?$"'
t "No .env file inside the image" "Add .env to .dockerignore and rebuild." 'c=$(docker create $IMG) && trap "docker rm $c >/dev/null" EXIT && ! docker export $c | tar -tf - | grep -Eq "(^|/)\.env$"'
t "Container api runs your image" "docker run -d --name api -p 8000:8000 devops-app:1" '[ "$(docker inspect -f "{{.State.Running}} {{.Config.Image}}" api)" = "true $IMG" ]'
t "Port 8000 answers ok" "Publish it with -p 8000:8000" '[ "$(curl -s -m 3 http://localhost:8000/)" = ok ]'
