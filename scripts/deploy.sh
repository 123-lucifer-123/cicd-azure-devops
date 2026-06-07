#!/bin/bash
# ─── Deployment Script ────────────────────────────────────────
echo "🚀 Starting deployment..."

IMAGE_NAME="myapp"
CONTAINER_NAME="myapp-container"
PORT=5000

# Stop and remove existing container if running
if [ "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
    echo "⏹️  Stopping existing container..."
    docker stop $CONTAINER_NAME
    docker rm $CONTAINER_NAME
fi

# Pull latest image and run
echo "📦 Pulling latest image..."
docker pull $IMAGE_NAME:latest

echo "▶️  Starting new container..."
docker run -d \
    --name $CONTAINER_NAME \
    -p $PORT:$PORT \
    --restart unless-stopped \
    $IMAGE_NAME:latest

echo "✅ Deployment complete! App running on port $PORT"
