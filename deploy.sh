#!/bin/bash

echo "Stopping existing containers..."
docker compose down -v

echo "Building fresh images..."
docker compose build --no-cache

echo "for starting the container..."
docker compose up --build -d

echo "Starting containers..."
docker compose up -d

echo "Deployment completed successfully 🚀"
