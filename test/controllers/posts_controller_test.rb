require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @post = Post.create(
      title: "Test Post Title",
      content: "This is test content for the post",
      author: "Test Author",
      category: "Test"
    )
  end

  test "should get index" do
    get posts_url
    assert_response :success
    assert_select "h1", text: /My Blog/
  end

  test "should get new" do
    get new_post_url
    assert_response :success
    assert_select "h1", text: /Create New Post/
  end

  test "should create post" do
    assert_difference("Post.count") do
      post posts_url, params: {
        post: {
          title: "New Post",
          content: "This is new post content",
          author: "New Author",
          category: "New Category"
        }
      }
    end

    assert_redirected_to post_url(Post.last)
    assert_equal "✅ Post was successfully created.", flash[:notice]
  end

  test "should show post" do
    get post_url(@post)
    assert_response :success
    assert_select "h1", text: @post.title
  end

  test "should get edit" do
    get edit_post_url(@post)
    assert_response :success
    assert_select "h1", text: /Edit Post/
  end

  test "should update post" do
    patch post_url(@post), params: {
      post: {
        title: "Updated Title",
        content: "Updated content here",
        author: "Updated Author",
        category: "Updated Category"
      }
    }

    assert_redirected_to post_url(@post)
    assert_equal "✅ Post was successfully updated.", flash[:notice]
    @post.reload
    assert_equal "Updated Title", @post.title
  end

  test "should destroy post" do
    assert_difference("Post.count", -1) do
      delete post_url(@post)
    end

    assert_redirected_to posts_url
    assert_equal "🗑️ Post was successfully deleted.", flash[:notice]
  end

  test "should not create invalid post" do
    assert_no_difference("Post.count") do
      post posts_url, params: {
        post: {
          title: "Invalid",
          content: "Short",
          author: "",
          category: ""
        }
      }
    end
  end
end
