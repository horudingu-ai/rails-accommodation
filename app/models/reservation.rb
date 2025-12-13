# app/models/reservation.rb
class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  # バリデーション
  validates :check_in, presence: true
  validates :check_out, presence: true
  validates :guests, presence: true, numericality: { greater_than_or_equal_to: 1 }
  validate  :check_in_cannot_be_in_the_past
  validate  :check_out_after_check_in

  before_save :calculate_total_price

  private

  def check_in_cannot_be_in_the_past
    if check_in.present? && check_in < Date.today
      errors.add(:check_in, "は本日以降の日付を選択してください")
    end
  end

  def check_out_after_check_in
    if check_in.present? && check_out.present? && check_out <= check_in
      errors.add(:check_out, "はチェックイン日より後の日付を選択してください")
    end
  end

  def calculate_total_price
    if check_in && check_out && guests
      nights = (check_out - check_in).to_i
      self.total_price = room.price * guests * nights
    end
  end
end
