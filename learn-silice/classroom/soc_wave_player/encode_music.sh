#!/bin/bash
# Usage: ./encode_music.sh <input.mp3> [output.raw] [volume]
# Example: ./encode_music.sh song.mp3 song.raw 1.5
if [ -z "$1" ]; then
  echo "Usage: $0 <input_audio> [output.raw] [volume]"
  exit 1
fi
OUT="${2:-music.raw}"
VOL="${3:-2}"
ffmpeg -y -i "$1" -acodec pcm_u8 -f u8 -filter:a "volume=${VOL}" -ac 1 -ar 8000 "$OUT"
echo "Generated $OUT (PCM u8 mono 8kHz, volume=${VOL})"
