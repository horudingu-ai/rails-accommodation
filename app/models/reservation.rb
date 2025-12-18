class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  # ===== バリデーション =====
  validates :check_in, presence: true
  validates :check_out, presence: true
  validates :guests, presence: true, numericality: { greater_than_or_equal_to: 1 }

  validate :check_in_cannot_be_in_the_past
  validate :check_out_after_check_in

  # ===== 合計金額計算 =====
  before_save :calculate_total_price

  # ===== 宿泊日数 =====
  def nights
    return 0 unless check_in && check_out
    (check_out - check_in).to_i
  end

  private

  # チェックイン日は本日以降（日本時間対応）
  def check_in_cannot_be_in_the_past
    return if check_in.nil?

    if check_in < Date.current
      errors.add(:check_in, "は本日以降の日付を選択してください")
    end
  end

  # チェックアウト日はチェックイン日より後
  def check_out_after_check_in
    return if check_in.nil? || check_out.nil?

    if check_out <= check_in
      errors.add(:check_out, "はチェックイン日より後の日付を選択してください")
    end
  end

  def calculate_total_price
    return unless check_in && check_out && guests && room

    self.total_price = room.price * guests * nights
  end
end
