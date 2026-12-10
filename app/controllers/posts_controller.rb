class PostsController < ApplicationController
  def index
    @posts = current_user.centre? ? Post.includes(:user) : current_user.posts
    @matches = Match.includes(offer: :user, request: :user).order(:created_at).to_a
    @matches.select! { |m| [ m.offer.user_id, m.request.user_id ].include?(current_user.id) } unless current_user.centre?
    @offers = Post.where(kind: "offer").includes(:user)
    @requests = Post.open_requests.includes(:user)
  end

  def create
    post = current_user.posts.new(params.permit(:kind, :skill, :details))
    flash[:alert] = post.errors.full_messages.to_sentence unless post.save
    redirect_to root_path
  end

  def destroy
    post = current_user.posts.find(params[:id])
    if post.matched?
      flash[:alert] = "A matched post cannot be deleted"
    else
      post.destroy
    end
    redirect_to root_path
  end
end
