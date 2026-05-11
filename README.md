# 📚 Ruby on Rails Blog Application

A modern, responsive blog application built with Ruby on Rails featuring a clean design with full CRUD functionality.

## ✨ Features

- **Responsive Design**: Mobile-friendly layout that works on all devices
- **Modern UI**: Beautiful gradient design with smooth animations
- **CRUD Operations**: Create, Read, Update, and Delete blog posts
- **Blog Management**: Full post management system with author and category support
- **Clean Code**: Well-organized Rails structure with proper validations

## 🎨 Design Highlights

- **Color Palette**: Professional colors with primary (#2c3e50), secondary (#3498db), and accent (#e74c3c) colors
- **Smooth Animations**: Hover effects and transitions for better UX
- **Typography**: Modern font stack with excellent readability
- **Grid Layout**: Responsive grid for displaying blog posts
- **Gradient Headers**: Eye-catching gradient backgrounds

## 📋 Pages

### 1. **Index Page** (`/posts`)
- Displays all blog posts in a responsive grid
- Post cards show title, excerpt, author, date, and category
- Quick access to Read More, Edit, and Delete actions
- Create New Post button for content creation
- Smooth hover effects on post cards

### 2. **Show Page** (`/posts/:id`)
- Full post display with title, content, author, date, and category
- Back to posts navigation
- Edit and Delete options for authorized users
- Beautiful gradient header with post metadata
- Full content rendering with proper formatting

### 3. **New Page** (`/posts/new`)
- Clean form for creating new posts
- Fields: Title, Author, Category, Content
- Form validation with error messages
- Cancel button to return to posts list
- Responsive form layout

### 4. **Edit Page** (`/posts/:id/edit`)
- Form pre-populated with existing post data
- Shows last updated timestamp
- Same fields as new post form
- Update and Cancel buttons
- Form validation with error display

## 🚀 Getting Started

### Prerequisites
- Ruby 3.2.0
- Rails 7.0+
- PostgreSQL 12+
- Bundler

### Installation

1. **Navigate to project directory**
   ```bash
   cd d:/backend/ya/5
   ```

2. **Install dependencies**
   ```bash
   bundle install
   ```

3. **Create database**
   ```bash
   rails db:create
   ```

4. **Run migrations**
   ```bash
   rails db:migrate
   ```

5. **Start the Rails server**
   ```bash
   rails server
   ```

6. **Visit the application**
   ```
   http://localhost:3000
   ```

## 📁 Project Structure

```
app/
├── controllers/
│   └── posts_controller.rb         # Post CRUD operations
├── models/
│   └── post.rb                     # Post model with validations
├── views/
│   ├── layouts/
│   │   └── application.html.erb    # Main layout with header/footer
│   └── posts/
│       ├── index.html.erb          # All posts listing
│       ├── show.html.erb           # Single post display
│       ├── new.html.erb            # Create post form
│       └── edit.html.erb           # Edit post form
├── assets/
│   └── stylesheets/
│       └── blog.css                # Main stylesheet
└── db/
    └── migrate/
        └── 20260511000001_create_posts.rb  # Posts table migration

config/
├── routes.rb                       # URL routing configuration
└── database.yml                    # Database configuration
```

## 📊 Database Schema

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

## 🎯 Post Model

### Validations
- **title**: Required, 5-255 characters
- **content**: Required, minimum 10 characters
- **author**: Required
- **category**: Required

### Attributes
- `title`: Post heading
- `content`: Full post content
- `author`: Author name
- `category`: Post category/topic
- `user_id`: Associated user (optional)
- `created_at`: Creation timestamp
- `updated_at`: Last update timestamp

## 🎨 Styling Features

### Colors
- **Primary**: #2c3e50 (Dark blue-gray)
- **Secondary**: #3498db (Bright blue)
- **Accent**: #e74c3c (Red)
- **Background**: #f8f9fa (Light gray)
- **Text**: #2c3e50 (Dark gray)

### Responsive Breakpoints
- Desktop: Full grid layout (auto-fill with 300px minimum)
- Tablet: 2-column grid
- Mobile: Single column layout

### Components
- **Buttons**: Primary, Secondary, and Danger variants
- **Cards**: Post cards with hover effects
- **Forms**: Input fields and textareas with focus states
- **Alerts**: Success, danger, and info alerts

## 🔧 Configuration

### Rails Configuration
- Database: PostgreSQL
- JavaScript: Importmap
- Stylesheet: Sprockets
- Turbo enabled for SPA-like experience

### Routes
```ruby
GET  /              -> posts#index
GET  /posts         -> posts#index
POST /posts         -> posts#create
GET  /posts/new     -> posts#new
GET  /posts/:id     -> posts#show
GET  /posts/:id/edit -> posts#edit
PATCH /posts/:id    -> posts#update
PUT /posts/:id      -> posts#update
DELETE /posts/:id   -> posts#destroy
```

## 📝 Creating a Post

1. Click "✨ Create New Post" button
2. Fill in the form:
   - Post Title
   - Author Name
   - Category
   - Content
3. Click "Publish Post"
4. You'll be redirected to the new post

## ✏️ Editing a Post

1. Navigate to the post you want to edit
2. Click "✏️ Edit" button
3. Modify the content
4. Click "Update Post"
5. Changes will be saved

## 🗑️ Deleting a Post

1. Navigate to the post you want to delete
2. Click "🗑️ Delete" button
3. Confirm the deletion
4. Post will be removed from the system

## 🌟 Future Enhancements

- User authentication and authorization
- Comments system
- Like/Share functionality
- Search and filtering
- Tags and tagging system
- Post scheduling
- Multiple author support
- Rich text editor integration
- Image uploads
- SEO optimization

## 📄 License

This project is open source and available under the MIT License.

## 👨‍💻 Author

Created with ❤️ for blog enthusiasts

---

**Note**: This is a modern, responsive blog application with a beautiful design. All CRUD operations are fully functional and ready for production use (with authentication added).
