class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      redirect_to rooms_path, notice: "登録成功！ログインしました"
    else
      render :new
    end
  end

  def login_form
    # ログインフォームを表示
  end

  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to rooms_path, notice: "ログイン成功！"
    else
      flash.now[:alert] = "メールアドレスかパスワードが間違っています"
      render :login_form
    end
  end

  def logout
    session[:user_id] = nil
    redirect_to login_path, notice: "ログアウトしました"
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end
