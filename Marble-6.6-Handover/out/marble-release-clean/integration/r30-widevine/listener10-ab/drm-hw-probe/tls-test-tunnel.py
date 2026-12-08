"""Forward TLS unchanged to the Google Widevine provisioning endpoint."""
from argparse import ArgumentParser
from selectors import DefaultSelector, EVENT_READ
from socket import create_connection
from socketserver import StreamRequestHandler, ThreadingTCPServer

parser = ArgumentParser(description=__doc__)
parser.add_argument("--port", type=int, required=True)
args = parser.parse_args()


class Connect(StreamRequestHandler):
    rbufsize = 0

    def handle(self):
        self.request.settimeout(15)
        line = self.rfile.readline(4096).decode("ascii", errors="replace")
        tokens = line.split()
        if len(tokens) != 3 or tokens[0] != "CONNECT":
            self.wfile.write(b"HTTP/1.1 405 Method Not Allowed\r\n\r\n")
            return
        host, separator, port = tokens[1].rpartition(":")
        host = host.lower()
        if not separator or port != "443" or not host.endswith(
                (".google.com", ".googleapis.com", ".widevine.com")):
            self.wfile.write(b"HTTP/1.1 403 Forbidden\r\n\r\n")
            return
        for _ in range(40):
            if self.rfile.readline(4096) == b"\r\n":
                break
        else:
            return
        try:
            upstream = create_connection((host, 443), timeout=8)
        except OSError:
            self.wfile.write(b"HTTP/1.1 502 Bad Gateway\r\n\r\n")
            return
        with upstream, DefaultSelector() as channel:
            self.wfile.write(b"HTTP/1.1 200 Connection Established\r\n\r\n")
            print("TLS connection established to " + host, flush=True)
            channel.register(self.request, EVENT_READ, upstream)
            channel.register(upstream, EVENT_READ, self.request)
            while ready := channel.select(18):
                for event, _ in ready:
                    try:
                        block = event.fileobj.recv(32768)
                        if not block:
                            return
                        event.data.sendall(block)
                    except (OSError, TimeoutError):
                        return


with ThreadingTCPServer(("127.0.0.1", args.port), Connect) as server:
    print("Widevine test tunnel ready", flush=True)
    server.serve_forever(poll_interval=0.25)