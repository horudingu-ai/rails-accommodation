class User < ApplicationRecord
  # パスワード認証
  has_secure_password
validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 6 }, confirmation: true
  validates :password_confirmation, presence: true

  # プロフィールアイコン
  has_one_attached :icon

  # バリデーション
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true

  # 関連付け
  has_many :rooms, dependent: :destroy
  has_many :reservations, dependent: :destroy

  # デフォルトアイコン設定
  after_commit :attach_default_icon, on: :create

  private

  def attach_default_icon
    return if icon.attached?

    icon.attach(
      io: File.open(Rails.root.join("app/assets/images/default_user.png")),
      filename: "default_user.png",
      content_type: "image/png"
    )
  end
end
