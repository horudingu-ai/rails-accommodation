class UsersController < ApplicationController
  before_action :require_login, only: [:show, :edit, :update]

  # 新規登録フォーム
  def new
    @user = User.new
  end

  # ユーザー登録処理
  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      redirect_to rooms_path, notice: "登録成功！ログインしました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # ログインフォーム
  def login_form
  end

  # ログイン処理
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to rooms_path, notice: "ログイン成功！"
    else
      flash.now[:alert] = "メールアドレスかパスワードが間違っています"
      render :login_form, status: :unprocessable_entity
    end
  end

 
def logout
  reset_session           # または session[:user_id] = nil
  redirect_to root_path, notice: "ログアウトしました"
end


  # プロフィール表示
  def show
    @user = User.find(params[:id])
  end

  # プロフィール編集フォーム
  def edit
    @user = current_user
  end

  # プロフィール更新処理
  def update
    @user = current_user
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "プロフィールを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

 def user_params
  params.require(:user).permit(:name, :email, :icon)
end


  # ログインしていない場合はログイン画面にリダイレクト
  def require_login
    unless logged_in?
      redirect_to login_path, alert: "ログインしてください"
    end
  end
def user_params
  params.require(:user).permit(:name, :email, :icon)
end

  # ヘルパーで current_user を取得する場合は application_controller.rb に定義済み想定
end
