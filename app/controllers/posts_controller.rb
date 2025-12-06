class PostsController < ApplicationController
  def index
  end

  def create
  @post = Post.new(title: params[:post][:title], body: params[:post][:body], user_id: 1)
  
  if @post.save
    redirect_to users_path, notice: "Post created successfully!"
  else
    @users = User.all
    render "users/index"
  end
end


  def new
    @post = Post.new
  end

  def destroy
  end

  def update
  end

  def post_params
    params.require(:posts).permit(:title,:body)
  end
end
