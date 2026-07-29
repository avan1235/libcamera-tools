#!/bin/sh

WIDTH=640
HEIGHT=480
FRAMERATE=15
QUALITY=80

set -e
set -o pipefail

while [ "$#" -gt 0 ]; do
  case "$1" in
    --width|-w) WIDTH="$2"; shift 2 ;;
    --height|-h) HEIGHT="$2"; shift 2 ;;
    --framerate|-f) FRAMERATE="$2"; shift 2 ;;
    --quality|-q) QUALITY="$2"; shift 2 ;;
    --help)
      echo "📋 Usage: $0 [options]"
      echo "Options:"
      echo "  --width, -w WIDTH    📐 Video width (default: 640)"
      echo "  --height, -h HEIGHT  📏 Video height (default: 480)"
      echo "  --framerate, -f FPS  ⏱️  Framerate (default: 15)"
      echo "  --quality, -q Q      📸 MJPEG quality (default: 100)"
      exit 0
      ;;
    *) echo "❌ Unknown parameter: $1"; exit 1 ;;
  esac
done

cat <<EOF > go2rtc.yaml
streams:
  video_stream: "exec:rpicam-vid -t 0 --width $WIDTH --height $HEIGHT --framerate $FRAMERATE --codec mjpeg --quality $QUALITY --nopreview --inline -o -"

rtsp:
  listen: ""

webrtc:
  listen: ""
EOF

echo "🚀 Starting hardware-accelerated broadcast server..."
echo "🎬 Resolution: ${WIDTH}x${HEIGHT} @ ${FRAMERATE}fps, Quality: ${QUALITY}"
echo "📡 Stream will be available at: http://<PI_IP>:1984/api/stream.mjpeg?src=video_stream"

go2rtc -c go2rtc.yaml