#!/bin/bash
set -e

CONTAINER_NAME="ceg3120-app"
IMAGE_NAME="ncncope123/ceg3120-app:latest"

echo "[$(date)] Starting container refresh"

# pulling latest image from dockerhub

echo "Pulling latest image: $IMAGE_NAME"

docker pull "$IMAGE_NAME"

if [ "$(docker ps -a -q -f name=^/${CONTAINER_NAME}$)" ]; then
    echo "Stopping existing container"


    docker stop "$CONTAINER_NAME"

echo "Removing existing container"
  
  docker rm "$CONTAINER_NAME"
fi

echo "Running new container"
docker run -d \

    --name "$CONTAINER_NAME" \


    --restart unless-stopped \

    -p 80:80 \

    "$IMAGE_NAME"

echo "[$(date)] Container refresh completed successfully!"
