#!/usr/bin/env python3
"""A WebKitGTK 6 launcher for an isolated ARM64 Linux environment."""
import argparse
import ctypes as C
import os
from pathlib import Path
import re
import sys
from urllib.parse import urlencode, urlsplit
from uuid import uuid4

P, I, S, B = C.c_void_p, C.c_int, C.c_char_p, C.c_bool
gtk = C.CDLL("libgtk-4.so.1")
web = C.CDLL("libwebkitgtk-6.0.so.4")
gio = C.CDLL("libgio-2.0.so.0")
glib = C.CDLL("libglib-2.0.so.0")
gobj = C.CDLL("libgobject-2.0.so.0")
jsc = C.CDLL("libjavascriptcoregtk-6.0.so.1")

def api(lib, name, returns, *args):
    fn = getattr(lib, name)
    fn.restype, fn.argtypes = returns, args
    return fn

def bind_many(lib, prefix, functions):
    return {name: api(lib, prefix + name, *signature) for name, signature in functions.items()}

g = bind_many(gtk, "gtk_", {
    "init": (None,), "window_new": (P,), "window_set_child": (None, P, P),
    "window_set_title": (None, P, S), "window_set_default_size": (None, P, I, I),
    "window_present": (None, P), "window_close": (None, P), "window_fullscreen": (None, P),
    "window_unfullscreen": (None, P),
    "box_new": (P, I, I), "box_append": (None, P, P), "button_new_with_label": (P, S),
    "entry_new": (P,), "entry_set_placeholder_text": (None, P, S),
    "editable_get_text": (S, P), "editable_set_text": (None, P, S),
    "label_new": (P, S), "label_set_text": (None, P, S), "label_set_ellipsize": (None, P, I),
    "label_set_xalign": (None, P, C.c_float),
    "widget_set_hexpand": (None, P, I), "widget_set_vexpand": (None, P, I),
    "widget_set_visible": (None, P, I), "widget_set_sensitive": (None, P, I),
})
w = bind_many(web, "webkit_", {
    "web_view_new": (P,), "web_view_load_uri": (None, P, S), "web_view_get_uri": (S, P),
    "web_view_get_settings": (P, P),
    "settings_set_enable_webgl": (None, P, I),
    "settings_set_media_playback_requires_user_gesture": (None, P, I),
    "web_view_go_back": (None, P), "web_view_go_forward": (None, P), "web_view_reload": (None, P),
    "web_view_can_go_back": (I, P), "web_view_can_go_forward": (I, P),
    "web_view_get_network_session": (P, P), "network_session_set_persistent_credential_storage_enabled": (None, P, I),
    "download_set_destination": (None, P, S), "download_set_allow_overwrite": (None, P, I),
    "download_get_destination": (S, P), "download_get_received_data_length": (C.c_uint64, P),
    "download_cancel": (None, P),
    "web_view_evaluate_javascript": (None, P, S, C.c_ssize_t, S, S, P, P, P),
    "web_view_evaluate_javascript_finish": (P, P, P, P),
})
loop_new = api(glib, "g_main_loop_new", P, P, I)
loop_run = api(glib, "g_main_loop_run", None, P)
loop_quit = api(glib, "g_main_loop_quit", None, P)
loop_unref = api(glib, "g_main_loop_unref", None, P)
signal = api(gobj, "g_signal_connect_data", C.c_ulong, P, S, P, P, P, I)
unref = api(gobj, "g_object_unref", None, P)
as_bool = api(jsc, "jsc_value_to_boolean", I, P)
as_string = api(jsc, "jsc_value_to_string", P, P)
free = api(glib, "g_free", None, P)
add_timeout = api(glib, "g_timeout_add", C.c_uint, C.c_uint, P, P)

def address(value):
    value = value.strip()
    if not value:
        raise ValueError("Enter an address")
    if "://" not in value:
        host = value.split("/")[0]
        value = ("https://" + value) if not any(c.isspace() for c in value) and "." in host else (
            "https://www.google.com/search?" + urlencode({"q": value})
        )
    parsed = urlsplit(value)
    if (parsed.scheme not in {"http", "https"} or not parsed.hostname or parsed.username is not None
            or parsed.password is not None or any(char.isspace() or ord(char) < 32 for char in value)):
        raise ValueError("Use an HTTP or HTTPS address")
    return value

