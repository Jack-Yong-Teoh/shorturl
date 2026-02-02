#!/bin/bash

# Deployment script for URL Shortener
# This script should be run on the production server

set -e

echo "🚀 Starting deployment..."

# Configuration
PROJECT_DIR="/home/opc/url-shortener"
BACKUP_DIR="/home/opc/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Navigate to project directory
cd "$PROJECT_DIR" || {
    print_error "Project directory not found: $PROJECT_DIR"
    exit 1
}

# Backup database
print_status "Creating database backup..."
mkdir -p "$BACKUP_DIR"
docker-compose exec -T db pg_dump -U url_shortener url_shortener_production > "$BACKUP_DIR/db_backup_$TIMESTAMP.sql" || print_warning "Database backup failed (might not exist yet)"

# Pull latest code
print_status "Pulling latest code from Git..."
git pull origin master

# Pull latest Docker images
print_status "Pulling latest Docker images..."
docker-compose pull

# Stop old containers
print_status "Stopping old containers..."
docker-compose down

# Start new containers
print_status "Starting new containers..."
docker-compose up -d

# Wait for services to be healthy
print_status "Waiting for services to be healthy..."
sleep 10

# Run database migrations
print_status "Running database migrations..."
docker-compose exec -T web bundle exec rails db:migrate || print_warning "Migrations failed or already up to date"

# Clean up old Docker images
print_status "Cleaning up old Docker images..."
docker image prune -af --filter "until=24h"

# Check container status
print_status "Checking container status..."
docker-compose ps

# Keep only last 7 backups
print_status "Cleaning old backups..."
cd "$BACKUP_DIR"
ls -t db_backup_*.sql | tail -n +8 | xargs -r rm

print_status "Deployment completed successfully! 🎉"
print_status "Application is running at: http://$(hostname -I | awk '{print $1}'):3000"
