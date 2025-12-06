class UsersController < ApplicationController
  def index
     @users = User.all
     @posts = Post.all
  end

  def new
    @users=User.new
    
  end

  def create
    @user = User.create(user_params)
    puts @user
  end

  def destroy
  end

  def update
  end

  def user_params
    params.require(:user).permit(:name,:email,:role,:password_digest)
  end
end
