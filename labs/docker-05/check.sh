IMG=fixed:1
export IMG
t "app.py is unchanged" "Fix the Dockerfile, not the app." 'cmp -s app/app.py "$LAB_SRC/files/app/app.py"'
t "Image fixed:1 exists" "cd app and docker build -t fixed:1 ." 'docker image inspect $IMG'
t "Image is smaller than 250 MB" "Use a slim base and drop build tools." '[ "$(docker image inspect -f "{{.Size}}" $IMG)" -lt 250000000 ]'
t "Base image has a fixed tag" "For example FROM python:3.12-slim" 'f=$(grep -Ei "^\s*FROM" app/Dockerfile | tail -1 | awk "{print \$2}"); echo "$f" | grep -q ":" && ! echo "$f" | grep -q ":latest"'
t "Runs as a user that is not root" "Add USER 10001" 'u=$(docker image inspect -f "{{.Config.User}}" $IMG); u=${u%%:*}; [ -n "$u" ] && [ "$u" != root ] && [ "$u" != 0 ]'
t "No debug.log or .git inside the image" "Add a .dockerignore next to the Dockerfile." 'c=$(docker create $IMG) && trap "docker rm $c >/dev/null" EXIT && ! docker export $c | tar -tf - | grep -Eq "(^|/)(debug\.log|\.git/)"'
t "Container fixed runs your image" "docker run -d --name fixed -p 8001:8000 fixed:1" '[ "$(docker inspect -f "{{.State.Running}} {{.Config.Image}}" fixed)" = "true $IMG" ]'
t "Port 8001 answers" "Check docker logs fixed" '[ "$(curl -s -m 3 http://localhost:8001/)" = fixed ]'
