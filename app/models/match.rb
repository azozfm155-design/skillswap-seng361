class Match < ApplicationRecord
  belongs_to :offer, class_name: "Post"
  belongs_to :request, class_name: "Post"
  validates :request_id, uniqueness: true
  validate :valid_pair

  private

  def valid_pair
    return unless offer && request
    errors.add(:base, "Choose an offer and a request") unless offer.kind == "offer" && request.kind == "request"
    errors.add(:base, "A student cannot teach themselves") if offer.user_id == request.user_id
  end
end
