#!/bin/sh
# Active keyboard layout indicator for Waybar.
# Long-running: prints JSON immediately, then on every sway xkb_layout event.
exec python3 -u - <<'PY'
import json
import subprocess


def short(name):
    if not name:
        return "??"
    n = name.lower()
    if n.startswith("english"):
        return "us"
    if n.startswith("russian"):
        return "ru"
    return n[:2]


last = None


def emit(name):
    global last
    text = short(name)
    if text == last:
        return
    last = text
    print(json.dumps({"text": text, "tooltip": name or "unknown layout", "class": text}, ensure_ascii=False), flush=True)


def initial():
    try:
        out = subprocess.run(["swaymsg", "-t", "get_inputs"], capture_output=True, text=True, timeout=3).stdout
        for i in json.loads(out):
            if i.get("type") == "keyboard" and i.get("xkb_active_layout_name"):
                emit(i["xkb_active_layout_name"])
                return
    except Exception:
        pass
    emit(None)


initial()

p = subprocess.Popen(["swaymsg", "-t", "subscribe", "-m", '["input"]'], stdout=subprocess.PIPE, text=True)
for line in p.stdout:
    try:
        ev = json.loads(line)
    except ValueError:
        continue
    if ev.get("change") == "xkb_layout":
        inp = ev.get("input") or {}
        if inp.get("type") == "keyboard":
            emit(inp.get("xkb_active_layout_name"))
PY
