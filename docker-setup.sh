#!/bin/bash

set -e

echo "=== OpenClaw Docker Setup for fnOS ==="
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "Error: Docker is not installed. Please install Docker Desktop or Docker Engine first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker compose &> /dev/null; then
    echo "Error: Docker Compose is not installed. Please install Docker Compose v2 or later."
    exit 1
fi

echo "1. Building Gateway image..."
docker build -t openclaw:local -f Dockerfile .

echo ""
echo "2. Running onboarding wizard..."
docker compose run --rm openclaw-cli onboard

echo ""
echo "3. Starting Gateway via Docker Compose..."
docker compose up -d openclaw-gateway

echo ""
echo "4. Generating Gateway token..."
token=$(docker compose run --rm openclaw-cli token generate)

# Write token to .env file
echo "OPENCLAW_TOKEN=$token" > .env

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Gateway is now running at http://127.0.0.1:18789/"
echo "Token has been written to .env file"
echo ""
echo "To access the dashboard with token, run:"
echo "  docker compose run --rm openclaw-cli dashboard --no-open"
echo ""
echo "Optional: Configure providers in the control UI"
echo ""
echo "For more information, visit: https://docs.openclaw.ai/zh-CN/install/docker"
