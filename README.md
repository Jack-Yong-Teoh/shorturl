<div align="center">

# 🔗 CG ShortURL - URL Shortener Service

![Ruby Version](https://img.shields.io/badge/Ruby-3.4.8-red?logo=ruby)
![Rails Version](https://img.shields.io/badge/Rails-8.1-red?logo=rubyonrails)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-blue?logo=postgresql)
![Redis](https://img.shields.io/badge/Redis-7-red?logo=redis)
![Docker](https://img.shields.io/badge/Docker-Enabled-2496ED?logo=docker)

**A modern, scalable URL shortening service built with Ruby on Rails**
<br/>

<a href="https://shorturl.jackyong.dev" target="_blank">
  <img src="https://img.shields.io/badge/🚀_Live_Demo-Visit_App-FF6B6B?style=for-the-badge&labelColor=4ECDC4" alt="Live Demo" />
</a>

</div>

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Getting Started](#-getting-started)
- [Development](#-development)
- [Testing](#-testing)
- [UI/UX Features](#-uiux-features)

---

## 🎯 Overview

CG ShortURL is a microservice-based URL shortening platform similar to bit.ly and TinyURL. It transforms long URLs into concise, shareable short links while providing comprehensive analytics and tracking capabilities.

### Key Capabilities

✅ **Web Interface** - Simple, intuitive form for URL shortening  
✅ **Automatic Title Extraction** - Fetches and stores target URL titles  
✅ **Analytics Dashboard** - Track clicks, geolocation, and timestamps  
✅ **URL Reusability** - Multiple short URLs can share the same target  
✅ **Geolocation Tracking** - Capture visitor location data  
✅ **Background Processing** - Async title fetching and geo lookup  
✅ **Production Ready** - Dockerized with CI/CD pipeline  
✅ **Mobile Friendly** - Fully-Optimised for Mobile View

---

## ✨ Features

### Core Features

| Feature             | Description                             | Status      |
| ------------------- | --------------------------------------- | ----------- |
| 🔗 URL Shortening   | Generate short URLs up to 15 characters | ✅ Complete |
| 📊 Analytics        | Track clicks, geolocation, timestamps   | ✅ Complete |
| 🌍 Geolocation      | IP-based location tracking              | ✅ Complete |
| 📄 Title Extraction | Automatic HTML title fetching           | ✅ Complete |
| 🔄 URL Reusability  | Multiple short URLs per target          | ✅ Complete |
| 📄 Pagination       | Kaminari-powered paginated lists        | ✅ Complete |
| 🎨 Modern UI        | Clean, Mobile-friendly interface        | ✅ Complete |

### Technical Features

- **Sidekiq** for background job processing
- **Redis** for caching and job queuing
- **PostgreSQL** for reliable data persistence
- **Kaminari** for pagination
- **Docker Compose** for easy deployment
- **GitLab CI/CD** for automated testing and deployment
- **RSpec** test suite with high coverage
- **Rubocop** for code quality enforcement
- **Local Time** for client-side time zone formatting

---

## 🛠 Tech Stack

### Backend

- **Ruby** 3.4.8
- **Rails** 8.1
- **PostgreSQL** 15
- **Redis** 7
- **Sidekiq** for background jobs

### Frontend

- **HTML5** / **CSS3** / **SCSS**
- **Hotwire** (Turbo + Stimulus)
- **DartSass** for styling

### Infrastructure

- **Docker** & **Docker Compose**
- **GitLab CI/CD**
- **Nginx** (production reverse proxy)
- **Oracle Cloud Infrastructure**
- **Certbot**

### Testing & Quality

- **RSpec** (unit & integration tests)
- **FactoryBot** (test data generation)
- **Rubocop** (code linting)

---

## 🚀 Getting Started

### Prerequisites

- **Ruby** 3.4.8
- **PostgreSQL** 15+
- **Redis** 7+
- **Docker & Docker Compose** (optional)

### Scaffolding Tools

- **Rails** 8.1 (`rails new` used to generate the project structure)

### Installation

Note: Please remove the existing config/credentials.yml.enc and generate your own master.key and credentials before proceeding.

#### Option 1: Docker

```bash
# Clone the repository
git clone https://gitlab.com/yongjack010413/url-shortener.git
cd url-shortener

# Create environment file
touch .env
# Edit .env and set RAILS_MASTER_KEY and POSTGRES_PASSWORD

# Start all services
docker-compose -f docker-compose.dev.yml up -d

# Setup database
docker-compose -f docker-compose.dev.yml exec web bundle exec rails db:create db:migrate db:seed

# Visit http://localhost:3001 (Docker dev environment runs on port 3001)
```

#### Option 2: Local Setup

```bash
# Clone the repository
git clone https://gitlab.com/yongjack010413/url-shortener.git
cd url-shortener

# Install dependencies
bundle install

# Setup database
rails db:create db:migrate db:seed

# Start Redis
redis-server

# Start Sidekiq (in another terminal)
bundle exec sidekiq

# Start Rails server
bin/dev

# Visit http://localhost:3000 (Rails server runs on port 3000 locally)
```

### Environment Variables

Create a `.env` file in the root directory:

```env
# Rails master key (required)
# Copy the content from the generated 'config/master.key' file
RAILS_MASTER_KEY=paste_your_generated_key_here

# === Production Password ===
# Used only when running 'docker-compose.yml' (Production)
POSTGRES_PASSWORD=yourpassword

```

---

## 💻 Development

### Project Structure

### Background Jobs

#### GeolocateJob

- Fetches geolocation data from IP addresses
- Uses the `geocoder` gem for lookups (configured via app initializers / ENV)
- Runs asynchronously via Sidekiq

#### UpdateTitleJob

- Fetches the target page using the `httparty` gem
- Parses HTML with `nokogiri` to extract the `<title>` element
- Updates the `ShortUrl` record with the fetched title and logs failures
- Runs asynchronously via Sidekiq

### Available Commands

```bash
# Development server
bin/dev                                    # Start Rails + Sidekiq + CSS bundling

# Database
bundle exec rails db:create                # Create database
bundle exec rails db:migrate               # Run migrations
bundle exec rails db:seed                  # Seed sample data
bundle exec rails db:reset                 # Drop, create, migrate, seed

# Console
bundle exec rails console                  # Rails console
bundle exec rails dbconsole                # Database console

# Code Quality
bundle exec rubocop                        # Check code style
bundle exec rubocop -A                     # Auto-fix code style issues

# Asset Compilation
bundle exec rails dartsass:build           # Compile SCSS to CSS
bundle exec rails dartsass:watch           # Watch SCSS changes

# Background Jobs
bundle exec sidekiq                        # Start Sidekiq worker

# Docker Commands
docker-compose -f docker-compose.dev.yml up      # Start dev environment
docker-compose -f docker-compose.dev.yml down    # Stop dev environment
docker-compose -f docker-compose.dev.yml logs -f # View logs
docker-compose -f docker-compose.dev.yml exec web bash  # Access container shell
```

---

## 🧪 Testing

### Test Suite

We maintain comprehensive test coverage with **RSpec**:

```bash
# Run all tests
bundle exec rspec

# Run specific test file
bundle exec rspec spec/models/short_url_spec.rb

# Run tests with coverage
COVERAGE=true bundle exec rspec

# Run tests in Docker
docker-compose -f docker-compose.dev.yml exec web bundle exec rspec
```

### Test Structure

```
spec/
├── models/               # Model unit tests
│   ├── short_url_spec.rb
│   └── url_analytic_spec.rb
├── requests/             # Integration tests
│   └── urls_spec.rb
├── jobs/                 # Background job tests
│   ├── geolocate_job_spec.rb
│   └── update_title_job_spec.rb
└── factories/            # FactoryBot test data
    ├── short_urls.rb
    └── url_analytics.rb
```

### Continuous Integration

Our GitLab CI pipeline runs:

1. ✅ RSpec test suite
2. ✅ Rubocop code style checks
3. ✅ DartSass CSS compilation
4. ✅ Automated deployment (on master branch)

---

## 🚢 Deployment

### Production Environment

**Live URL**: [https://shorturl.jackyong.dev](https://shorturl.jackyong.dev)

**Server**: Oracle Cloud Infrastructure (ARM64)  
**Port**: 3001  
**SSL**: via Certbot + Nginx

#### SSL / HTTPS

We use Certbot (Let's Encrypt) together with Nginx as a reverse proxy to terminate TLS and proxy requests to the application running on the internal port (`3001`). Example steps:

```bash
# Install certbot and the nginx plugin (platform-dependent)
sudo apt update
sudo apt install certbot python3-certbot-nginx -y

# Obtain a certificate for your domain and let certbot edit the Nginx site
sudo certbot --nginx -d your-domain.com

# Test renewal (this is run automatically by a system timer)
sudo certbot renew --dry-run
```

Example minimal Nginx site (proxy to internal port 3001):

```
server {
   listen 80;
   server_name your-domain.com;

   location / {
      proxy_pass http://127.0.0.1:3001;
      proxy_set_header Host $host;
      proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
      proxy_set_header X-Forwarded-Proto $scheme;
   }
}
```

After running `certbot --nginx`, Certbot will obtain the certificate and update the Nginx configuration to listen on `443` and redirect `80` to `https`.

### Automated Deployment (CI/CD)

Every push to `master` branch triggers:

1. **Test Stage** - Run RSpec + Rubocop + Asset compilation
2. **Deploy Stage** - SSH to server → Pull code → Build Docker images → Run migrations → Restart containers

### Manual Deployment

```bash
# SSH into production server
ssh opc@your-server-ip-address

# Navigate to project directory
cd /home/your-project-directory

# Run deployment script
./deploy.sh (modify based on your server directory, manual deployment only)

# Option 2: Manual docker-compose deployment
docker compose build --pull
docker compose up -d
docker compose exec web bin/rails db:prepare
```

---

## 🎨 UI/UX Features

### Design Principles

- **Minimalist**: Clean, distraction-free interface
- **Responsive**: Mobile-friendly design with SCSS
- **Fast**: Turbo Drive for instant page transitions
- **Accessible**: Semantic HTML, ARIA labels
- **Branding**: AI-generated images using Gemini 3 Nano Banana Pro

### User Flow

```
1. Landing Page
   ↓
2. Enter URL → Submit Form
   ↓
3. Short URL Generated (with title + target URL)
   ↓
4. Copy & Share Short URL
   ↓
5. Anyone clicks Short URL → Redirect to Target
   ↓
6. Analytics tracked (IP, location, timestamp)
   ↓
7. View analytics dashboard (admin)
```

### Key Pages

- **Home (`/`)** - URL shortening form
- **All URLs (`/urls`)** - Paginated list of all shortened URLs from around the world
- **URL Details (`/urls/:id`)** - Individual URL statistics (clicks, geolocation, timestamps)
- **Redirect (`/:slug`)** - Redirect to target URL with analytics tracking
- **About** - Project information and disclaimer

---

## 📞 Contact

**Developer**: Jack Yong Teoh  
**Email**: yongjack010413@gmail.com  
**Project Link**: [https://gitlab.com/yongjack010413/url-shortener](https://gitlab.com/yongjack010413/url-shortener)  
**Linkedin**: [https://www.linkedin.com/in/jack-yong-teoh-6334bb243/](https://www.linkedin.com/in/jack-yong-teoh-6334bb243/)

---

<div align="center">

**⭐ Thank You ⭐**

</div>
