# libcamera-scripts

This repository contains scripts for streaming video from a Raspberry Pi camera using `libcamera`.

## libcamera-mjpeg.sh

This script starts a local MJPEG stream using `go2rtc`.

### Features

- Hardware-accelerated MJPEG encoding using `rpicam-vid`.
- Low-latency streaming with `go2rtc`.
- Configurable video resolution, framerate, and quality.

### Usage

```bash
./libcamera-mjpeg.sh [options]
```

### Options

-   `--width, -w WIDTH`: Set the video width (default: 640).
-   `--height, -h HEIGHT`: Set the video height (default: 480).
-   `--framerate, -f FPS`: Set the framerate (default: 15).
-   `--quality, -q Q`: Set the MJPEG quality (default: 80).
-   `--help`: Display a list of available options.

### Stream URL

The MJPEG stream will be available at: `http://<PI_IP>:1984/api/stream.mjpeg?src=video_stream`

## libcamera-rtmp.sh

This script streams video to an RTMP server.

### Usage

```bash
./libcamera-rtmp.sh --url RTMP_URL [options]
```

### Options

-   `--url, -u URL`: RTMP(S) streaming URL (required).
-   `--width, -w WIDTH`: Video width (default: 1920).
-   `--height, -h HEIGHT`: Video height (default: 1080).
-   `--framerate, -f FPS`: Framerate (default: 30).
-   `--bitrate, -b BPS`: Video bitrate (default: 4800000).
-   `--help`: Display a list of available options.
