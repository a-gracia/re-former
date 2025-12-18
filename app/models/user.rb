class User < ApplicationRecord
  validates :username, length: { in: 6..16 }, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true, length: { in: 10..50 }
end
