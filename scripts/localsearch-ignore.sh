#!/usr/bin/env bash
# Keep GNOME localsearch (Nautilus/overview file search) off big cache/game dirs, then rebuild its index.
# Already skipped by default: hidden dirs (~/.local/share/Steam, ~/.var/app/*) and anything inside a git repo.
set -euo pipefail

# Dir names skipped anywhere (first four are GNOME defaults). Overwrites any custom list.
gsettings set org.freedesktop.Tracker3.Miner.Files ignored-directories \
  "['po', 'CVS', 'core-dumps', 'lost+found', 'node_modules', 'steamapps', '__pycache__']"

# Specific trees: a .trackerignore file makes localsearch skip the dir it sits in
dirs=("$HOME/android-sdk" "$HOME/Android/Sdk" "$HOME/Games")
command -v go >/dev/null && dirs+=("$(go env GOMODCACHE)")
for d in "${dirs[@]}"; do
  [ -d "$d" ] && touch "$d/.trackerignore" && echo "ignored: $d"
done

echo "before: $(localsearch status 2>/dev/null | head -1)"
localsearch reset -s
systemctl --user restart localsearch-3
echo "index wiped and rebuilding, check with: localsearch status"
