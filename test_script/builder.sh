#!/bin/sh

set -e

# Check input arguments
if [ "$#" -ne 2 ]; then
  echo "Usage: builder.sh <github_repo> <dockerhub_repo>"
  exit 1
fi

GITHUB_REPO=$1
DOCKER_REPO=$2

REPO_NAME=$(basename "$GITHUB_REPO")

echo "Logging into Docker Hub..."
echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

echo "Cloning repository..."
git clone https://github.com/$GITHUB_REPO.git

cd $REPO_NAME

echo "Building Docker image..."
docker build -t $DOCKER_REPO:latest .

echo "Pushing to Docker Hub..."
docker push $DOCKER_REPO:latest

echo "Done!"