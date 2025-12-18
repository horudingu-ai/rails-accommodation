class User < ApplicationRecord
  has_secure_password

  # 基本情報
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true

  # パスワード
  validates :password,
    presence: true,
    on: :create

  validates :password,
    confirmation: true,
    allow_nil: true   # ← 編集時に未入力なら無視

  validates :password_confirmation,
    presence: true,
    if: -> { password.present? }  # ← パスワード入力時のみ必須

  # プロフィールアイコン
  has_one_attached :icon

  # 関連
  has_many :rooms, dependent: :destroy
  has_many :reservations, dependent: :destroy

  # デフォルトアイコン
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
