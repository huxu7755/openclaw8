#!/bin/bash

set -e

echo "=== Push OpenClaw Docker Image to Docker Hub ==="
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "Error: Docker is not installed. Please install Docker Desktop or Docker Engine first."
    exit 1
fi

# Ask for Docker Hub credentials
echo "Please enter your Docker Hub username:"
read DOCKER_USERNAME

echo "Please enter your Docker Hub password:"
read -s DOCKER_PASSWORD

echo ""

# Login to Docker Hub
echo "Logging in to Docker Hub..."
docker login -u "$DOCKER_USERNAME" -p "$DOCKER_PASSWORD"

# Build the image
echo "Building Docker image..."
docker build -t "$DOCKER_USERNAME/openclaw:fnos" .

# Push the image
echo "Pushing image to Docker Hub..."
docker push "$DOCKER_USERNAME/openclaw:fnos"

echo ""
echo "=== Push Complete ==="
echo ""
echo "Image pushed to: $DOCKER_USERNAME/openclaw:fnos"
echo ""
echo "To use this image on fnOS, update your docker-compose.yml:"
echo ""
echo "services:"
echo "  openclaw:"
echo "    image: $DOCKER_USERNAME/openclaw:fnos"
echo "    container_name: openclaw"
echo "    ports:"
echo "      - \"28789:18789\""
echo "    volumes:"
echo "      - ./openclaw-data:/root/.openclaw"
echo "    environment:"
echo "      - OPENCLAW_GATEWAY_TOKEN=your-secure-token"
echo "    restart: unless-stopped"
echo "    command: openclaw gateway run --allow-unconfigured"
echo "    healthcheck:"
echo "      test: [\"CMD\", \"wget\", \"-q\", \"--spider\", \"http://localhost:18789/health\", \"||\", \"exit\", \"0\"]"
echo "      interval: 30s"
echo "      timeout: 10s"
echo "      retries: 3"
echo "      start_period: 10s"
echo ""
echo "volumes:"
echo "  openclaw-data:"
echo "    external: false"