class Browser:
    def __init__(self, download_dir, smoke):
        g["init"]()
        self.download_dir = download_dir
        self.smoke = smoke
        self.download_dir.mkdir(mode=0o700, parents=True, exist_ok=True)
        self.callbacks = []
        self.failures = set()
        self.smoke_bits = set()
        self.exit_code = 2 if smoke else 0
        self.loop = loop_new(None, 0)
        self.window = g["window_new"]()
        g["window_set_title"](self.window, b"Skyward Browser")
        g["window_set_default_size"](self.window, 720, 1000)
        self.layout = g["box_new"](1, 0)
        self.row = g["box_new"](0, 4)
        g["box_append"](self.layout, self.row)
        self.back = self.button("‹", lambda: w["web_view_go_back"](self.view))
        self.forward = self.button("›", lambda: w["web_view_go_forward"](self.view))
        self.button("↻", lambda: w["web_view_reload"](self.view))
        self.entry = g["entry_new"]()
        g["entry_set_placeholder_text"](self.entry, b"https://")
        g["widget_set_hexpand"](self.entry, 1)
        g["box_append"](self.row, self.entry)
        self.button("Go", self.go)
        self.button("×", lambda: g["window_close"](self.window))
        self.status = g["label_new"](b"")
        g["label_set_ellipsize"](self.status, 3)
        g["label_set_xalign"](self.status, 0)
        g["box_append"](self.layout, self.status)
        self.view = w["web_view_new"]()
        w["settings_set_enable_webgl"](w["web_view_get_settings"](self.view), 0)
        if smoke:
            w["settings_set_media_playback_requires_user_gesture"](w["web_view_get_settings"](self.view), 0)
        g["widget_set_vexpand"](self.view, 1)
        g["box_append"](self.layout, self.view)
        g["window_set_child"](self.window, self.layout)
        session = w["web_view_get_network_session"](self.view)
        w["network_session_set_persistent_credential_storage_enabled"](session, 0)
        self.on(session, "download-started", None, (P, P, P), self.download_started)
        self.on(self.entry, "activate", None, (P, P), lambda *_: self.go())
        self.on(self.window, "close-request", I, (P, P), lambda *_: self.close())
        self.on(self.view, "notify::uri", None, (P, P, P), self.uri_changed)
        self.on(self.view, "load-changed", None, (P, I, P), self.load_changed)
        self.on(self.view, "load-failed", I, (P, I, S, P, P), self.load_failed)
        self.on(self.view, "enter-fullscreen", I, (P, P), lambda *_: self.fullscreen(True))
        self.on(self.view, "leave-fullscreen", I, (P, P), lambda *_: self.fullscreen(False))

    def on(self, obj, name, ret, args, fn):
        def dispatch(*values):
            try:
                return fn(*values)
            except Exception as error:
                print(f"{name}: {error}", file=sys.stderr, flush=True)
                if self.smoke:
                    self.close()
                return 0 if ret else None
        callback = C.CFUNCTYPE(ret, *args)(dispatch)
        self.callbacks.append(callback)
        if not signal(obj, name.encode(), C.cast(callback, P), None, None, 0):
            raise RuntimeError(f"Cannot connect {name}")

    def button(self, title, action):
        button = g["button_new_with_label"](title.encode())
        g["box_append"](self.row, button)
        self.on(button, "clicked", None, (P, P), lambda *_: action())
        return button

    def message(self, text):
        g["label_set_text"](self.status, text.encode())

    def close(self):
        loop_quit(self.loop)
        return 1

    def fullscreen(self, active):
        if active:
            g["window_fullscreen"](self.window)
        else:
            g["window_unfullscreen"](self.window)
        g["widget_set_visible"](self.row, not active)
        g["widget_set_visible"](self.status, not active)
        return 1

    def go(self):
        try:
            text = g["editable_get_text"](self.entry).decode()
            w["web_view_load_uri"](self.view, address(text).encode())
            self.message("Loading…")
            if self.smoke:
                print(f"Loading {text}", flush=True)
        except ValueError as error:
            self.message(str(error))

    def uri_changed(self, *_):
        url = w["web_view_get_uri"](self.view)
        if url:
            g["editable_set_text"](self.entry, url)
        g["widget_set_sensitive"](self.back, w["web_view_can_go_back"](self.view))
        g["widget_set_sensitive"](self.forward, w["web_view_can_go_forward"](self.view))

    def load_failed(self, _view, _stage, _uri, _error, _data):
        if self.smoke:
            print(f"WebKit load failed {_stage} {_uri!r}", flush=True)
        self.message("Page could not be opened")
        if self.smoke:
            self.close()
        return 0

    def load_changed(self, _view, stage, _data):
        if self.smoke:
            print(f"WebKit load event {stage}", flush=True)
        if stage != 3:
            return
        self.uri_changed()
        self.message("")
        if not self.smoke or "loaded" in self.smoke_bits:
            return
        self.smoke_bits.add("loaded")
        check = b"document.title === 'Skyward Offline Test' && window.scriptRan === true"
        self.js(check, self.js_checked)

    def js(self, expression, handler, as_text=False):
        def finished(view, result, _data):
            value = w["web_view_evaluate_javascript_finish"](view, result, None)
            try:
                if as_text and value:
                    string = as_string(value)
                    try:
                        handler(C.string_at(string).decode("utf-8", "replace") if string else "")
                    finally:
                        free(string)
                else:
                    handler(bool(value and as_bool(value)))
            except Exception as error:
                print(f"JavaScript check: {error}", file=sys.stderr, flush=True)
                self.close()
            finally:
                if value:
                    unref(value)
        callback = C.CFUNCTYPE(None, P, P, P)(finished)
        self.callbacks.append(callback)
        w["web_view_evaluate_javascript"](self.view, expression, -1, None, None, None, C.cast(callback, P), None)

    def js_checked(self, ok):
        if not ok:
            raise RuntimeError("WebKit did not render or execute fixture JavaScript")
        print("PASS engine rendered document and executed JavaScript", flush=True)
        self.smoke_bits.add("script")
        self.js(b"document.querySelector('#download').click(); window.startVideo(); true", lambda _: None)
        ticks = 0
        def tick(_):
            nonlocal ticks
            if "video" not in self.smoke_bits:
                self.js(b"window.decodedFrameHasColorBars()", self.video_checked)
            ticks += 1
            if ticks in (5, 15):
                self.js(b"""JSON.stringify({
                    status: window.videoStatus, frames: window.presentedFrames,
                    support: document.querySelector('video').canPlayType('video/webm; codecs="vp8"'),
                    time: document.querySelector('video').currentTime,
                    ready: document.querySelector('video').readyState,
                    error: document.querySelector('video').error?.message
                })""", lambda status: print(f"Video status {status}", flush=True), as_text=True)
            return "video" not in self.smoke_bits
        callback = C.CFUNCTYPE(I, P)(tick)
        self.callbacks.append(callback)
        add_timeout(400, C.cast(callback, P), None)

    def video_checked(self, ok):
        if ok and "video" not in self.smoke_bits:
            self.smoke_bits.add("video")
            print("PASS HTML video decoded VP8 and canvas read the expected color bars", flush=True)
            self.finish_smoke()

    def finish_smoke(self):
        if {"script", "video", "download"} <= self.smoke_bits:
            self.exit_code = 0
            self.close()

    def download_started(self, _session, download, _data):
        self.on(download, "decide-destination", I, (P, S, P), self.destination)
        self.on(download, "failed", None, (P, P, P), self.download_failed)
        self.on(download, "finished", None, (P, P), self.download_finished)

    def destination(self, download, suggested, _data):
        raw = suggested.decode("utf-8", "replace") if suggested else "download"
        safe = re.sub(r"[^A-Za-z0-9_.-]", "_", raw.rsplit("/", 1)[-1]).lstrip(".")[:110] or "download"
        file = self.download_dir / f"{uuid4().hex[:8]}-{safe}"
        w["download_set_allow_overwrite"](download, 0)
        w["download_set_destination"](download, os.fsencode(file))
        self.message(f"Downloading {safe}…")
        return 1

    def download_failed(self, download, _error, _data):
        self.failures.add(download)
        self.message("Download failed")

    def download_finished(self, download, _data):
        if download in self.failures:
            self.failures.discard(download)
            return
        path = w["download_get_destination"](download)
        size = w["download_get_received_data_length"](download)
        self.message(f"Download saved · {size:,} bytes")
        if self.smoke and path and size > 0:
            print(f"PASS native download wrote {size} bytes", flush=True)
            self.smoke_bits.add("download")
            self.finish_smoke()

    def run(self, initial):
        g["window_present"](self.window)
        if initial:
            g["editable_set_text"](self.entry, initial.encode())
            self.go()
        if self.smoke:
            callback = C.CFUNCTYPE(I, P)(lambda _: self.close() - 1)
            self.callbacks.append(callback)
            add_timeout(60000, C.cast(callback, P), None)
        loop_run(self.loop)
        loop_unref(self.loop)
        return self.exit_code

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--url", default="")
    parser.add_argument("--downloads", type=Path, required=True)
    parser.add_argument("--offline-smoke", action="store_true")
    options = parser.parse_args()
    root = options.downloads.resolve()
    if options.offline_smoke and urlsplit(options.url).hostname not in {"127.0.0.1", "::1"}:
        parser.error("The offline test uses a loopback fixture")
    return Browser(root, options.offline_smoke).run(options.url)

if __name__ == "__main__":
    raise SystemExit(main())


