#!/usr/bin/env python3
"""Answers as the DNS filter does when it is running and blocking."""
from http.server import BaseHTTPRequestHandler, HTTPServer


class Blocky(BaseHTTPRequestHandler):
    def do_GET(self):
        body = b'{"enabled":true,"disabledGroups":[],"autoEnableInSec":0}'
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Connection", "close")
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *_):
        pass


HTTPServer(("127.0.0.1", 4000), Blocky).serve_forever()
