#!/bin/bash
# ─── Rollback Script ──────────────────────────────────────────
echo "⚠️  Initiating rollback..."

IMAGE_NAME="myapp"
CONTAINER_NAME="myapp-container"
PREVIOUS_TAG="previous"

docker stop $CONTAINER_NAME && docker rm $CONTAINER_NAME

echo "🔄 Restoring previous version ($PREVIOUS_TAG)..."
docker run -d \
    --name $CONTAINER_NAME \
    -p 5000:5000 \
    --restart unless-stopped \
    $IMAGE_NAME:$PREVIOUS_TAG

echo "✅ Rollback complete."
