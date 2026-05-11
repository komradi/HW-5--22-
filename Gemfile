source "https://rubygems.org"

ruby "3.2.0"

# Rails
gem "rails", "~> 7.0.0"
gem "pg", "~> 1.1"
gem "puma", "~> 5.0"

# JavaScript and CSS Processing
gem "sprockets-rails"
gem "webpacker", "~> 5.0"

# Asset Pipeline
gem "dartsass-rails", "~> 0.3.0"
gem "uglifier", ">= 1.3.0"

# Turbo
gem "turbo-rails"
gem "stimulus-rails"

# JSON API Support
gem "jbuilder", "~> 2.7"

# Web Server
gem "rack-cors"

group :development, :test do
  gem "byebug", platforms: [:mri, :mingw, :x64_mingw]
  gem "rspec-rails"
  gem "factory_bot_rails"
end

group :development do
  gem "web-console", ">= 4.1.0"
  gem "rack-mini-profiler", "~> 2.0"
  gem "listen", "~> 3.3"
end

group :test do
  gem "rspec"
  gem "capybara"
end
