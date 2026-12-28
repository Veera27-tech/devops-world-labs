sudo mkdir -p /var/log/shop
python3 - <<'P' | sudo tee /var/log/shop/access.log >/dev/null
import random
r = random.Random(42)
ips = ["10.0.0.%d" % i for i in (4, 7, 9, 12, 15, 21)]
paths = ["/", "/cart", "/login", "/orders", "/search", "/api/items", "/api/pay"]
for i in range(240):
    ip = r.choices(ips, weights=[3, 9, 2, 4, 2, 1])[0]
    st = r.choices([200, 201, 301, 404, 500, 502, 503], weights=[60, 5, 5, 10, 4, 3, 3])[0]
    ms = r.randint(5, 900) if r.random() < .9 else r.randint(1001, 4000)
    print(ip, r.choice(["GET", "POST"]), r.choice(paths), st, ms)
P
