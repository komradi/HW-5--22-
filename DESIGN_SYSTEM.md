# 🎨 Blog Design System - AI Generated

## Design Overview

A modern, professional blog design created with modern web design principles in mind. The design focuses on readability, user experience, and visual appeal.

## Color Palette

```
Primary Color:    #2c3e50 (Dark Blue-Gray)
Secondary Color:  #3498db (Bright Blue)
Accent Color:     #e74c3c (Vibrant Red)
Light Background: #ecf0f1 (Light Gray)
White:           #ffffff
Text Color:      #2c3e50
Border Color:    #bdc3c7
```

### Color Usage
- **Primary**: Headers, footers, text
- **Secondary**: Buttons, links, highlights
- **Accent**: Call-to-action buttons, alerts
- **Light Background**: Card backgrounds
- **White**: Text on colored backgrounds

## Typography

### Font Stack
```css
font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
```

### Font Sizes
- **H1**: 2.5rem (40px) - Main titles
- **H2**: 2.2rem (35px) - Page titles
- **H3**: 1.8rem (28px) - Section headers
- **Body**: 1rem (16px) - Regular text
- **Small**: 0.85rem (13.6px) - Metadata

### Line Heights
- **Headings**: 1.2
- **Body**: 1.6
- **Content**: 1.8

## Layout

### Grid System
- **Max Width**: 1200px
- **Padding**: 2rem (32px)
- **Gap**: 2rem between grid items
- **Grid Columns**: Auto-fill with minmax(300px, 1fr)

### Responsive Breakpoints
- **Desktop**: Full width up to 1200px
- **Tablet**: Below 768px - 2 column grid
- **Mobile**: Below 480px - Single column

## Components

### 1. Header
- Sticky positioning
- Gradient background (primary to secondary)
- Flexbox layout with navigation
- Responsive menu

### 2. Post Cards
- Rounded corners (8px)
- Box shadow (subtle elevation)
- Hover animation (translateY -5px)
- Grid layout
- Image gradient placeholder
- Excerpt truncation

### 3. Buttons
**Primary Button:**
- Background: Secondary color
- Color: White
- Padding: 0.6rem 1.2rem
- Border radius: 4px
- Hover: Darken background

**Secondary Button:**
- Background: Light background
- Color: Primary text
- Border: 1px solid
- Hover: Darken background

**Danger Button:**
- Background: Accent color
- Color: White
- Hover: Darken background

### 4. Forms
- Full width inputs
- Padding: 0.8rem
- Border: 1px solid
- Focus state: Blue border + shadow
- Textarea: Min-height 150px, resizable

### 5. Cards
- Background: White
- Border radius: 8px
- Box shadow: 0 2px 10px rgba(0,0,0,0.1)
- Padding: 1.5rem
- Hover elevation effect

### 6. Alerts
**Success Alert:**
- Background: #d4edda
- Border: #c3e6cb
- Text: #155724

**Danger Alert:**
- Background: #f8d7da
- Border: #f5c6cb
- Text: #721c24

## Animations

### Transitions
- Duration: 0.3s
- Easing: ease (default cubic-bezier)
- Properties: transform, box-shadow, border-color

### Hover Effects
- Post cards: Lift 5px up
- Buttons: Darken background
- Links: Opacity change

### Shadow Effects
- Subtle: 0 2px 10px rgba(0,0,0,0.1)
- Large: 0 5px 25px rgba(0,0,0,0.15)

## Spacing System

### Base Unit: 0.5rem (8px)

- xs: 0.5rem
- sm: 1rem
- md: 1.5rem
- lg: 2rem
- xl: 3rem

## Page Layouts

### Index Page
```
[Header with Navigation]
       ↓
   [Page Title]
   [Subtitle]
       ↓
[Create Post Button]
       ↓
[Grid of Post Cards]
       ↓
[Footer]
```

### Show Page
```
[Header with Navigation]
       ↓
[Post Title Header]
  [Metadata]
       ↓
[Post Content]
       ↓
[Action Buttons]
       ↓
[Footer]
```

### Form Pages (New/Edit)
```
[Header with Navigation]
       ↓
[Form Container]
  - Title
  - Author
  - Category
  - Content
       ↓
[Submit & Cancel Buttons]
       ↓
[Footer]
```

## Accessibility

- **Color Contrast**: All text meets WCAG AA standards
- **Font Size**: Minimum 16px for readability
- **Focus States**: Visible focus indicators on all interactive elements
- **Semantic HTML**: Proper heading hierarchy
- **Alt Text**: Descriptive for all images
- **Keyboard Navigation**: All interactive elements accessible via keyboard

## Performance Considerations

- **CSS-based animations**: Smooth 60fps performance
- **Minimal images**: Uses CSS gradients instead of images
- **Font optimization**: System fonts for fast loading
- **Mobile-first**: Optimized for mobile devices
- **No external dependencies**: Pure CSS, no frameworks required

## Browser Support

- Chrome/Edge: Latest 2 versions
- Firefox: Latest 2 versions
- Safari: Latest 2 versions
- Mobile browsers: iOS Safari, Chrome Mobile

## Design Patterns

### Card Pattern
Used for displaying individual posts. Cards have:
- Header image area (gradient)
- Content area
- Metadata
- Action buttons

### Form Pattern
Used for creating/editing content. Forms have:
- Clear labeling
- Validation feedback
- Clear call-to-action
- Cancel option

### List Pattern
Used for displaying collections of posts:
- Responsive grid
- Consistent spacing
- Clear visual hierarchy
- Easy navigation

## Responsive Design Rules

1. **Mobile First**: Design for mobile, enhance for larger screens
2. **Flexible Layout**: Use CSS Grid and Flexbox
3. **Flexible Images**: Images scale with containers
4. **Flexible Typography**: Readable on all sizes
5. **Touch-Friendly**: Large touch targets (48px minimum)

## CSS Conventions

- BEM naming: `.block__element--modifier`
- Mobile-first media queries
- CSS variables for reusable values
- Organized by component
- No IDs in selectors
- Minimal specificity

## Customization

To customize colors, update the CSS variables:

```css
:root {
  --primary-color: #2c3e50;
  --secondary-color: #3498db;
  --accent-color: #e74c3c;
  --light-bg: #ecf0f1;
  --white: #ffffff;
  --text-color: #2c3e50;
  --border-color: #bdc3c7;
}
```

---

**Design System Version**: 1.0  
**Last Updated**: May 11, 2026  
**Created by**: AI Design Assistant
