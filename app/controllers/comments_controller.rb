# app/controllers/comments_controller.rb
class CommentsController < ApplicationController
  before_action :set_post, only: :create
  before_action :set_comment, only: [ :destroy, :controls ]

  def create
    @comment = @post.comments.new(comment_params.merge(user: current_user))
    if @comment.save
      # Turbo handles broadcast; respond for non-Turbo fallback too
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to post_path(@post), notice: "Comment posted." }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace(dom_id(@post, :comment_form), partial: "comments/form", locals: { post: @post, comment: @comment }) }
        format.html { redirect_to post_path(@post), alert: "Comment failed." }
      end
    end
  end

  def destroy
    authorize_comment!(@comment)
    @comment.destroy
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to post_path(@comment.post), notice: "Comment deleted." }
    end
  end

# Renders ONLY the action buttons for this viewer
def controls
  @comment = Comment.find(params[:id])
  @allowed = current_user && (current_user.admin? || @comment.user_id == current_user.id)
  render :controls # renders controls.html.erb
end

  private

  def set_post
    @post = Post.friendly.find(params[:post_id])
  end

  def set_comment
    @comment = Comment.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:body)
  end

  def authorize_comment!(comment, soft: false)
    allowed = current_user && (current_user.admin? || comment.user_id == current_user.id)
    return if allowed
    return head :ok if soft # for controls action: render nothing if not allowed
    head :forbidden
  end
end
