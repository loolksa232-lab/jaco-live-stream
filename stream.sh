#!/bin/bash
set -u

: "${INPUT_STREAM:?INPUT_STREAM is required}"
: "${RTMP_URL:?RTMP_URL is required}"

while true; do
  ffmpeg -nostdin -fflags +genpts -re -i "$INPUT_STREAM" \
    -c:v libx264 -preset veryfast -tune zerolatency -pix_fmt yuv420p \
    -b:v 2500k -maxrate 2500k -bufsize 5000k -g 60 -keyint_min 60 \
    -c:a aac -b:a 128k -ar 44100 -ac 2 \
    -f flv "$RTMP_URL"

  echo "انقطع البث، جارٍ إعادة الاتصال خلال 5 ثوانٍ..."
  sleep 5
done
