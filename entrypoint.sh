#!/bin/bash
set -e

if [ "$1" == "--help" ] || [ -z "$1" ]; then
  echo "Usage: docker run --rm <your_dockerhub_user>/yolo <IMAGE_URL>"
  exit 0
fi

IMAGE_URL="$1"
INPUT="/tmp/input.jpg"
OUTPUT="/tmp/predictions.jpg"

echo "[yolo] Downloading image: $IMAGE_URL"
wget -q -O "$INPUT" "$IMAGE_URL"

echo "[yolo] Running darknet detector..."
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights "$INPUT" -dont_show -out "$OUTPUT" 2>&1 | sed -u 's/^/[darknet] /'

if [ -f "predictions.jpg" ]; then
  echo "[yolo] predictions.jpg generated."
else
  echo "[yolo] darknet completed. See console output."
fi

if [ -d /output ]; then
  cp predictions.jpg /output/predictions.jpg || true
  echo "[yolo] Copied predictions to /output/predictions.jpg"
fi

exit 0
