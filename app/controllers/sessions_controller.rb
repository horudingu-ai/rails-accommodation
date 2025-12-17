class SessionsController < ApplicationController
  def create
  email = params[:session][:email]
  password = params[:session][:password]

  user = User.find_by(email: email)

  if user&.authenticate(password)
    session[:user_id] = user.id
    redirect_to rooms_path, notice: "ログインしました"
  else
    flash.now[:alert] = "メールアドレスまたはパスワードが違います"
    render :new, status: :unprocessable_entity
  end
end
