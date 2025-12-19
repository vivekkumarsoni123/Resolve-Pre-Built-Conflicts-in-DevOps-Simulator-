#!/bin/bash
# Unified Deployment Script - Supports Production and Development
# Version: 1.0.0

set -e

# Detect environment from NODE_ENV or DEPLOY_ENV
DEPLOY_ENV="${DEPLOY_ENV:-${NODE_ENV:-production}}"

echo "====================================="
if [ "$DEPLOY_ENV" = "development" ]; then
    echo "DevOps Simulator - Development Deploy"
    DEPLOY_MODE="docker-compose"
    APP_PORT=3000
    ENABLE_DEBUG=true
else
    echo "DevOps Simulator - Production Deploy"
    DEPLOY_MODE="kubernetes"
    DEPLOY_REGION="${DEPLOY_REGION:-us-east-1}"
    APP_PORT=8080
    ENABLE_DEBUG=false
fi
echo "====================================="

echo "Environment: $DEPLOY_ENV"
if [ "$DEPLOY_ENV" = "development" ]; then
    echo "Mode: $DEPLOY_MODE"
    echo "Port: $APP_PORT"
    echo "Debug: $ENABLE_DEBUG"
else
    echo "Region: $DEPLOY_REGION"
    echo "Port: $APP_PORT"
fi

# Pre-deployment checks
echo "Running pre-deployment checks..."
if [ ! -f "config/app-config.yaml" ]; then
    echo "Error: Configuration file not found!"
    exit 1
fi

if [ "$DEPLOY_ENV" = "development" ]; then
    # Development deployment steps
    echo "Installing dependencies..."
    npm install
    
    echo "Running tests..."
    npm test
    
    echo "Starting deployment..."
    echo "Using Docker Compose..."
    docker-compose up -d
    
    echo "Waiting for application to be ready..."
    sleep 5
    
    echo "Performing health check..."
    curl -f http://localhost:$APP_PORT/health || exit 1
    
    echo "Deployment completed successfully!"
    echo "Application available at: http://localhost:$APP_PORT"
    echo "Hot reload enabled - code changes will auto-refresh"
else
    # Production deployment steps
    echo "Starting deployment..."
    echo "Pulling latest Docker images..."
    # docker pull devops-simulator:latest
    
    echo "Rolling update strategy initiated..."
    # kubectl rolling-update devops-simulator
    
    echo "Deployment completed successfully!"
    echo "Application available at: https://app.example.com"
fi
