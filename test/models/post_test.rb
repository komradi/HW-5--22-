require "test_helper"

class PostTest < ActiveSupport::TestCase
  setup do
    @post = Post.new(
      title: "Test Post",
      content: "This is test content for the post",
      author: "Test Author",
      category: "Test"
    )
  end

  test "should be valid with all attributes" do
    assert @post.valid?
  end

  test "should not be valid without title" do
    @post.title = nil
    assert_not @post.valid?
  end

  test "should not be valid with title shorter than 5 characters" do
    @post.title = "Test"
    assert_not @post.valid?
  end

  test "should not be valid without content" do
    @post.content = nil
    assert_not @post.valid?
  end

  test "should not be valid with content shorter than 10 characters" do
    @post.content = "Short"
    assert_not @post.valid?
  end

  test "should not be valid without author" do
    @post.author = nil
    assert_not @post.valid?
  end

  test "should not be valid without category" do
    @post.category = nil
    assert_not @post.valid?
  end

  test "should strip whitespace from fields" do
    @post.title = "  Test Post  "
    @post.author = "  Test Author  "
    @post.category = "  Test  "
    @post.save

    assert_equal "Test Post", @post.title
    assert_equal "Test Author", @post.author
    assert_equal "Test", @post.category
  end
end
