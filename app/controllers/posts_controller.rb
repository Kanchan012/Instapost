class PostsController < ApplicationController
  before_action :authenticate_user, except: [:index]
  before_action :set_post, only: [:edit, :update, :destroy]

  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      flash[:notice] = "Post created successfully!"
      redirect_to root_path
    else
      flash.now[:alert] = "Error creating post."
      render :new
    end
  end

  def edit
    redirect_to root_path unless @post.user == current_user
  end

  def update
    if @post.user == current_user && @post.update(post_params)
      flash[:notice] = "Post updated!"
      redirect_to root_path
    else
      flash[:alert] = "You cannot update this post."
      render :edit
    end
  end

  def destroy
    if @post.user == current_user
      @post.destroy
      flash[:notice] = "Post deleted!"
    else
      flash[:alert] = "You cannot delete this post."
    end
    redirect_to root_path
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:description, :photo)
  end
end
