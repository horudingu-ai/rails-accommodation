module ApplicationHelper
  def logged_in?
    current_user.present?
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  # 画像を使わずイニシャルを表示
  def user_icon_tag(user, size: "30x30")
    initials = user.name[0].upcase
    content_tag(:div, initials, 
      style: "width:#{size.split('x')[0]}px; height:#{size.split('x')[1]}px; " +
             "background-color:#ccc; color:#fff; border-radius:50%; " +
             "display:flex; align-items:center; justify-content:center; font-weight:bold;")
  end
end
