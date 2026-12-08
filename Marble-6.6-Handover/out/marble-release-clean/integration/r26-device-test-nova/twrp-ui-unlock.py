"""Submit one credential through the measured TWRP keypad; read only masks."""
import io
import itertools
import subprocess
import sys
import time
from PIL import Image

ADB = [r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]
TOUCH = """
set -eu
test "$(cat /sys/class/input/event7/device/name)" = goodix_ts
e() { sendevent /dev/input/event7 "$@"; }
"""


def screen():
    raw = subprocess.check_output(ADB + ["exec-out", "/tmp/marble-r26-display"], timeout=8)
    return Image.open(io.BytesIO(raw))


def shell(script, data=None):
    process = subprocess.run(ADB + ["shell", "-T", script], input=data, capture_output=True, timeout=12)
    if process.returncode:
        raise RuntimeError("Recovery rejected the requested input operation")
    return process.stdout.decode(errors="replace").strip()


def color_is_blue(pixel):
    return pixel[2] > 185 and pixel[2] > pixel[0] + 95


def input_frame():
    img = screen()
    if color_is_blue(img.getpixel((960, 2280))):
        return img
    if not color_is_blue(img.getpixel((140, 1680))) or min(img.getpixel((540, 1160))) < 230:
        raise RuntimeError("Screen is neither the keypad nor its idle overlay")
    shell(TOUCH + """
e 3 47 0; e 3 57 220; e 3 53 2050; e 3 54 17000; e 3 48 15; e 1 330 1; e 0 0 0
for x in 2600 3500 4600 5700 6800 7900 8900 9600; do
    e 3 53 "$x"; e 3 54 17000; e 0 0 0; sleep 0.04
done
e 3 57 -1; e 1 330 0; e 0 0 0
sleep 0.7
""")
    img = screen()
    if not color_is_blue(img.getpixel((960, 2280))):
        raise RuntimeError("The idle overlay did not dismiss")
    return img


def masked_count():
    img = input_frame()

    def has_white(x):
        return any(min(img.getpixel((x, y))) >= 195 for y in range(795, 844))

    return sum(1 for active, group in itertools.groupby(range(400, 680), has_white)
               if active and 6 <= len(list(group)) <= 15)


def tap(x, y, identifier):
    shell(TOUCH + """
IFS=" " read -r x y id
e 3 47 0; e 3 57 "$id"; e 3 53 "$x"; e 3 54 "$y"; e 3 48 15; e 1 330 1; e 0 0 0
sleep 0.28
e 3 57 -1; e 1 330 0; e 0 0 0
sleep 0.25
""", f"{x} {y} {identifier}\n".encode())


def main():
    pin = sys.stdin.buffer.readline().rstrip(b"\r\n")
    if len(pin) != 6 or not pin.isdigit():
        raise ValueError("Expected a six-digit PIN on stdin")
    check = shell("getprop ro.boot.slot_suffix; getprop ro.twrp.version; getprop twrp.user.0.decrypt")
    if check.splitlines() != ["_a", "3.7.1_16-Redmi_Note_12_Turbo-by-qiqi", "0"]:
        raise RuntimeError("The original locked TWRP is not active")
    shell("""
if test "$(cat /sys/class/backlight/panel0-backlight/brightness)" -eq 0; then
    test "$(cat /sys/class/input/event3/device/name)" = pmic_pwrkey
    sendevent /dev/input/event3 1 116 1; sendevent /dev/input/event3 0 0 0
    sendevent /dev/input/event3 1 116 0; sendevent /dev/input/event3 0 0 0; sleep 1
fi
""")
    ids = iter(range(300, 360))

    def change(x, y, expected, prior):
        for _ in range(2):
            tap(x, y, next(ids))
            actual = masked_count()
            if actual == expected:
                return
            if actual != prior:
                break
        raise RuntimeError("Unexpected number of masked characters. No submission.")

    count = masked_count()
    if count > len(pin):
        raise RuntimeError("Unrecognized password field")
    for n in range(count, 0, -1):
        change(1900, 23100, n - 1, n)
    if masked_count() != 0:
        raise RuntimeError("Password field did not clear")
    for n, byte in enumerate(pin):
        digit = byte - ord("0")
        x, y = (5400, 23100) if digit == 0 else (1900 + ((digit - 1) % 3) * 3500,
                                               18760 + ((digit - 1) // 3) * 1440)
        change(x, y, n + 1, n)
    if masked_count() != len(pin):
        raise RuntimeError("Password field did not receive every key")
    print("All six masked positions entered. Submitting once.", flush=True)
    tap(8900, 23100, next(ids))
    for _ in range(18):
        time.sleep(1)
        state = shell("getprop twrp.user.0.decrypt; if test -d /sdcard/Download; then echo ready; fi")
        if state.splitlines() in (["1", "ready"], ["true", "ready"]):
            print("TWRP user storage unlocked", flush=True)
            return
    raise RuntimeError("No successful decrypt confirmation")


if __name__ == "__main__":
    main()
