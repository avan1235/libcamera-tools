# libcamera-scripts

## Alpine Linux Headless installation

1. Dowload headless configuration on PIBOOT
   ```bash
   wget https://github.com/macmpi/alpine-linux-headless-bootstrap/raw/469ee440e7d394cca0976c78f357e7a0e1c82cc4/headless.apkovl.tar.gz
   ```
2. Setup Wi-Fi connection

   ```bash
   cat > wpa_supplicant.conf << EOF
   country=PL
   
   network={
       key_mgmt=WPA-PSK
       ssid="mySSID"
       psk="myPassPhrase"
   }
   EOF
   ```
3. Go through `setup-alpine` installing on SD card.
   - Enable community repositories
   - No disks available. Try boot media [y]
   - How would you like to use it? [sys]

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
