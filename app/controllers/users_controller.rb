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
  # すでにログインしていたら施設一覧ページへリダイレクト
  redirect_to rooms_path if logged_in?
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

  # ログアウト
  def logout
  reset_session
  # ログアウト後はログインページではなく施設一覧ページへ
  redirect_to rooms_path, notice: "ログアウトしました"
end


  # プロフィール表示
  def show
    @user = User.find(params[:id])
  end

  # プロフィール編集フォーム
  def edit
  @user = current_user
end

def update
  @user = current_user
  Rails.logger.debug "params[:user] = #{params[:user].inspect}"

  if @user.update(user_params)
    Rails.logger.debug "icon attached? => #{@user.icon.attached?}"
    redirect_to rooms_path, notice: "プロフィールを更新しました"
  else
    Rails.logger.debug @user.errors.full_messages
    render :edit, status: :unprocessable_entity
  end
end

# アカウントページ
def account
  @user = current_user
end



  private


def user_params
  params.require(:user).permit(
    :name,
    :email,
    :password,
    :password_confirmation,
    :icon,
    :introduction
  )
end

  

  # ログイン必須
  def require_login
    redirect_to login_path, alert: "ログインしてください" unless logged_in?
  end
end

