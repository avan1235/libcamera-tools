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

## Camera and dependencies installation

1. Add to `/boot/config.txt` lines
   ```
   camera_auto_detect=1
   dtoverlay=vc4-kms-v3d
   ```
2. Use [install.sh](./install.sh) script to install dependencies
3. `reboot`
4. Create proper script in `/root/script.sh` - based either on [libcamera-mjpeg.sh](./libcamera-mjpeg.sh) or on [libcamera-rtmp.sh](./libcamera-rtmp.sh)
5. Add [script](./script) with proper configuration in `/etc/init.d/service`, make scripts executable and start service
   ```bash
   chmod +x /root/script.sh
   chmod +x /etc/init.d/service
   rc-service service start
   rc-update add service default
   ```
## Streaming scripts

### libcamera-mjpeg.sh

This script starts a local MJPEG stream using `go2rtc`.

#### Features

- Hardware-accelerated MJPEG encoding using `rpicam-vid`.
- Low-latency streaming with `go2rtc`.
- Configurable video resolution, framerate, and quality.

#### Usage

```bash
./libcamera-mjpeg.sh [options]
```

#### Options

-   `--width, -w WIDTH`: Set the video width (default: 640).
-   `--height, -h HEIGHT`: Set the video height (default: 480).
-   `--framerate, -f FPS`: Set the framerate (default: 15).
-   `--quality, -q Q`: Set the MJPEG quality (default: 80).
-   `--help`: Display a list of available options.

#### Stream URL

The MJPEG stream will be available at: `http://<PI_IP>:1984/api/stream.mjpeg?src=video_stream`

### libcamera-rtmp.sh

This script streams video to an RTMP server.

#### Usage

```bash
./libcamera-rtmp.sh --url RTMP_URL [options]
```

#### Options

-   `--url, -u URL`: RTMP(S) streaming URL (required).
-   `--width, -w WIDTH`: Video width (default: 640).
-   `--height, -h HEIGHT`: Video height (default: 480).
-   `--framerate, -f FPS`: Framerate (default: 15).
-   `--bitrate, -b BPS`: Video bitrate (default: 1000000).
-   `--help`: Display a list of available options.
