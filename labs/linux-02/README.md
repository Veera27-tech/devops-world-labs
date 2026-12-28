# Search and filter logs

When something breaks, the answer is usually in a log. `grep` finds lines, `awk` picks columns, `sort` and `uniq -c` count things, and `>` saves the result to a file. Chaining them with `|` answers most log questions in one line.

The web server log `/var/log/shop/access.log` has one request per line: client IP, method, path, status code and time taken in milliseconds.

## Your tasks
Save each answer in `~/labs/linux-02`.
1. `errors.txt`: every line with a 5xx status (500 to 599), in the original order.
2. `count.txt`: just the number of 5xx lines.
3. `top-ip.txt`: just the IP address that sent the most requests.
4. `slow.txt`: the paths of requests that took more than 1000 ms, each path once, sorted A to Z.

## Check your work
Run `lab check`. Stuck? Run `lab hint`.

## Learn more
- https://www.gnu.org/software/gawk/manual/gawk.html#Getting-Started
