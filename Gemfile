# frozen_string_literal: true

source 'https://rubygems.org'

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem 'dartsass-rails'
gem 'importmap-rails'
gem 'jbuilder'
gem 'pg', '~> 1.1'
gem 'propshaft'
gem 'puma', '>= 5.0'
gem 'rails', '~> 8.1.2'
gem 'stimulus-rails'
gem 'turbo-rails'

# Gneral Purpose Gems
gem 'bootsnap', require: false
gem 'kamal', require: false
gem 'thruster', require: false
gem 'tzinfo-data', platforms: %i[windows jruby]

# Core Functionality Gems
gem 'geocoder' # For GeoLocation
gem 'httparty' # For Https Requests
gem 'image_processing', '~> 1.2'
gem 'nokogiri' # For Title Extraction
gem 'redis'
gem 'sidekiq'

# Pagination
gem 'kaminari'

# Development and Test Gems
group :development, :test do
  # Debugging Tools
  gem 'debug', platforms: %i[mri mingw x64_mingw]

  # Code Quality Tools
  gem 'rubocop-performance', require: false
  gem 'rubocop-rails', require: false

  # Security Tools
  gem 'brakeman', require: false
  gem 'bundler-audit', require: false
end

group :development do
  gem 'web-console'
end

group :test do
  gem 'database_cleaner'
  gem 'factory_bot_rails'
  gem 'rspec-rails'

  # System Testing
  gem 'capybara'
  gem 'selenium-webdriver'
end

gem 'local_time', '~> 3.0'
