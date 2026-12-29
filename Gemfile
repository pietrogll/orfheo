# frozen_string_literal: true

source 'https://rubygems.org'
ruby '3.4.13'
# ruby-gemset=orfheo

# Rails 8.1 Framework
gem 'puma', '~> 8.0.2' # patched: >= 8.0.2 (GHSA-qpgp-93vx-g8v8, GHSA-2vqw-3mp8-cgmx)
gem 'rails', '~> 8.1.2' # resolves to 8.1.4.1 (patched)

gem 'rack-cors' # CORS middleware

# Database & Background Jobs (preserved from Sinatra)
gem 'mongo', '~> 2.8', '>= 2.8'
gem 'redis', '~> 5.0' # Required for Action Cable & Sidekiq
gem 'sidekiq'
gem 'sidekiq-status'
gem 'sucker_punch'

# Authentication & Security (preserved)
gem 'bcrypt'

# External Services (preserved)
gem 'cloudinary'
gem 'uuid'
gem 'httparty'


# Utilities (preserved)
gem 'dotenv'
gem 'json', '~> 2.19' # patched: >= 2.19.9 (GHSA-x2f5-4prf-w687; json 3.x is a breaking change)

# Security pins (Dependabot cleanup)
# Each gem is pinned to the newest release of the line that carries the security
# fix, without crossing into the next major/minor line.
gem 'rack', '~> 3.1.24' # patched: >= 3.1.24 (GHSA-58mf-c3jj-277p and the other rack advisories)
gem 'net-imap', '~> 0.5.15' # patched: >= 0.5.15 (GHSA-46q3-7gv7-qmgg)
gem 'uri', '~> 1.0.4' # patched: >= 1.0.4 (GHSA-j4pr-3wm6-xx2r)
gem 'erb', '~> 6.0.1' # patched: >= 6.0.1.1 (GHSA-q339-8rmv-2mhv)
gem 'nokogiri', '~> 1.19.5' # patched: >= 1.19.5 (GHSA-c4rq-3m3g-8wgx and later advisories)
gem 'faraday', '~> 2.14.3' # patched: >= 2.14.3 (GHSA-98m9-hrrm-r99r)
gem 'websocket-extensions', '~> 0.2.0' # patched: >= 0.2.0 (GHSA-5qm2-87xf-x3ff)

# Sinatra dependencies removed

# Asset Pipeline (Sprockets)
gem 'sassc-rails'
gem 'sprockets-rails'
gem 'sprockets-es6'
gem 'uglifier'

group :development, :test do
  gem 'pry'
  gem 'rails_best_practices', require: false
  gem 'rspec-rails', '~> 7.0' # Rails-specific RSpec support
  gem 'rubocop-rails', require: false
  gem 'rswag'
  gem 'rswag-api'
  gem 'rswag-ui'
  gem 'rswag-specs'
end

group :development do
  gem 'execjs'
  gem 'rerun'
  gem 'mini_racer'
end

group :test do
  gem 'awesome_print'
  gem 'database_cleaner-mongo' # MongoDB test cleanup
  gem 'psych'
  gem 'rack-test'
  gem 'rspec'
  gem 'rspec-eventmachine'
  gem 'sorted_set'
end
