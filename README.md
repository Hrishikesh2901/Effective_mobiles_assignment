Project Overview
This repository contains a containerized web application setup consisting of a Python-based backend and an Nginx reverse proxy. The goal of this project is to demonstrate secure container orchestration, automated deployment, and networking best practices using Docker and Docker Compose.

Architecture

The system follows a two-tier architecture:
    . Nginx (Reverse Proxy): Acts as the entry point, listening on port 80 and forwarding requests to the backend.
    . Backend (Python): A minimal HTTP server listening on port 8080, isolated from public access.
    . Flow: User -> Nginx (Port 80) -> Internal Docker Network -> Backend (Port 8080).
-------------------------------------------------------------------------------------------------------------
.
├── backend/            # Python application and its Dockerfile [cite: 48, 49, 50]
├── nginx/              # Nginx configuration and its Dockerfile [cite: 51, 52]
├── docker-compose.yml  # Orchestration file [cite: 33, 53]
├── run.sh              # Automation script for one-click setup
├── .gitignore          # To keep the repository clean [cite: 126]
└── README.md           # Documentation [cite: 54, 55]
_____________________________________________________________________________________________________________

Prerequisites

. Docker 
. Docker Compose

Quick Start (One-Click Setup)
To build, deploy, and verify the project automatically, run the provided automation script:
chmod +x run.sh
./run.sh

Manual Setup
Alternatively, you can use standard Docker Compose commands:
docker-compose up -d --build


How to Verify
Once the containers are running, you can test the setup using curl:
curl http://localhost

Expected Output:
Hello from Effective Mobile! [cite: 45]

Technical Implementation Details
. Security: Containers run as non-root users where applicable.
. Networking: The backend service is not published to the host machine, ensuring it is only accessible via the Nginx proxy.
. Optimized Images: Used alpine and slim base images to minimize size and reduce vulnerabilities.. 
. Healthchecks: Implemented basic service dependency checks via depends_on.

Technologies Used
. Docker for containerization.
. Docker Compose for orchestration.
. Nginx as a reverse proxy.
. Python for the backend server.
. Bash for automation scripting.

-------------------------------------------------------------------------------------------------------------
Visual Architecture:
[ Client ] --(Port 80)--> [ Nginx Container ] 
                                 |
                          (Internal Docker Network)
                                 |
                                 v
                          [ Backend Container (Port 8080) ]

-------------------------------------------------------------------------------------------------------------