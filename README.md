# YOLOv3 Docker Package

## 📌 Overview

This project packages the Darknet YOLOv3 object detection system into a
Docker image as required by the assignment.

## 🚀 How to Build

``` bash
docker build -t <your_dockerhub_user>/yolo:latest .
```

## ▶️ How to Run

``` bash
docker run --rm <your_dockerhub_user>/yolo <IMAGE_URL>
```

Example:

``` bash
docker run --rm yourid/yolo https://upload.wikimedia.org/wikipedia/commons/4/45/A_small_cup_of_coffee.JPG
```

## 📤 Push to Docker Hub

``` bash
docker login
docker push <your_dockerhub_user>/yolo:latest
```

## 📝 Files Included

-   Dockerfile
-   entrypoint.sh
-   README.md \`\`\`
