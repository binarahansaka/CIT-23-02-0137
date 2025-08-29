#!/bin/bash

# Start webapp container
echo "Starting web app..."
docker run -d --name webapp --network mynetwork -p 5000:5000 webapp

# Start database container (with persistent volume)
echo "Starting database..."
docker run -d --name mydb --network mynetwork -p 3306:3306 -v myapp-data:/var/lib/mysql mydb

# Ensure containers restart on failure
docker update --restart always webapp
docker update --restart always mydb

echo "App is running at http://localhost:5000"
