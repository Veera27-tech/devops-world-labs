# Processes and ports

Only one program can listen on a port at a time. When a deploy fails with "address already in use", you find the process holding the port, stop it, and start the right one. `ss -ltnp` lists listening ports with their process, `ps` shows processes, and `kill` stops one by its PID.

A program started in a terminal stops when the terminal closes, unless you run it in the background with `nohup ... &`.

## Your tasks
1. Something old is already listening on port 8080. Find its process and write its PID to `~/labs/linux-04/pid.txt`.
2. Stop that process.
3. Start a web server on port 8080 that serves the folder `/srv/www`, in the background with `nohup`, so it keeps running.
4. Write the number of CPU cores of this machine to `~/labs/linux-04/cores.txt`.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://manpages.ubuntu.com/manpages/noble/man8/ss.8.html
