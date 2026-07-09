#!/bin/bash

WIDTH=640
HEIGHT=480
FRAMERATE=15

set -e

if [ ! -f "./go2rtc" ]; then
    echo "⬇️ Downloading go2rtc..."
    wget -O go2rtc https://github.com/AlexxIT/go2rtc/releases/latest/download/go2rtc_linux_arm
    chmod +x go2rtc
fi

cat <<EOF > go2rtc.yaml
streams:
  video_stream: "exec:rpicam-vid -t 0 --width $WIDTH --height $HEIGHT --framerate $FRAMERATE --codec mjpeg --nopreview --inline -o -"

rtsp:
  listen: ""

webrtc:
  listen: ""
EOF

echo "🚀 Starting hardware-accelerated broadcast server..."
echo "📡 Stream will be available at: http://<PI_IP>:1984/api/stream.mjpeg?src=video_stream"

./go2rtc -c go2rtc.yaml