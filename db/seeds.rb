# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", favorite_movie: movies.first)

# Sample Blog Posts
Post.create(
  title: "Welcome to My Blog 🎉",
  content: "This is my first blog post! I'm excited to share my thoughts and ideas with you. 

This blog is built with Ruby on Rails and features a modern, responsive design. 

Features include:
- Create new posts
- Edit existing posts
- Delete posts
- Beautiful responsive layout
- Smooth animations and transitions

Feel free to create your own posts and explore the application!",
  author: "Blog Owner",
  category: "Announcement"
)

Post.create(
  title: "Ruby on Rails Best Practices",
  content: "Ruby on Rails is a powerful web framework that follows the MVC (Model-View-Controller) pattern.

Key best practices:

1. Keep models thin and controllers skinny
   - Move business logic to models
   - Use services for complex operations

2. DRY Principle (Don't Repeat Yourself)
   - Create reusable code
   - Use partials for view templates
   - Extract common methods into modules

3. Database Optimization
   - Use proper indexes
   - Eager load associations
   - Avoid N+1 queries

4. Security
   - Always sanitize user input
   - Use strong_parameters
   - Implement CSRF protection

5. Testing
   - Write unit tests for models
   - Integration tests for controllers
   - Test all edge cases

By following these practices, you can build robust and maintainable Rails applications.",
  author: "Rails Developer",
  category: "Technology"
)

Post.create(
  title: "The Art of Web Design",
  content: "Web design is the perfect blend of aesthetics and functionality. When designing a website, consider the following principles:

Color Theory:
- Choose a color palette that reflects your brand
- Ensure good contrast for readability
- Use colors consistently throughout

Typography:
- Select readable fonts
- Use font size hierarchies
- Maintain proper line spacing

Layout:
- Use whitespace effectively
- Create visual hierarchy
- Ensure responsive design

User Experience:
- Make navigation intuitive
- Minimize clicks to reach content
- Optimize loading times

Remember, good design is invisible. Users shouldn't notice it—they should just enjoy using your website!",
  author: "Design Enthusiast",
  category: "Design"
)

Post.create(
  title: "Productivity Tips for Developers",
  content: "As a developer, productivity is key to success. Here are some tips to improve your workflow:

Use the Right Tools:
- IDE or code editor of your choice
- Version control (Git)
- Package managers
- Build tools

Time Management:
- Use the Pomodoro Technique
- Take regular breaks
- Batch similar tasks
- Minimize distractions

Code Organization:
- Follow naming conventions
- Keep functions small and focused
- Use comments wisely
- Organize files logically

Learning:
- Read documentation
- Practice regularly
- Review code from others
- Stay updated with trends

Remember: Quality over quantity. It's better to write clean, maintainable code slowly than to rush through messy code.",
  author: "Code Master",
  category: "Productivity"
)

Post.create(
  title: "Getting Started with Web Development",
  content: "So you want to become a web developer? Great! Here's a roadmap to get you started:

Step 1: Learn the Basics
- HTML: Structure
- CSS: Styling
- JavaScript: Interactivity

Step 2: Understand Web Concepts
- HTTP and HTTPS
- REST APIs
- Databases
- Web servers

Step 3: Choose a Backend Language
Options include:
- Ruby (Ruby on Rails)
- Python (Django, Flask)
- JavaScript (Node.js)
- Java (Spring)
- C# (.NET)

Step 4: Learn Frontend Frameworks
- React
- Vue.js
- Angular

Step 5: Master Developer Tools
- Git and GitHub
- Command line
- Debugging
- Testing

Step 6: Build Projects
Start small and gradually increase complexity. Build real projects to learn!

The journey of a thousand miles begins with a single step. Start today!",
  author: "Web Developer",
  category: "Learning"
)

puts "✅ Database seeded successfully!"
puts "📝 Created #{Post.count} sample blog posts"
