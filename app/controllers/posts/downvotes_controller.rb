class Posts::DownvotesController < ApplicationController
  before_action :require_login

  def create
    @post = Post.find(params[:post_id])
    @post.unliked_by current_user

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to posts_path }
    end
  end
end