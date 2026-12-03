#!/usr/bin/env bash
# Technical QC pass for one voiceover take: duration, format, sample rate,
# channels, peak level (clipping check), leading/trailing silence.
# Requires ffmpeg + ffprobe on PATH.
#
# Usage: probe-audio.sh <audio_file>

set -euo pipefail

AUDIO="${1:?usage: probe-audio.sh <audio_file>}"

if [ ! -f "$AUDIO" ]; then
  echo "ERROR: file not found: $AUDIO" >&2
  exit 1
fi

echo "== format / stream metadata =="
ffprobe -v quiet -print_format json -show_format -show_streams "$AUDIO" \
  | grep -E '"duration"|"sample_rate"|"channels"|"codec_name"|"bit_rate"' | head -20

DURATION=$(ffprobe -v quiet -show_entries format=duration -of csv=p=0 "$AUDIO")
echo "duration_seconds: $DURATION"

echo ""
echo "== peak level (clipping check — anything near 0 dB is suspect) =="
ffmpeg -i "$AUDIO" -af astats=metadata=0:reset=0 -f null - 2>&1 | grep -i "Peak level" || echo "no peak-level lines returned"

echo ""
echo "== silence detection (threshold -40dB, min duration 0.15s) =="
ffmpeg -i "$AUDIO" -af silencedetect=noise=-40dB:d=0.15 -f null - 2>&1 | grep -E "silence_start|silence_end|silence_duration" || echo "no silence detected at this threshold"

echo ""
echo "Done. Leading silence = first silence_end near t=0 (if silence_start ~0). Trailing silence = duration - last silence_start (if that silence runs to end of file)."
