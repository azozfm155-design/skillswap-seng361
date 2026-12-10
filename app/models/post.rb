class Post < ApplicationRecord
  belongs_to :user
  validates :kind, inclusion: { in: %w[offer request] }
  validates :skill, presence: true
  validates :details, presence: true
  scope :open_requests, -> { where(kind: "request").where.not(id: Match.select(:request_id)) }
  def matched? = Match.where(offer_id: id).or(Match.where(request_id: id)).exists?
end
