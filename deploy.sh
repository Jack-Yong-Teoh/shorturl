

set -e

PROJECT_DIR="/home/opc/projects/url-shortener"
BACKUP_DIR="/home/opc/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

print_status() { echo -e "${GREEN}✓${NC} $1"; }
print_warning() { echo -e "${YELLOW}⚠${NC} $1"; }
print_error() { echo -e "${RED}✗${NC} $1"; }

echo "Starting deployment..."

cd "$PROJECT_DIR" || {
    print_error "Directory not found: $PROJECT_DIR"
    exit 1
}

print_status "Backing up database..."
mkdir -p "$BACKUP_DIR"
if docker compose exec -T db pg_dump -U url_shortener url_shortener_production > "$BACKUP_DIR/db_$TIMESTAMP.sql"; then
    print_status "Backup saved to $BACKUP_DIR/db_$TIMESTAMP.sql"
else
    print_warning "Backup failed (Database might be down or initializing)"
fi

print_status "Pulling code from Git..."
git pull origin master

print_status "Building Docker images on server (ARM64)..."
docker compose build --pull

print_status "Recreating containers..."
docker compose up -d --remove-orphans

print_status "Running DB migrations..."
docker compose exec -T web bundle exec rails db:prepare

print_status "Cleaning up old images and artifacts..."
docker image prune -f
docker system prune -f --volumes

print_status "Rotating backups..."
cd "$BACKUP_DIR"
ls -t db_*.sql | tail -n +8 | xargs -r rm --

print_status "Deployment Success!"