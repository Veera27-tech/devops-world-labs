I() { docker inspect -f "$1" web 2>/dev/null; }
export -f I
t "A container named web is running" "docker run -d --name web ..." '[ "$(I "{{.State.Running}}")" = true ]'
t "It uses nginx:1.27-alpine" "Use that exact image tag." '[ "$(I "{{.Config.Image}}")" = nginx:1.27-alpine ]'
t "Port 80 is published on 8081" "-p 8081:80" 'I "{{json .HostConfig.PortBindings}}" | grep -q "\"80/tcp\":\[{\"HostIp\":\"[^\"]*\",\"HostPort\":\"8081\"}"'
t "site is mounted read-only at /usr/share/nginx/html" "-v \"\$PWD/site\":/usr/share/nginx/html:ro" 'I "{{range .Mounts}}{{.Source}}|{{.Destination}}|{{.RW}}{{\"\\n\"}}{{end}}" | grep -q "/labs/docker-01/site|/usr/share/nginx/html|false"'
t "Restart policy is unless-stopped" "--restart unless-stopped" '[ "$(I "{{.HostConfig.RestartPolicy.Name}}")" = unless-stopped ]'
t "The page is served on port 8081" "Check: curl localhost:8081" 'curl -s -m 3 http://localhost:8081/ | grep -q "Hello DevOps World"'
t "ip.txt has the container IP" "Use docker inspect." 'ip=$(I "{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}"); [ -n "$ip" ] && [ "$(tr -d " \n" < ip.txt)" = "$ip" ]'
