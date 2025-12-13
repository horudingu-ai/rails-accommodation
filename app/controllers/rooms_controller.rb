class RoomsController < ApplicationController
  before_action :require_login, only: [:index, :new, :show, :create]

  def index
    @rooms = current_user.rooms.order(created_at: :desc)
  end

  def show
    @room = Room.find(params[:id])
  end

  def new
    @room = current_user.rooms.new
  end

  def create
    @room = current_user.rooms.new(room_params)
    if @room.save
      redirect_to @room, notice: "施設を作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def search
    @rooms = Room.all

    if params[:area].present?
      @rooms = @rooms.where("address LIKE ?", "%#{params[:area]}%")
    end

    if params[:keyword].present?
      keyword = "%#{params[:keyword]}%"
      @rooms = @rooms.where("name LIKE ? OR detail LIKE ?", keyword, keyword)
    end

    @total_count = @rooms.count
  end

  private

  def room_params
    params.require(:room).permit(:name, :detail, :price, :address, :image)
  end
end
