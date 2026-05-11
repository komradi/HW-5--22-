# 📋 Quick Reference Card

## Essential Commands

### Setup
```bash
cd d:/backend/ya/5
bundle install
rails db:create
rails db:migrate
rails db:seed          # Optional: load sample data
rails server           # Start development server
```

### Development
```bash
rails console          # Rails REPL
rails generate ...     # Generate files
rails routes           # View all routes
rails db:rollback      # Undo last migration
rails test             # Run tests
```

### Database
```bash
rails db:create        # Create database
rails db:migrate       # Run migrations
rails db:seed          # Load sample data
rails db:reset         # Drop & recreate database
```

## Directory Map

| Directory | Contents |
|-----------|----------|
| `/app/models/` | Database models |
| `/app/controllers/` | Request handlers |
| `/app/views/` | Templates |
| `/app/assets/stylesheets/` | CSS files |
| `/config/` | Configuration |
| `/db/` | Database migrations |
| `/test/` | Tests |

## Routes Quick Reference

```
GET  /              Index of all posts
GET  /posts         Index of all posts
GET  /posts/new     Form to create post
POST /posts         Create new post
GET  /posts/:id     View single post
GET  /posts/:id/edit Form to edit post
PATCH /posts/:id    Update post
DELETE /posts/:id   Delete post
```

## Post Model

### Validations
- `title` - Required, 5-255 characters
- `content` - Required, minimum 10 characters
- `author` - Required
- `category` - Required

### Attributes
- `id` - Unique identifier
- `title` - Post heading
- `content` - Full post content
- `author` - Author name
- `category` - Category/topic
- `user_id` - Associated user (optional)
- `created_at` - Creation timestamp
- `updated_at` - Last update timestamp

## Colors

| Color | Hex Code | Usage |
|-------|----------|-------|
| Primary | #2c3e50 | Text, headers |
| Secondary | #3498db | Buttons, links |
| Accent | #e74c3c | Call-to-action |
| Light | #ecf0f1 | Backgrounds |

## Form Fields

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| title | string | Yes | 5-255 chars |
| author | string | Yes | Person's name |
| category | string | Yes | Topic/type |
| content | text | Yes | 10+ chars |

## CSS Classes

### Buttons
- `.btn` - Base button
- `.btn-primary` - Blue button
- `.btn-secondary` - Gray button
- `.btn-danger` - Red button
- `.btn-small` - Smaller button

### Components
- `.post-card` - Post display card
- `.form-container` - Form wrapper
- `.alert` - Notification box
- `.alert-success` - Success message
- `.alert-danger` - Error message

## File Paths

```
Project Root: d:\backend\ya\5\

Key Files:
- app/controllers/posts_controller.rb
- app/models/post.rb
- app/views/posts/*.html.erb
- app/assets/stylesheets/blog.css
- config/routes.rb
- db/migrate/*.rb
- db/seeds.rb
```

## Important Settings

### Routes (`config/routes.rb`)
```ruby
resources :posts
root "posts#index"
```

### Database (`config/database.yml`)
```yaml
development:
  adapter: postgresql
  database: blog_development
```

## Testing

```bash
# Run all tests
rails test

# Run specific file
rails test test/models/post_test.rb

# Run with verbose output
rails test --verbose
```

## Deployment Checklist

- [ ] Update database credentials
- [ ] Precompile assets: `rails assets:precompile`
- [ ] Run migrations: `rails db:migrate`
- [ ] Set environment variables
- [ ] Configure email (optional)
- [ ] Set up SSL/HTTPS
- [ ] Add security headers
- [ ] Test in production

## Common Issues & Solutions

### Issue: "Gem dependencies not met"
```bash
bundle install
bundle update
```

### Issue: "Database not found"
```bash
rails db:create
rails db:migrate
```

### Issue: "Port 3000 in use"
```bash
rails server -p 3001
```

### Issue: "Stylesheet not loading"
```bash
# Check CSS file exists in:
app/assets/stylesheets/blog.css
# Restart server if needed
```

## View a Post in Console

```ruby
rails console

# View all posts
Post.all

# View first post
post = Post.first

# View post attributes
post.title
post.content
post.author

# Update post
post.update(title: "New Title")

# Delete post
post.destroy
```

## Create Post in Console

```ruby
rails console

Post.create(
  title: "My New Post",
  content: "This is the content",
  author: "John Doe",
  category: "Technology"
)
```

## Useful Links

- **Rails Guides**: https://guides.rubyonrails.org/
- **Ruby Docs**: https://ruby-doc.org/
- **PostgreSQL**: https://www.postgresql.org/
- **This Project**: See README.md

## Files You'll Edit Most

1. **For styling**: `app/assets/stylesheets/blog.css`
2. **For templates**: `app/views/posts/*.html.erb`
3. **For logic**: `app/controllers/posts_controller.rb`
4. **For validation**: `app/models/post.rb`
5. **For routes**: `config/routes.rb`

## Key Concepts

- **MVC**: Model-View-Controller pattern
- **RESTful**: Resource-oriented architecture
- **Migration**: Database schema change
- **Validation**: Data integrity rules
- **Controller**: Handles requests and responses
- **View**: HTML template
- **Model**: Database object

## Responsive Breakpoints

```css
/* Full size */
@media (max-width: 1200px) {
  /* Large tablets and desktops */
}

@media (max-width: 768px) {
  /* Tablets */
}

@media (max-width: 480px) {
  /* Mobile phones */
}
```

## Performance Tips

- Add database indexes
- Use eager loading (includes)
- Cache frequently accessed data
- Minimize CSS/JS files
- Optimize images
- Use CDN for assets

---

**Version**: 1.0  
**Updated**: May 11, 2026  
**For**: Ruby on Rails Blog Application
