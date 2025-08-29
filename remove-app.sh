#!/bin/bash

# Remove containers
echo "Removing containers..."
docker rm webapp
docker rm mydb

# Remove network
echo "Removing network..."
docker network rm mynetwork

# Remove named volumes
echo "Removing volume..."
docker volume rm myapp-data

# Remove images (if custom images were built)
echo "Removing images..."
docker rmi webapp
docker rmi mydb

echo "All resources removed."
