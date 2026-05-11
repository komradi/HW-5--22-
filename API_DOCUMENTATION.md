# 📡 API Endpoints Reference

## Base URL

```
http://localhost:3000
```

## Posts Endpoints

### 1. Get All Posts (Index)

**Endpoint:**
```
GET /posts
```

**Response:**
```
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8

[Renders HTML page with all posts]
```

**Parameters:**
None

**Example:**
```bash
curl http://localhost:3000/posts
```

---

### 2. View New Post Form

**Endpoint:**
```
GET /posts/new
```

**Response:**
```
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8

[Renders form for creating new post]
```

**Example:**
```bash
curl http://localhost:3000/posts/new
```

---

### 3. Create New Post

**Endpoint:**
```
POST /posts
```

**Headers:**
```
Content-Type: application/x-www-form-urlencoded
X-CSRF-Token: [token]
```

**Body Parameters:**
```
post[title]=string (required, 5-255 chars)
post[author]=string (required)
post[category]=string (required)
post[content]=text (required, 10+ chars)
```

**Success Response:**
```
HTTP/1.1 302 Found
Location: /posts/1
X-Message: ✅ Post was successfully created.
```

**Error Response:**
```
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8

[Re-renders form with error messages]
```

**Example:**
```bash
curl -X POST http://localhost:3000/posts \
  -d "post[title]=My Post" \
  -d "post[author]=John" \
  -d "post[category]=Tech" \
  -d "post[content]=This is my post content"
```

---

### 4. View Single Post (Show)

**Endpoint:**
```
GET /posts/:id
```

**Parameters:**
- `id` - Post ID (integer)

**Response:**
```
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8

[Renders full post page]
```

**Example:**
```bash
curl http://localhost:3000/posts/1
```

---

### 5. View Edit Post Form

**Endpoint:**
```
GET /posts/:id/edit
```

**Parameters:**
- `id` - Post ID (integer)

**Response:**
```
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8

[Renders form for editing post]
```

**Example:**
```bash
curl http://localhost:3000/posts/1/edit
```

---

### 6. Update Post

**Endpoint:**
```
PATCH /posts/:id
PUT /posts/:id
```

**Headers:**
```
Content-Type: application/x-www-form-urlencoded
X-CSRF-Token: [token]
```

**Parameters:**
- `id` - Post ID (integer)

**Body Parameters:**
```
post[title]=string (optional)
post[author]=string (optional)
post[category]=string (optional)
post[content]=text (optional)
```

**Success Response:**
```
HTTP/1.1 302 Found
Location: /posts/1
X-Message: ✅ Post was successfully updated.
```

**Error Response:**
```
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8

[Re-renders form with error messages]
```

**Example:**
```bash
curl -X PATCH http://localhost:3000/posts/1 \
  -d "post[title]=Updated Title"
```

---

### 7. Delete Post

**Endpoint:**
```
DELETE /posts/:id
```

**Headers:**
```
X-CSRF-Token: [token]
```

**Parameters:**
- `id` - Post ID (integer)

**Response:**
```
HTTP/1.1 302 Found
Location: /posts
X-Message: 🗑️ Post was successfully deleted.
```

**Example:**
```bash
curl -X DELETE http://localhost:3000/posts/1
```

---

## HTTP Status Codes

| Code | Meaning | Example |
|------|---------|---------|
| 200 | OK | Successful GET request |
| 302 | Found/Redirect | Successful POST/PATCH/DELETE |
| 404 | Not Found | Post ID doesn't exist |
| 422 | Unprocessable Entity | Validation failed |
| 500 | Server Error | Internal error |

## Error Handling

### Validation Errors

When validation fails, the form is re-rendered with error messages:

```html
<div class="alert alert-danger">
  <h4>2 errors prohibited this post from being saved:</h4>
  <ul>
    <li>Title is too short (minimum is 5 characters)</li>
    <li>Content is too short (minimum is 10 characters)</li>
  </ul>
</div>
```

### Not Found Error

When accessing a non-existent post:

```
HTTP/1.1 404 Not Found
```

## CSRF Protection

All POST, PATCH, PUT, and DELETE requests require a CSRF token.

The token is available in:
- `<meta name="csrf-token" content="..." />`
- Or as a form hidden field: `authenticity_token`

**Example with token:**
```bash
TOKEN=$(curl http://localhost:3000/posts/new | grep csrf-token | cut -d'"' -f6)

curl -X POST http://localhost:3000/posts \
  -H "X-CSRF-Token: $TOKEN" \
  -d "post[title]=Test Post" \
  -d "post[author]=Test" \
  -d "post[category]=Test" \
  -d "post[content]=Test content here"
```

## Response Headers

**Common Response Headers:**
```
Content-Type: text/html; charset=utf-8
X-XSS-Protection: 1; mode=block
X-Frame-Options: SAMEORIGIN
X-Content-Type-Options: nosniff
```

## Cookies

Rails uses cookies for:
- Session management
- CSRF token (form-based)

**Set-Cookie Example:**
```
Set-Cookie: _blog_session=abc123; path=/; HttpOnly
```

## Redirects

After successful creation/update/deletion, the application redirects:

| Action | Redirect To |
|--------|-------------|
| Create | Show post page |
| Update | Show post page |
| Delete | Index (all posts) |

**Flash Messages:**
- Success: ✅ Operation was successfully completed.
- Error: Error messages displayed in form

## Database Constraints

### Post Validations

| Field | Min Length | Max Length | Required |
|-------|-----------|-----------|----------|
| title | 5 | 255 | Yes |
| content | 10 | No limit | Yes |
| author | 1 | 255 | Yes |
| category | 1 | 255 | Yes |

## Turbo Rails

The application uses Turbo Rails for enhanced navigation:

- Link clicks perform AJAX navigation
- Forms submit via AJAX
- Page updates without full reload
- Smooth transitions

## Content Types

### HTML Forms

Traditional form submission:
```html
<form method="POST" action="/posts">
  <input type="hidden" name="authenticity_token" value="...">
  <input name="post[title]">
  <!-- ... other fields ... -->
</form>
```

### Turbo Forms

Enhanced form submission with Turbo:
```html
<form method="POST" action="/posts" data-turbo-confirm="...">
  <!-- Automatically handled by Turbo -->
</form>
```

## Rate Limiting

Currently not implemented. For production, consider:
- Rack-rate-limiter gem
- Cloudflare rate limiting
- WAF rules

## Authentication

Currently no authentication is implemented.

To add authentication:
1. Add Devise gem
2. Generate User model
3. Add associations to Post model
4. Implement authorization checks

## Pagination

Currently not implemented. To add pagination:

```bash
rails generate pagination
```

Use gem like `kaminari` or `will_paginate`

## Search

Currently not implemented. To add search:

```bash
rails generate search
```

Use gem like `ransack` or implement custom controller logic

## Export

No export functionality currently. Could add:
- JSON export
- CSV export
- PDF export

## API Documentation Tools

Consider integrating:
- Swagger/OpenAPI
- Rspec documentation
- YARD documentation

---

**API Version**: 1.0  
**Framework**: Ruby on Rails 7.0  
**Last Updated**: May 11, 2026
