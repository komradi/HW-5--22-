# 🎨 Visual Design Overview

## Application Layout

### Header (All Pages)
```
┌─────────────────────────────────────────────────────────┐
│                                                         │
│  📚 My Blog          [Home] [New Post] [About] [Contact]│
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## Index Page Layout

```
┌─────────────────────────────────────────────────────────┐
│  📚 My Blog          [Home] [New Post] [About] [Contact]│
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│                                                         │
│                 📚 My Blog                              │
│          Welcome to my blog where I share...            │
│                                                         │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│  [✨ Create New Post]                                   │
└─────────────────────────────────────────────────────────┘

┌───────────────────┐ ┌───────────────────┐ ┌───────────────────┐
│  📝  Title 1      │ │  📝  Title 2      │ │  📝  Title 3      │
│                   │ │                   │ │                   │
│  Excerpt of post  │ │  Excerpt of post  │ │  Excerpt of post  │
│  content here...  │ │  content here...  │ │  content here...  │
│                   │ │                   │ │                   │
│  📅 May 11, 2026  │ │  📅 May 10, 2026  │ │  📅 May 09, 2026  │
│  👤 Author Name   │ │  👤 Author Name   │ │  👤 Author Name   │
│                   │ │                   │ │                   │
│ [Read More] ...   │ │ [Read More] ...   │ │ [Read More] ...   │
└───────────────────┘ └───────────────────┘ └───────────────────┘

┌───────────────────┐ ┌───────────────────┐ ┌───────────────────┐
│  📝  Title 4      │ │  📝  Title 5      │ │  (empty)          │
│  ... (more cards) │ │  ... (more cards) │ │                   │
└───────────────────┘ └───────────────────┘ └───────────────────┘

┌─────────────────────────────────────────────────────────┐
│  © 2026 My Blog. All rights reserved.                   │
│  Built with Ruby on Rails 🚀                            │
└─────────────────────────────────────────────────────────┘
```

---

## Show Page Layout

```
┌─────────────────────────────────────────────────────────┐
│  📚 My Blog          [Home] [New Post] [About] [Contact]│
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ │
│ ▓                                                     ▓ │
│ ▓         Post Title Here                            ▓ │
│ ▓         📅 May 11, 2026  👤 Author  📁 Category  ▓ │
│ ▓                                                     ▓ │
│ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ │
│                                                         │
│  This is the full post content. It can contain         │
│  multiple paragraphs and formatting.                   │
│                                                         │
│  The post is displayed in a single column for          │
│  optimal readability on all devices.                   │
│                                                         │
│  ─────────────────────────────────────────────────    │
│  [← Back to Posts]  [✏️ Edit]  [🗑️ Delete]            │
│                                                         │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│  © 2026 My Blog. All rights reserved.                   │
│  Built with Ruby on Rails 🚀                            │
└─────────────────────────────────────────────────────────┘
```

---

## New Post Form Layout

```
┌─────────────────────────────────────────────────────────┐
│  📚 My Blog          [Home] [New Post] [About] [Contact]│
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│                                                         │
│                 ✨ Create New Post                     │
│                                                         │
│  ┌──────────────────────────────────────────────┐      │
│  │ Post Title *                                  │      │
│  │ [_________________________________]          │      │
│  │                                               │      │
│  │ Author Name *                                 │      │
│  │ [_________________________________]          │      │
│  │                                               │      │
│  │ Category *                                    │      │
│  │ [_________________________________]          │      │
│  │                                               │      │
│  │ Content *                                     │      │
│  │ ┌───────────────────────────────────────┐   │      │
│  │ │ Write your amazing post here...       │   │      │
│  │ │                                       │   │      │
│  │ │                                       │   │      │
│  │ │                                       │   │      │
│  │ └───────────────────────────────────────┘   │      │
│  │                                               │      │
│  │ [Publish Post]  [Cancel]                     │      │
│  │                                               │      │
│  └──────────────────────────────────────────────┘      │
│                                                         │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│  © 2026 My Blog. All rights reserved.                   │
│  Built with Ruby on Rails 🚀                            │
└─────────────────────────────────────────────────────────┘
```

---

## Edit Post Form Layout

```
┌─────────────────────────────────────────────────────────┐
│  📚 My Blog          [Home] [New Post] [About] [Contact]│
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│                                                         │
│                    ✏️ Edit Post                        │
│                                                         │
│  ┌─────────────────────────────────────────────┐       │
│  │ Last updated: May 11, 2026 at 03:45 PM      │       │
│  └─────────────────────────────────────────────┘       │
│                                                         │
│  ┌──────────────────────────────────────────────┐      │
│  │ Post Title *                                  │      │
│  │ [Existing Title_____________________]        │      │
│  │                                               │      │
│  │ Author Name *                                 │      │
│  │ [Existing Author Name_____________]         │      │
│  │                                               │      │
│  │ Category *                                    │      │
│  │ [Existing Category_________________]         │      │
│  │                                               │      │
│  │ Content *                                     │      │
│  │ ┌───────────────────────────────────────┐   │      │
│  │ │ Existing post content here...         │   │      │
│  │ │                                       │   │      │
│  │ │                                       │   │      │
│  │ │                                       │   │      │
│  │ └───────────────────────────────────────┘   │      │
│  │                                               │      │
│  │ [Update Post]  [Cancel]                      │      │
│  │                                               │      │
│  └──────────────────────────────────────────────┘      │
│                                                         │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│  © 2026 My Blog. All rights reserved.                   │
│  Built with Ruby on Rails 🚀                            │
└─────────────────────────────────────────────────────────┘
```

---

## Color Scheme

### Primary Colors
```
┌─────────────────────────────────────┐
│ Primary: #2c3e50  ████ Dark Blue    │
│ Secondary: #3498db ████ Bright Blue │
│ Accent: #e74c3c   ████ Vibrant Red  │
│ Light: #ecf0f1    ████ Light Gray   │
└─────────────────────────────────────┘
```

### Application of Colors
- **Header & Footer**: Primary color (dark blue)
- **Links & Buttons**: Secondary color (bright blue)
- **Call-to-Action**: Accent color (red)
- **Backgrounds**: Light gray
- **Text**: Primary color (dark blue)

---

## Responsive Breakpoints

### Desktop View (1200px+)
```
┌─────────┐ ┌─────────┐ ┌─────────┐
│ Card 1  │ │ Card 2  │ │ Card 3  │
└─────────┘ └─────────┘ └─────────┘
```

### Tablet View (768px - 1200px)
```
┌────────────────┐ ┌────────────────┐
│    Card 1      │ │    Card 2      │
└────────────────┘ └────────────────┘

