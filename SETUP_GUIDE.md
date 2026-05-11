# 🚀 Quick Setup Guide

## System Requirements

- **Ruby**: 3.2.0 or higher
- **Rails**: 7.0.0 or higher
- **PostgreSQL**: 12 or higher
- **Git**: For version control
- **Bundler**: For managing gems

## Step-by-Step Setup

### 1. Install Ruby (if not already installed)

**Windows:**
```bash
# Using RubyInstaller
# Download from: https://rubyinstaller.org/
# Run the installer and check "Add Ruby to PATH"
```

**macOS (using Homebrew):**
```bash
brew install ruby
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt-get install ruby-full build-essential
```

### 2. Install Rails

```bash
gem install rails -v 7.0.0
```

### 3. Install PostgreSQL

**Windows:**
Download from: https://www.postgresql.org/download/windows/

**macOS:**
```bash
brew install postgresql@15
brew services start postgresql@15
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt-get install postgresql postgresql-contrib
```

### 4. Clone/Navigate to Project

```bash
cd d:/backend/ya/5
```

### 5. Install Dependencies

```bash
# Install Ruby gems
bundle install

# If bundle install fails, update bundler first
gem install bundler
bundle install
```

### 6. Setup Database

```bash
# Create PostgreSQL database user (if needed)
createuser -s blog_dev

# Create database
rails db:create

# Run migrations
rails db:migrate

# (Optional) Seed with sample data
rails db:seed
```

### 7. Start the Server

```bash
# Development server
rails server

# Or with port specification
rails server -p 3000
```

### 8. Access the Application

Open your browser and visit:
```
http://localhost:3000
```

## Verification

### Check Rails Installation
```bash
rails --version
```

### Check Ruby Version
```bash
ruby --version
```

### Check Database Connection
```bash
rails db:migrate:status
```

## Troubleshooting

### Issue: "Gem dependencies not found"
```bash
bundle install
bundle update
```

### Issue: "Database does not exist"
```bash
rails db:create
rails db:migrate
```

### Issue: "Port 3000 already in use"
```bash
rails server -p 3001
```

### Issue: PostgreSQL connection error
Check if PostgreSQL service is running:
```bash
# Windows
services.msc  # Check if PostgreSQL service is running

# macOS
brew services list

# Linux
sudo systemctl status postgresql
```

### Issue: Rails command not found
```bash
gem install rails
# Or add Rails to path
export PATH=$PATH:~/.gem/ruby/*/bin
```

## Development Tasks

### Create New Post

```ruby
# In Rails console
rails console

# Create a post
Post.create(
  title: "My First Post",
  content: "This is the content of my first post.",
  author: "John Doe",
  category: "Technology"
)
```

### View All Posts

```ruby
# In Rails console
Post.all
```

### Update a Post

```ruby
# In Rails console
post = Post.first
post.update(title: "Updated Title")
```

### Delete a Post

```ruby
# In Rails console
post = Post.first
post.destroy
```

## Running Tests

```bash
# Run all tests
rails test

# Run specific test file
rails test test/models/post_test.rb

# Run with RSpec (if installed)
bundle exec rspec
```

## Database Management

### Reset Database (WARNING: Deletes all data)
```bash
rails db:drop
rails db:create
rails db:migrate
```

### Rollback Last Migration
```bash
rails db:rollback STEP=1
```

### View Migration Status
```bash
rails db:migrate:status
```

## Environment Variables

Create `.env` file for local development:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=blog_development
DB_USER=blog_dev
DB_PASSWORD=your_password
```

## Project Structure Reference

```
blog-app/
├── app/
│   ├── controllers/
│   ├── models/
│   ├── views/
│   └── assets/
├── config/
│   ├── routes.rb
│   └── database.yml
├── db/
│   ├── migrate/
│   └── seeds.rb
├── spec/
├── public/
├── Gemfile
├── Gemfile.lock
└── README.md
```

## Common Rails Commands

```bash
# Generate new model
rails generate model Post title:string content:text author:string category:string

# Generate new controller
rails generate controller Posts

# Run migrations
rails db:migrate

# Create new migration
rails generate migration MigrationName

# Start Rails console
rails console

# Open Rails logs
rails log:clear

# Precompile assets
rails assets:precompile
```

## Production Deployment

### Prepare for Production
```bash
# Precompile assets
RAILS_ENV=production rails assets:precompile

# Migrate database
RAILS_ENV=production rails db:migrate

# Start server
RAILS_ENV=production rails server
```

## Next Steps

1. **Start creating posts** - Use the UI to create, read, update, and delete posts
2. **Customize design** - Modify colors and styles in `DESIGN_SYSTEM.md`
3. **Add authentication** - Implement user authentication for security
4. **Deploy** - Use Heroku, DigitalOcean, or AWS for hosting

## Additional Resources

- [Rails Documentation](https://guides.rubyonrails.org/)
- [Ruby Documentation](https://www.ruby-lang.org/en/documentation/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Turbo Rails](https://turbo.hotwired.dev/)

## Support

For issues or questions:
1. Check the README.md
2. Review DESIGN_SYSTEM.md
3. Check Rails logs: `log/development.log`
4. Review Rails documentation

---

**Last Updated**: May 11, 2026
