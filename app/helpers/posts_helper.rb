module PostsHelper
  # Format date for display
  def formatted_date(date)
    date.strftime("%B %d, %Y") if date
  end

  # Format date with time
  def formatted_datetime(date)
    date.strftime("%B %d, %Y at %I:%M %p") if date
  end

  # Truncate post excerpt
  def post_excerpt(content, length = 120)
    truncate(content, length: length, omission: "...")
  end

  # Get post category badge
  def category_badge(category)
    content_tag(:span, category, class: "category-badge")
  end

  # Get author display
  def display_author(author)
    "👤 #{author}" if author.present?
  end

  # Format post title
  def post_title_link(post)
    link_to post.title, post_path(post), class: "post-title-link"
  end

  # Get reading time estimate
  def estimated_reading_time(content)
    words = content.split.length
    minutes = (words / 200.0).ceil
    "#{minutes} min read"
  end

  # Check if post is recent (last 7 days)
  def recent_post?(post)
    post.created_at > 7.days.ago
  end

  # Format post status badge
  def post_status_badge(post)
    if recent_post?(post)
      content_tag(:span, "NEW", class: "badge badge-success")
    end
  end
end
