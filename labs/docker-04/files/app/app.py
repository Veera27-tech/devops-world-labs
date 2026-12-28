"""Counts visits in Redis. Talks to Redis with a few lines of its protocol, so it needs no extra packages."""
import os
import socket
from http.server import BaseHTTPRequestHandler, HTTPServer

HOST = os.environ.get("REDIS_HOST", "localhost")


def visits():
    with socket.create_connection((HOST, 6379), timeout=2) as s:
        s.sendall(b"*2\r\n$4\r\nINCR\r\n$4\r\nhits\r\n")
        return int(s.recv(64).strip().lstrip(b":"))


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        try:
            body, code = "Visits: %d\n" % visits(), 200
        except OSError as e:
            body, code = "Cannot reach Redis at %s: %s\n" % (HOST, e), 503
        self.send_response(code)
        self.end_headers()
        self.wfile.write(body.encode())


HTTPServer(("0.0.0.0", 8000), Handler).serve_forever()
