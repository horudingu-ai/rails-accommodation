class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :check_in, :check_out, :guests, presence: true
  validates :guests, numericality: { only_integer: true, greater_than_or_equal_to: 1 }
  validate :check_in_cannot_be_in_the_past
  validate :check_out_after_check_in

  before_save :calculate_total_and_confirmed_at

  def nights
    (check_out - check_in).to_i
  end

  private

  def check_in_cannot_be_in_the_past
    return if check_in.blank?
    if check_in < Date.current
      errors.add(:check_in, "は本日以降の日付にしてください")
    end
  end

  def check_out_after_check_in
    return if check_in.blank? || check_out.blank?
    if check_out <= check_in
      errors.add(:check_out, "はチェックインより後の日付にしてください")
    end
  end

  def calculate_total_and_confirmed_at
    if room && check_in && check_out && guests
      self.total_price = room.price * nights * guests
      self.confirmed_at ||= Time.current
    end
  end
end