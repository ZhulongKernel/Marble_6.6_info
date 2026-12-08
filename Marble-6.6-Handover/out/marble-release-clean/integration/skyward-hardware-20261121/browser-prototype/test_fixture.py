"""Serve synthetic WebKit fixtures on loopback only."""
import ctypes as C
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import re
import sys

site = Path(sys.argv[1])
site.mkdir(parents=True, exist_ok=True)
download = b"Skyward offline download fixture\n"
(site / "diagnostic.bin").write_bytes(download)
(site / "index.html").write_text("""<!doctype html>
<meta charset="utf-8">
<title>Skyward Offline Test</title>
<h1>Skyward Browser</h1>
<p>Offline rendering, JavaScript, video playback and download.</p>
<video src="/sample.webm" controls muted playsinline width="320"></video>
<a id="download" href="/diagnostic.bin" download>Download fixture</a>
<script>
window.scriptRan = true;
const video = document.querySelector('video');
window.videoStatus = '';
window.startVideo = () => {
    video.play().then(() => window.videoStatus = 'playing')
        .catch(error => window.videoStatus = String(error));
};
window.presentedFrames = 0;
if (video.requestVideoFrameCallback) {
    function checkFrame(_now, metadata) {
        window.presentedFrames = metadata.presentedFrames;
        video.requestVideoFrameCallback(checkFrame);
    }
    video.requestVideoFrameCallback(checkFrame);
}
window.decodedFrameHasColorBars = () => {
    if (video.currentTime <= 0.1 || video.videoWidth !== 160 || video.videoHeight !== 90
            || video.readyState < HTMLMediaElement.HAVE_CURRENT_DATA) return false;
    const canvas = document.createElement('canvas');
    canvas.width = 160;
    canvas.height = 90;
    const context = canvas.getContext('2d', { willReadFrequently: true });
    context.drawImage(video, 0, 0);
    const pixels = context.getImageData(0, 10, 160, 1).data;
    let colorCount = 0;
    for (let i = 0; i < pixels.length; i += 4) {
        const rgb = [pixels[i], pixels[i + 1], pixels[i + 2]];
        if (Math.max(...rgb) - Math.min(...rgb) > 80) colorCount++;
    }
    return colorCount >= 64;
};
</script>
""")


class FixtureHandler(SimpleHTTPRequestHandler):
    def do_GET(self):
        requested_range = self.headers.get("Range")
        if self.path != "/sample.webm" or requested_range is None:
            return super().do_GET()
        match = re.fullmatch(r"bytes=(\d+)-(\d*)", requested_range)
        data = (site / "sample.webm").read_bytes()
        if not match or int(match[1]) >= len(data):
            self.send_error(416)
            return
        start = int(match[1])
        end = min(int(match[2]), len(data) - 1) if match[2] else len(data) - 1
        if end < start:
            self.send_error(416)
            return
        self.send_response(206)
        self.send_header("Content-Type", "video/webm")
        self.send_header("Content-Length", str(end - start + 1))
        self.send_header("Content-Range", f"bytes {start}-{end}/{len(data)}")
        self.send_header("Accept-Ranges", "bytes")
        self.end_headers()
        self.wfile.write(data[start:end + 1])

gst = C.CDLL("libgstreamer-1.0.so.0")
P, I = C.c_void_p, C.c_int
def api(name, ret, *args):
    fn = getattr(gst, name)
    fn.restype, fn.argtypes = ret, args
    return fn
api("gst_init", None, P, P)(None, None)
pipeline = api("gst_parse_launch", P, C.c_char_p, P)(
    f"videotestsrc num-buffers=45 ! video/x-raw,width=160,height=90,framerate=15/1 ! vp8enc deadline=1 ! webmmux ! filesink location={site/'sample.webm'}".encode(),
    None,
)
if not pipeline:
    raise RuntimeError("GStreamer test pipeline creation failed")
bus = api("gst_element_get_bus", P, P)(pipeline)
set_state = api("gst_element_set_state", I, P, I)
if not set_state(pipeline, 4):
    raise RuntimeError("GStreamer test pipeline failed to start")
message = api("gst_bus_timed_pop_filtered", P, P, C.c_uint64, I)(bus, 20_000_000_000, 1 | 2)
set_state(pipeline, 1)
if not message or (site/"sample.webm").stat().st_size < 1024:
    raise RuntimeError("WebM fixture generation failed")
with ThreadingHTTPServer(("127.0.0.1", 0), partial(FixtureHandler, directory=site)) as server:
    (site.parent / "port").write_text(str(server.server_port))
    server.serve_forever()

