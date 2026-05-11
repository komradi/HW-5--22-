# Project Directory Structure

## Complete Directory Tree

```
d:/backend/ya/5/
│
├── 📁 app/
│   ├── 📁 assets/
│   │   ├── 📁 stylesheets/
│   │   │   └── 📄 blog.css                      [Main stylesheet - 500+ lines]
│   │   └── 📁 images/
│   │
│   ├── 📁 controllers/
│   │   ├── 📄 application_controller.rb         [Base controller]
│   │   └── 📄 posts_controller.rb               [CRUD operations]
│   │
│   ├── 📁 helpers/
│   │   └── 📄 posts_helper.rb                   [View helpers]
│   │
│   ├── 📁 models/
│   │   └── 📄 post.rb                           [Post model with validations]
│   │
│   ├── 📁 views/
│   │   ├── 📁 layouts/
│   │   │   └── 📄 application.html.erb          [Main layout]
│   │   └── 📁 posts/
│   │       ├── 📄 index.html.erb                [List all posts]
│   │       ├── 📄 show.html.erb                 [Single post view]
│   │       ├── 📄 new.html.erb                  [Create post form]
│   │       └── 📄 edit.html.erb                 [Edit post form]
│   │
│   └── 📁 mailers/
│
├── 📁 config/
│   ├── 📄 routes.rb                             [URL routing]
│   ├── 📄 database.yml                          [Database config]
│   └── 📁 environments/
│       ├── 📄 development.rb
│       ├── 📄 test.rb
│       └── 📄 production.rb
│
├── 📁 db/
│   ├── 📁 migrate/
│   │   └── 📄 20260511000001_create_posts.rb   [Create posts table]
│   ├── 📄 schema.rb                             [Database schema]
│   └── 📄 seeds.rb                              [Sample data]
│
├── 📁 test/
│   ├── 📁 controllers/
│   │   └── 📄 posts_controller_test.rb          [Controller tests]
│   ├── 📁 models/
│   │   └── 📄 post_test.rb                      [Model tests]
│   ├── 📄 test_helper.rb
│   └── 📁 fixtures/
│
├── 📁 public/
│   ├── 📁 assets/
│   └── 404.html
│
├── 📁 tmp/
│   ├── 📁 cache/
│   ├── 📁 pids/
│   └── 📁 sockets/
│
├── 📁 log/
│   └── 📄 development.log
│
├── 📄 Gemfile                                   [Ruby dependencies]
├── 📄 Gemfile.lock                              [Locked gem versions]
├── 📄 Rakefile                                  [Rails tasks]
├── 📄 .gitignore                                [Git ignore rules]
├── 📄 .env.local                                [Local environment variables]
├── 📄 config.ru                                 [Rack configuration]
│
├── 📖 Documentation Files:
├── 📄 README.md                                 [Main documentation]
├── 📄 SETUP_GUIDE.md                            [Installation guide]
├── 📄 DESIGN_SYSTEM.md                          [Design documentation]
├── 📄 PROJECT_SUMMARY.md                        [Project overview]
└── 📄 DIRECTORY_STRUCTURE.md                    [This file]
```

## Directory Descriptions

### 📁 /app - Application Code

