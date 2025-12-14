class SessionsController < ApplicationController
  def new
  end

  def create
    email = params[:session][:email]
    password = params[:session][:password]

    user = User.find_by(email: email)

    if user&.authenticate(password)
      session[:user_id] = user.id
      redirect_to root_path, notice: "ログインしました"
    else
      flash.now[:alert] = "メールアドレスまたはパスワードが違います"
      render :new, status: :unprocessable_entity
    end
  end

  
  def destroy
    # セッションからユーザーIDを削除
    session[:user_id] = nil
    # ログアウト後はトップページ（例：/rooms）へリダイレクト
    redirect_to rooms_path, notice: "ログアウトしました"
  end
end
