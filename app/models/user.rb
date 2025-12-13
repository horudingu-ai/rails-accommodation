class User < ApplicationRecord
  # パスワード認証
  has_secure_password

  # プロフィールアイコン
  has_one_attached :icon 

  # バリデーション
  validates :email, presence: true, uniqueness: true

  # 関連付け
  has_many :rooms, dependent: :destroy
  has_many :reservations, dependent: :destroy
end