**Controllers/** - Request handlers
- `posts_controller.rb` - Handles all CRUD operations for posts

**Models/** - Database objects
- `post.rb` - Post model with validations

**Views/** - User interface templates
- `layouts/application.html.erb` - Main layout with header/footer
- `posts/index.html.erb` - Blog index page
- `posts/show.html.erb` - Single post view
- `posts/new.html.erb` - Create post form
- `posts/edit.html.erb` - Edit post form

**Assets/** - Stylesheets, images, JavaScript
- `stylesheets/blog.css` - Main stylesheet with all designs

**Helpers/** - View helper methods
- `posts_helper.rb` - Formatting and utility functions

### 📁 /config - Configuration Files

- `routes.rb` - URL routing configuration
- `database.yml` - Database connection settings
- `environments/` - Environment-specific config

### 📁 /db - Database

- `migrate/` - Database migration files
- `schema.rb` - Current database schema
- `seeds.rb` - Sample data for development

### 📁 /test - Test Files

- `controllers/` - Controller tests
- `models/` - Model tests
- `fixtures/` - Test data
- `test_helper.rb` - Test configuration

### 📁 /public - Public Assets

Static files served directly by the web server

### 📁 /log - Application Logs

Development and production logs

### 📁 /tmp - Temporary Files

Cache, PIDs, and socket files

## File Descriptions

### Core Application Files

| File | Purpose | Lines |
|------|---------|-------|
| `posts_controller.rb` | Handle POST requests and logic | ~40 |
| `post.rb` | Define Post model and validations | ~20 |
| `blog.css` | Complete styling system | ~500+ |
| `index.html.erb` | Display all posts | ~80 |
| `show.html.erb` | Display single post | ~70 |
| `new.html.erb` | Create post form | ~60 |
| `edit.html.erb` | Edit post form | ~65 |
| `application.html.erb` | Main layout | ~100 |

### Configuration Files

| File | Purpose |
|------|---------|
| `routes.rb` | URL mapping to controllers |
| `database.yml` | PostgreSQL connection settings |
| `Gemfile` | Ruby gem dependencies |
| `.env.local` | Environment variables |
| `.gitignore` | Files to ignore in Git |

### Documentation Files

| File | Purpose |
|------|---------|
| `README.md` | Project overview and usage |
| `SETUP_GUIDE.md` | Installation steps |
| `DESIGN_SYSTEM.md` | Design documentation |
| `PROJECT_SUMMARY.md` | Complete feature summary |
| `DIRECTORY_STRUCTURE.md` | This file |

## Database Schema

### Posts Table

```sql
CREATE TABLE posts (
  id SERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  content TEXT NOT NULL,
  author VARCHAR(255),
  category VARCHAR(255),
  user_id INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX index_posts_on_user_id ON posts(user_id);
CREATE INDEX index_posts_on_created_at ON posts(created_at);
```

## File Organization Guidelines

### When Adding New Files

- **Models**: Place in `/app/models/`
- **Controllers**: Place in `/app/controllers/`
- **Views**: Place in `/app/views/[resource_name]/`
- **Styles**: Add to `/app/assets/stylesheets/`
- **Tests**: Place in `/test/[models|controllers]/`
- **Migrations**: Place in `/db/migrate/`

### Naming Conventions

- **Models**: Singular (e.g., `post.rb`)
- **Controllers**: Plural (e.g., `posts_controller.rb`)
- **Views**: Plural folder, singular file name (e.g., `posts/show.html.erb`)
- **Migrations**: Timestamp + action (e.g., `20260511000001_create_posts.rb`)
- **Classes**: CamelCase (e.g., `PostsController`)
- **Methods**: snake_case (e.g., `create_post`)

## File Size Reference

```
Very Large (500+ lines):
- blog.css (500+ lines) - Complete styling system

Large (100-200 lines):
- posts_controller.rb (~100 lines)
- application.html.erb (~100 lines)

Medium (50-100 lines):
- index.html.erb (~80 lines)
- show.html.erb (~70 lines)
- new.html.erb (~60 lines)
- edit.html.erb (~65 lines)

Small (20-50 lines):
- post.rb (~20 lines)
- posts_helper.rb (~30 lines)
- application_controller.rb (~20 lines)
```

## Quick File Lookup

### Need to...

- **View all posts** → `/app/views/posts/index.html.erb`
- **See single post** → `/app/views/posts/show.html.erb`
- **Create new post form** → `/app/views/posts/new.html.erb`
- **Edit existing post** → `/app/views/posts/edit.html.erb`
- **Change colors/styles** → `/app/assets/stylesheets/blog.css`
- **Add database field** → `/db/migrate/20260511000001_create_posts.rb`
- **Change route** → `/config/routes.rb`
- **Modify Post model** → `/app/models/post.rb`
- **Handle requests** → `/app/controllers/posts_controller.rb`
- **Configure database** → `/config/database.yml`

## Development Workflow

```
1. Create migration
   └─ /db/migrate/TIMESTAMP_action.rb

2. Run migration
   └─ rails db:migrate

3. Generate model (if needed)
   └─ /app/models/model_name.rb

4. Create controller
   └─ /app/controllers/resources_controller.rb

5. Create views
   └─ /app/views/resources/
      ├─ index.html.erb
      ├─ show.html.erb
      ├─ new.html.erb
      └─ edit.html.erb

6. Add routes
   └─ /config/routes.rb

7. Add styling
   └─ /app/assets/stylesheets/

8. Write tests
   └─ /test/models/ or /test/controllers/
```

---

**Last Updated**: May 11, 2026  
**Total Files**: 30+  
**Total Lines of Code**: 2000+
