#!/bin/sh

echo "http://dl-cdn.alpinelinux.org/alpine/edge/testing" >> /etc/apk/repositories
apk update
apk add --no-cache screen ffmpeg rpicam-apps libcamera libcamera-tools libcamera-v4l2 eudev go2rtc
setup-devd udev