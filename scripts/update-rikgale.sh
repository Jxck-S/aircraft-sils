#!/usr/bin/env bash
# Download rikgale/VRSOperatorFlags silhouette packs from GitHub and extract
# into rikgale/{Silhouettes,TransparentSilhouettes,DVSilhouettes,TransparentDVSilhouettes}.
# Silhouettes.csv is written to rikgale/.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
BASE_URL="https://raw.githubusercontent.com/rikgale/VRSOperatorFlags/main"
DOWNLOADS="$ROOT/rikgale/.downloads"
OUT_SIL="$ROOT/rikgale/Silhouettes"
OUT_TSIL="$ROOT/rikgale/TransparentSilhouettes"
OUT_DV="$ROOT/rikgale/DVSilhouettes"
OUT_TDV="$ROOT/rikgale/TransparentDVSilhouettes"

empty_dir() {
  local d=$1
  mkdir -p "$d"
  find "$d" -mindepth 1 -maxdepth 1 -exec rm -rf {} +
}

fetch() {
  local name=$1
  local dest=$2
  echo "Downloading $name ..."
  curl -fsSL -o "$dest" "$BASE_URL/$name"
}

mkdir -p "$DOWNLOADS"

fetch "Silhouettes.csv" "$ROOT/rikgale/Silhouettes.csv"

fetch "Silhouettes.zip" "$DOWNLOADS/Silhouettes.zip"
empty_dir "$OUT_SIL"
unzip -o -q "$DOWNLOADS/Silhouettes.zip" -d "$OUT_SIL"
echo "Extracted -> $OUT_SIL"

fetch "TransparentSilhouettes.zip" "$DOWNLOADS/TransparentSilhouettes.zip"
empty_dir "$OUT_TSIL"
unzip -o -q "$DOWNLOADS/TransparentSilhouettes.zip" -d "$OUT_TSIL"
echo "Extracted -> $OUT_TSIL"

fetch "DVSilhouettes.zip" "$DOWNLOADS/DVSilhouettes.zip"
empty_dir "$OUT_DV"
unzip -o -q "$DOWNLOADS/DVSilhouettes.zip" -d "$OUT_DV"
echo "Extracted -> $OUT_DV"

fetch "TransparentDVSilhouettes.zip" "$DOWNLOADS/TransparentDVSilhouettes.zip"
empty_dir "$OUT_TDV"
unzip -o -q "$DOWNLOADS/TransparentDVSilhouettes.zip" -d "$OUT_TDV"
echo "Extracted -> $OUT_TDV"

echo "Done. Upstream: $BASE_URL"
