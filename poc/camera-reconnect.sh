#!/bin/bash
# Replace <CAMERA_IP> with the camera's LAN IP before running.

CAMERA="<CAMERA_IP>"
PORT="554"
STREAM="rtsp://<CAMERA_IP>:554/"

echo "Swann camera reconnect monitor started."

while true; do

    if nc -z -w 3 "$CAMERA" "$PORT" 2>/dev/null; then

        echo "[$(date +%T)] Camera available. Starting FFplay..."

        ffplay -autoexit -rtsp_transport tcp -timeout 5000000 "$STREAM"

        echo "[$(date +%T)] FFplay ended. Returning to monitoring."

    else

        echo "[$(date +%T)] Camera unavailable. Retrying in 5 seconds."

    fi

    sleep 5
done
