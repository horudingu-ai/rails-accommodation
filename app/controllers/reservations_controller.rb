class ReservationsController < ApplicationController
  before_action :require_login
  before_action :set_room, only: [:new, :create]

  def index
    # 自分が予約した施設の一覧
    @reservations = current_user.reservations.includes(:room).order(created_at: :desc)
  end

  def new
    @reservation = @room.reservations.new
  end

  def create
    @reservation = current_user.reservations.new(reservation_params)
    @reservation.room = @room
    if @reservation.save
      redirect_to reservations_path, notice: '予約が完了しました'
    else
      render :new
    end
  end

  private

  def set_room
    @room = Room.find(params[:room_id])
  end

  def reservation_params
    params.require(:reservation).permit(:check_in, :check_out, :guests)
  end
end
