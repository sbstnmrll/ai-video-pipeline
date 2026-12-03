#!/usr/bin/env bash
# Extract metadata, evenly spaced frames, scene-change frames and a contact sheet
# from a reference video, WITHOUT modifying the source file.
#
# Usage:
#   analyze-reference.sh <video_path> <output_dir> [frame_count] [grid]
#
#   frame_count  target number of evenly spaced frames for the contact sheet (default 24)
#   grid         tile grid for the contact sheet, COLSxROWS (default 6x4; should equal frame_count cells)
#
# Requires ffmpeg and ffprobe on PATH.

set -euo pipefail

VIDEO="${1:?usage: analyze-reference.sh <video_path> <output_dir> [frame_count] [grid]}"
OUTDIR="${2:?usage: analyze-reference.sh <video_path> <output_dir> [frame_count] [grid]}"
FRAME_COUNT="${3:-24}"
GRID="${4:-6x4}"

if [ ! -f "$VIDEO" ]; then
  echo "ERROR: video not found: $VIDEO" >&2
  exit 1
fi

mkdir -p "$OUTDIR/frames" "$OUTDIR/scenes"

echo "== metadata =="
ffprobe -v quiet -print_format json -show_format -show_streams "$VIDEO" > "$OUTDIR/metadata.json"
grep -E '"duration"|"width"|"height"|"r_frame_rate"|"codec_name"' "$OUTDIR/metadata.json" | head -20

DURATION=$(ffprobe -v quiet -show_entries format=duration -of csv=p=0 "$VIDEO")
INTERVAL=$(awk -v d="$DURATION" -v n="$FRAME_COUNT" 'BEGIN { v = d/n; if (v < 0.1) v = 0.1; printf "%.3f", v }')

echo "== duration: ${DURATION}s -> sampling every ${INTERVAL}s for ~${FRAME_COUNT} frames =="
ffmpeg -y -loglevel error -i "$VIDEO" -vf "fps=1/${INTERVAL}" "$OUTDIR/frames/frame_%03d.jpg"

echo "== scene-change frames (supplementary, count varies) =="
ffmpeg -y -loglevel error -i "$VIDEO" -vf "select='gt(scene,0.35)'" -fps_mode vfr "$OUTDIR/scenes/scene_%03d.jpg" || true

echo "== contact sheet (grid ${GRID}) =="
ffmpeg -y -loglevel error -i "$OUTDIR/frames/frame_%03d.jpg" -frames:v 1 -vf "tile=${GRID}" "$OUTDIR/contact-sheet.jpg"

echo "Done. Wrote: $OUTDIR/metadata.json, $OUTDIR/frames/, $OUTDIR/scenes/, $OUTDIR/contact-sheet.jpg"
echo "Source video was not modified: $VIDEO"
