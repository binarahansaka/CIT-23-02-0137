# Web Application with Docker

## Deployment Requirements:
- Docker 20.10 or higher
- Docker Compose (optional for easier orchestration)

## Application Description:
This is a simple multi-service web application running in Docker containers. It consists of:
1. A web application (listening on port 5000).
2. A MySQL database container for storing persistent data (listening on port 3306).

## Network and Volume Details:
- **Network:** `mynetwork` - This is the network that connects the containers.
- **Volume:** `myapp-data` - A persistent volume used by the database container.

## Container Configuration:
- **WebApp Container:**
  - Listens on port 5000.
  - Runs the `webapp` service.
- **Database Container:**
  - Listens on port 3306.
  - Uses the persistent volume `myapp-data` to store data.

## Container List:
- **WebApp Container:** Handles the user-facing part of the application.
- **Database Container:** Stores the data for the application in a MySQL database.

## Instructions:
### Prepare the application:
Run the following command to create the resources (network, volume, etc.):
```bash
./prepare-app.sh
```

### Start the application:
Run the following command to start the services:
```bash
./start-app.sh
```
The app is available at [http://localhost:5000](http://localhost:5000).

### Stop the application:
Run the following command to stop the services while preserving data:
```bash
./stop-app.sh
```

### Remove all application resources:
To clean up all created resources, run:
```bash
./remove-app.sh
```

## Example Workflow:
```bash
# Prepare resources
./prepare-app.sh

# Start the application
./start-app.sh

# Access the application at http://localhost:5000

# Stop the application
./stop-app.sh

# Remove the application resources
./remove-app.sh
```
