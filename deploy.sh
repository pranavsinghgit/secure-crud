#!/bin/bash

echo "Stopping existing containers..."
docker compose down -v

echo "Building fresh images..."
docker compose build --no-cache

echo "Starting containers..."
docker compose up -d

echo "Deployment completed successfully 🚀"
