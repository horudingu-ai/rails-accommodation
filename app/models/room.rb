class Room < ApplicationRecord
  belongs_to :user
  has_one_attached :image
  has_many :reservations, dependent: :destroy

  

  # ===== バリデーション =====
  validates :name, presence: true
  validates :detail, presence: true, length: { maximum: 500 }
  validates :address, presence: true
  validates :price, numericality: { only_integer: true, greater_than_or_equal_to: 1 }

  # ===== 検索スコープ =====
  scope :by_area, ->(area) {
    return all if area.blank?
    where("address LIKE ?", "%#{sanitize_sql_like(area)}%")
  }

  scope :keyword, ->(q) {
    return all if q.blank?
    where("name LIKE :q OR detail LIKE :q", q: "%#{sanitize_sql_like(q)}%")
  }

  # ===== デフォルト画像自動設定 =====
  after_commit :attach_default_image, on: :create

  private

  def attach_default_image
    return if image.attached?

    image.attach(
      io: File.open(Rails.root.join("app/assets/images/default_room.png")),
      filename: "default_room.png",
      content_type: "image/png"
    )
  end
end

