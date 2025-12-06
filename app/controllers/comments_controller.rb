class CommentsController < ApplicationController
    def create 
        type = params[:commentable_type]; 
        puts"req reached to comments! : #{type}" 
        commentable = params[:commentable_type].constantize.find(params[:commentable_id]) 
        @comment = Comment.new 
        @comment.body = params[:body] 
        @comment.commentable = commentable 
        @comment.user_id = 1
        
        if @comment.save
            puts "✅ Comment saved"
        else
            puts "❌ Comment NOT saved: #{@comment.errors.full_messages}"
        end
    end 
end
