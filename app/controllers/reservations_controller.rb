class ReservationsController < ApplicationController
  before_action :require_login
  before_action :set_room, only: [:new, :create]
  before_action :set_reservation, only: [:show]

  # ===== 予約一覧 =====
  def index
    @reservations = current_user.reservations
                                 .includes(:room)
                                 .order(created_at: :desc)
  end

  # ===== 予約フォーム =====
  def new
    @reservation = @room.reservations.new
  end

  # ===== 予約作成 =====
 def create
  @reservation = @room.reservations.new(reservation_params)
  @reservation.user = current_user
  @reservation.confirmed_at = Time.current

  if @reservation.save
    redirect_to reservations_path, notice: "予約が完了しました"
  else
    render :new, status: :unprocessable_entity
  end
end


  # ===== 予約詳細（確認ページ） =====
  def show
  end

  private

  def set_room
    @room = Room.find(params[:room_id])
  end

  def set_reservation
    @reservation = current_user.reservations.find(params[:id])
  end

  def reservation_params
    params.require(:reservation).permit(:check_in, :check_out, :guests)
  end
end
