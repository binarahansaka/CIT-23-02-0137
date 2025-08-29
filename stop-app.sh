#!/bin/bash

# Stop the containers
echo "Stopping containers..."
docker stop webapp
docker stop mydb

echo "App stopped. Data is preserved for the next run."
