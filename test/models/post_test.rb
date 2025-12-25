require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "status enum maps integers to strings" do
    post = Post.new(title: "T", body: "B", user: users(:one))
    assert_equal "draft", post.status
    post.status = :published
    assert post.published?
  end
end