class PostsController < ApplicationController
  def index
    posts = Post.includes(:user) # no N+1 for post.user
    posts = posts.with_status(params[:status]) if params[:status].present? rescue posts
    posts = posts.by_author(params[:author_id]) if params[:author_id].present?
    posts = posts.search(params[:q]) if params[:q].present?
    @posts = posts.recent

    # selected post default to first post of current list (preload comments/users for detail)
    @selected_post = if params[:post_id].present?
                       Post.includes(:user, comments: :user).find_by(id: params[:post_id])
                     else
                       @posts.includes(comments: :user).first
                     end
  end

  def show
    @post = Post.includes(:user, comments: :user).find(params[:id])
  end
end
