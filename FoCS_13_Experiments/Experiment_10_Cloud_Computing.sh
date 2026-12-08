#!/bin/bash
# Experiment 10: Cloud Computing (IaaS, PaaS, SaaS)
# Run: bash Experiment_10_Cloud_Computing.sh

# ----- Program files used in this experiment -----
CODE="$(mktemp -d)"
cat > "$CODE/app.py" <<'END_OF_FILE'
from http.server import BaseHTTPRequestHandler, HTTPServer
import json


class H(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/api/students":
            body = json.dumps({"students": ["Asha", "Rohan", "Nikhil"]}).encode()
            ctype = "application/json"
        else:
            body = b"<html><body><h1>FoCS Cloud Demo</h1><p>Hello from a SaaS-style web page</p></body></html>"
            ctype = "text/html"
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *a):
        pass


if __name__ == "__main__":
    HTTPServer(("127.0.0.1", 8000), H).serve_forever()
END_OF_FILE

# ----- Commands -----

cd "$CODE"


# IaaS Resource Inspection
nproc
lscpu | grep -E 'Model name|^CPU\(s\)|Hypervisor|Virtualization type'
free -h
df -h /
uname -srm

# PaaS & SaaS Web Service Demo
python3 app.py &
SERVER=$!
sleep 1
curl -s http://127.0.0.1:8000/api/students
echo ""
curl -s http://127.0.0.1:8000/
echo ""
curl -s -D - -o /dev/null http://127.0.0.1:8000/ | head -n 3
kill $SERVER
