#!/bin/bash

# Colors for professional output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}>>> Starting Effective Mobile Project Setup...${NC}"

# 1. Check if Docker is installed
if ! [ -x "$(command -v docker)" ]; then
  echo -e "${RED}Error: Docker is not installed. Please install Docker to continue.${NC}" >&2
  exit 1
fi

# 2. Check if Docker Compose is installed
if ! [ -x "$(command -v docker-compose)" ]; then
  echo -e "${RED}Error: Docker Compose is not installed.${NC}" >&2
  exit 1
fi

# 3. Clean up any existing containers and networks
echo -e "${YELLOW}>>> Cleaning up old containers and networks...${NC}"
docker-compose down --remove-orphans

# 4. Build and Start the project
echo -e "${GREEN}>>> Building and launching services (Nginx & Backend)...${NC}"
docker-compose up -d --build

# 5. Wait for services to stabilize
echo -e "${YELLOW}>>> Waiting for services to be ready...${NC}"
sleep 7

# 6. Automated Verification with Retry Logic
echo -e "${GREEN}>>> Verifying deployment...${NC}"

MAX_RETRIES=3
COUNT=0
SUCCESS=false

while [ $COUNT -lt $MAX_RETRIES ]; do
    RESPONSE=$(curl -s http://localhost)
    # The exact string required by the assignment [cite: 12, 45]
    if [ "$RESPONSE" == "Hello from Effective Mobile!" ]; then
        SUCCESS=true
        break
    fi
    echo -e "${YELLOW}Attempt $((COUNT+1)): Service not ready yet, retrying in 3s...${NC}"
    sleep 3
    COUNT=$((COUNT+1))
done

if [ "$SUCCESS" = true ]; then
    echo -e "${GREEN}********************************************${NC}"
    echo -e "${GREEN}SUCCESS: Project is running perfectly!${NC}"
    echo -e "${GREEN}Response: $RESPONSE${NC}"
    echo -e "${GREEN}********************************************${NC}"
    echo -e "\nTo stop the project, run: docker-compose down"
else
    echo -e "${RED}FAILURE: Expected response not received.${NC}"
    echo -e "Received: '$RESPONSE'"
    echo -e "${RED}Checking container logs for debugging...${NC}"
    docker-compose logs --tail=20
    exit 1
fi