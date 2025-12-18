class RoomsController < ApplicationController
  # 新規作成と登録のみログイン必須
  before_action :require_login, only: [:new, :create]

  # 全ての部屋を表示（全員公開）
  def index
    @rooms = Room.all.order(created_at: :desc)
  end

  # 検索
  def search
    @rooms = Room.all

    # エリア検索（住所）
    if params[:area].present?
      @rooms = @rooms.where("address LIKE ?", "%#{params[:area]}%")
    end

    # フリーワード検索（施設名・詳細）
    if params[:keyword].present?
      keyword = "%#{params[:keyword]}%"
      @rooms = @rooms.where(
        "name LIKE ? OR detail LIKE ?",
        keyword,
        keyword
      )
    end

    @rooms_count = @rooms.count
  end

  # 詳細ページ
  def show
    @room = Room.find(params[:id])
  end

  # 新規作成フォーム
  def new
    @room = current_user.rooms.new
  end

  # 作成処理
  def create
    @room = current_user.rooms.new(room_params)
    if @room.save
      redirect_to @room, notice: "施設を作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def room_params
    params.require(:room).permit(:name, :detail, :price, :address, :image)
  end
end
