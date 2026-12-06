#!/usr/bin/env bash
# Master final MP4 audio to -16 LUFS and <= -4.5 dBFS True Peak at a clean 48 kHz sample rate.
# Prevents FFmpeg's loudnorm filter from leaving AAC audio upsampled at 96 kHz.

set -euo pipefail

INPUT="${1:?Usage: ./master-48khz.sh input.mp4 output.mp4}"
OUTPUT="${2:-output_mastered.mp4}"

ffmpeg -y -v error -i "$INPUT" -c:v copy \
  -af "loudnorm=I=-16:TP=-4.5:LRA=11,aresample=48000" \
  -ar 48000 -c:a aac -b:a 192k "$OUTPUT"

echo "Mastered $OUTPUT cleanly (-16 LUFS, 48 kHz AAC)."
