#!/bin/bash
set -e

# Usage: ./deploy.sh <branch_name>
BRANCH=${1:-dev}  # default to dev if no argument

DEV_IMAGE="rishi9886/dev:$BRANCH"
PROD_IMAGE="rishi9886/prod:$BRANCH"
CONTAINER_NAME="react-app"

echo "Starting deployment for branch: $BRANCH"

# Stop and remove any old container with the same name
echo "Removing old container if it exists..."
docker rm -f $CONTAINER_NAME 2>/dev/null || true

# Clean up any old network used by docker-compose
echo "Cleaning up old docker-compose setup..."
docker-compose down --remove-orphans || true

# Update docker-compose.yml dynamically with correct image
if [ "$BRANCH" == "dev" ]; then
    sed -i "s|image: .*|image: $DEV_IMAGE|" docker-compose.yml
    echo "Using development image: $DEV_IMAGE"
elif [ "$BRANCH" == "master" ]; then
    sed -i "s|image: .*|image: $PROD_IMAGE|" docker-compose.yml
    echo "Using production image: $PROD_IMAGE"
else
    echo " Unknown branch: $BRANCH (no image updated)"
fi

# Start container
echo "Starting new container..."
docker-compose up -d --build

echo "✅ Deployment completed successfully for branch: $BRANCH"

