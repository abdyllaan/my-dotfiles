#!/usr/bin/env python3

import subprocess
import json

def run(cmd):
    try:
        return subprocess.check_output(
            cmd, stderr=subprocess.DEVNULL
        ).decode().strip()
    except subprocess.CalledProcessError:
        return ""

# =====================
# MPRIS (Spotify / Browser)
# =====================
def get_mpris():
    players = run(["playerctl", "-l"])
    if not players:
        return None

    for player in players.splitlines():
        status = run(["playerctl", "-p", player, "status"]).lower()
        if status not in ("playing", "paused"):
            continue

        title = run(["playerctl", "-p", player, "metadata", "title"])
        artist = run(["playerctl", "-p", player, "metadata", "artist"])

        if not title:
            continue

        icon = "spotify" if "spotify" in player.lower() else "play"
        text = f"{artist} - {title}" if artist else title

        return {
            "text": text,
            "icon": icon,
            "class": status
        }

    return None

# =====================
# MPD (fallback) — AMAN
# =====================
def get_mpd():
    status = run(["mpc", "status"])
    if not status:
        return None

    lines = status.splitlines()
    if len(lines) < 2:
        return None

    track = lines[0].strip()
    state_line = lines[1]

    if not track:
        return None

    if "[playing]" in state_line:
        return {
            "text": track,
            "icon": "play",
            "class": "playing"
        }

    if "[paused]" in state_line:
        return {
            "text": track,
            "icon": "pause",
            "class": "paused"
        }

    return None

# =====================
# MAIN
# =====================
data = get_mpris() or get_mpd()

if not data:
    print(json.dumps({
        "text": "",
        "icon": "stop",
        "class": "empty"
    }))
else:
    print(json.dumps(data))

