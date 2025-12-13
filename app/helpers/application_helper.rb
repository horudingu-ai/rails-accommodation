module ApplicationHelper
  def user_icon_tag(user, size: 30)
    image =
      if user.icon.attached?
        user.icon
      else
        "default_user.png"
      end

    image_tag(
      image,
      style: <<~CSS
        width: #{size}px;
        height: #{size}px;
        object-fit: cover;
        border-radius: 50%;
        border: 1px solid #ccc;
      CSS
    )
  end
end
