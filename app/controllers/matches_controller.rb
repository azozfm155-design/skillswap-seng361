class MatchesController < ApplicationController
  before_action :require_centre

  def create
    match = Match.new(params.permit(:offer_id, :request_id))
    flash[:alert] = match.errors.full_messages.to_sentence unless match.save
    redirect_to root_path
  end

  def update
    Match.find(params[:id]).update!(completed_at: Time.current)
    redirect_to root_path
  end
end
