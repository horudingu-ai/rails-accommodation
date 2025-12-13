class Room < ApplicationRecord
  belongs_to :user
 has_one_attached :image
  has_many :reservations, dependent: :destroy

  validates :name, :detail, :address, presence: true
  validates :price, numericality: { only_integer: true, greater_than_or_equal_to: 1 }

  # エリア検索（住所に対するあいまい検索: 東京・大阪・京都・札幌）
  scope :by_area, ->(area) {
    return all if area.blank?
    where("address LIKE ?", "%#{sanitize_sql_like(area)}%")
  }

  # フリーワード検索（名前 or detail）
  scope :keyword, ->(q) {
    return all if q.blank?
    where("name LIKE :q OR detail LIKE :q", q: "%#{sanitize_sql_like(q)}%")
  }
  class Room < ApplicationRecord
  belongs_to :user

  validates :name, presence: true
 validates :detail, length: { maximum: 500 }, allow_blank: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }, allow_blank: true
  validates :address, presence: true
end

end
