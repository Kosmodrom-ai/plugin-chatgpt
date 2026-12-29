#!/bin/sh
# Builds the ZIP for the OpenAI plugin portal from plugin.json, mcp.json and assets/logo.png.
set -e
ROOT="$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)"
VERSION="$(python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["version"])' "$ROOT/plugin.json")"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
cp "$ROOT/plugin.json" "$ROOT/mcp.json" "$STAGE/"
mkdir "$STAGE/assets" && cp "$ROOT/assets/logo.png" "$STAGE/assets/"
mkdir -p "$ROOT/dist"
OUT="$ROOT/dist/kosmodrom-chatgpt-$VERSION.zip"
rm -f "$OUT"
python3 -c 'import shutil,sys;shutil.make_archive(sys.argv[1][:-4],"zip",sys.argv[2])' "$OUT" "$STAGE"
echo "$OUT"
