#!/bin/bash

# Build the custom web app image (if applicable)
echo "Building web app image..."
docker build -t webapp ./webapp/

# Build the custom database image (if applicable)
echo "Building database image..."
docker build -t mydb ./db/

# Create a Docker network
echo "Creating Docker network..."
docker network create mynetwork

# Create a named volume for persistent data
echo "Creating persistent volume..."
docker volume create myapp-data