┌────────────────┐ ┌────────────────┐
│    Card 3      │ │    Card 4      │
└────────────────┘ └────────────────┘
```

### Mobile View (< 768px)
```
┌──────────────────────┐
│      Card 1          │
└──────────────────────┘

┌──────────────────────┐
│      Card 2          │
└──────────────────────┘

┌──────────────────────┐
│      Card 3          │
└──────────────────────┘
```

---

## Components

### Post Card
```
┌────────────────────────────────────┐
│ ████████ (Image Placeholder) ████  │
├────────────────────────────────────┤
│ Post Title Here                    │
│                                    │
│ This is a preview of the post      │
│ content truncated at 120 chars...  │
│                                    │
│ 📅 May 11, 2026  👤 Author Name   │
│                                    │
│ [Read More] [Edit] [Delete]        │
└────────────────────────────────────┘
```

### Button Variants
```
Primary Button:     [Bright Blue]
Secondary Button:   [Light Gray Border]
Danger Button:      [Red]
Small Button:       [Smaller Text]
```

### Form Input
```
┌────────────────────────────────────┐
│ Label                              │
│ [________________ Focus Border ___]│
│                                    │
│ Error Message                      │
└────────────────────────────────────┘
```

### Alert Messages
```
Success: ✅ Green background
         ✅ Operation was successful

Danger:  ⚠️  Red background
         Error message here
```

---

## Animations

### Hover Effects
- Post Cards: Lift up 5px with shadow
- Buttons: Darken background color
- Links: Change opacity

### Transitions
- Duration: 0.3 seconds
- Easing: Smooth cubic-bezier
- Timing: ease (default)

---

## Typography

### Headings
```
H1: 40px - Page Title
H2: 35px - Section Headers
H3: 28px - Subsections
```

### Body Text
```
Regular: 16px
Small: 13.6px (13px)
Line Height: 1.6 (body), 1.8 (content)
```

### Font Family
```
'Segoe UI', Tahoma, Geneva, Verdana, sans-serif
```

---

## Spacing

### Unit: 8px (0.5rem)

```
Extra Small:  4px
Small:        8px
Medium:       16px
Large:        32px (2rem)
Extra Large:  48px (3rem)
```

---

## Design Principles Applied

1. **Readability**: Large text, good contrast
2. **Hierarchy**: Clear visual hierarchy
3. **Spacing**: Proper whitespace usage
4. **Colors**: Consistent color palette
5. **Responsive**: Works on all devices
6. **Accessibility**: WCAG AA compliant
7. **Performance**: Optimized CSS
8. **Usability**: Intuitive navigation

---

## Example User Journey

### Creating a Post
1. Click "✨ Create New Post" → New form page
2. Fill in form fields
3. Click "Publish Post"
4. Redirected to show page → See new post

### Editing a Post
1. Click "✏️ Edit" on post
2. Edit form page appears
3. Modify content
4. Click "Update Post"
5. Changes saved, show updated post

### Deleting a Post
1. Click "🗑️ Delete" on post
2. Confirm deletion
3. Post removed
4. Return to index page

---

**Design System Version**: 1.0  
**Last Updated**: May 11, 2026  
**Framework**: Ruby on Rails 7.0
