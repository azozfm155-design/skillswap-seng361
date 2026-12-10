class User < ApplicationRecord
  has_secure_password
  has_many :posts, dependent: :destroy
  normalizes :email, with: ->(e) { e.strip.downcase }
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 8 }, allow_nil: true
end
