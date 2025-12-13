class User < ApplicationRecord
  has_one_attached :icon 
  has_secure_password

  validates :email, presence: true, uniqueness: true

  has_many :rooms, dependent: :destroy
  has_many :reservations, dependent: :destroy
end
