OLD=$(sudo cat /root/.lab-linux-04-pid 2>/dev/null)
export OLD
t "pid.txt has the PID of the old process" "Find it with sudo ss -ltnp." '[ -n "$OLD" ] && [ "$(tr -d " \n" < pid.txt)" = "$OLD" ]'
t "The old process is stopped" "sudo kill <PID>" '[ -n "$OLD" ] && ! sudo kill -0 "$OLD"'
t "Port 8080 now serves /srv/www" "Start it in the background: nohup python3 -m http.server 8080 --directory /srv/www &" 'curl -s -m 3 http://localhost:8080/ | grep -q "Hello from DevOps World"'
t "cores.txt has the number of CPU cores" "Use nproc." '[ "$(tr -d " \n" < cores.txt)" = "$(nproc)" ]'
