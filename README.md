# 🔗 CG ShortURL - URL Shortener Service

<div align="center">

![Ruby Version](https://img.shields.io/badge/Ruby-3.4.8-red?logo=ruby)
![Rails Version](https://img.shields.io/badge/Rails-8.1-red?logo=rubyonrails)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-blue?logo=postgresql)
![Redis](https://img.shields.io/badge/Redis-7-red?logo=redis)
![Docker](https://img.shields.io/badge/Docker-Enabled-2496ED?logo=docker)
![License](https://img.shields.io/badge/License-MIT-green)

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
- **Docker & Docker Compose** (optional, but recommended)

### Installation

#### Option 1: Docker (Recommended)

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

# Visit http://localhost:3001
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

# Visit http://localhost:3000
```

### Environment Variables

Create a `.env` file in the root directory:

```env
RAILS_MASTER_KEY=your_master_key_here
POSTGRES_PASSWORD=secure_password
POSTGRES_USER=url_shortener
POSTGRES_DB=url_shortener_development
DB_HOST=localhost
REDIS_URL=redis://localhost:6379/1
```

---

## 💻 Development

### Project Structure

### Background Jobs

#### GeolocateJob

- Fetches geolocation data from IP addresses
- Uses external API (ipapi.co)
- Runs asynchronously via Sidekiq

#### UpdateTitleJob

- Extracts HTML title from target URLs
- Parses HTTP response headers
- Updates ShortUrl record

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
**SSL**: Let's Encrypt (via Nginx)

### Automated Deployment (CI/CD)

Every push to `master` branch triggers:

1. **Test Stage** - Run RSpec + Rubocop + Asset compilation
2. **Deploy Stage** - SSH to server → Pull code → Build Docker images → Run migrations → Restart containers

### Manual Deployment

```bash
# SSH into production server
ssh opc@134.185.87.119

# Navigate to project directory
cd /home/opc/projects/url-shortener

# Run deployment script
./deploy.sh

# Or manually with docker-compose
docker compose build --pull
docker compose up -d
docker compose exec web bin/rails db:prepare
```

---

## 🎨 UI/UX Features

### Design Principles

- **Minimalist**: Clean, distraction-free interface
- **Responsive**: Mobile-first design with SCSS
- **Fast**: Turbo Drive for instant page transitions
- **Accessible**: Semantic HTML, ARIA labels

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
- **About** - Service information

---

## 📞 Contact

**Developer**: Jack Yong  
**Email**: yongjack010413@gmail.com  
**Project Link**: [https://gitlab.com/yongjack010413/url-shortener](https://gitlab.com/yongjack010413/url-shortener)  
**Live Demo**: [https://shorturl.jackyong.dev](https://shorturl.jackyong.dev)

---

<div align="center">

**⭐ Thank You ⭐**

</div>
