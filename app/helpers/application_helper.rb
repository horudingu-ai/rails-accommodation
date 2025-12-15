module ApplicationHelper
  def user_icon_tag(user, size: 30, class_name: "")
    if user.icon.attached?
      image_tag(
        user.icon.variant(resize_to_fill: [size, size]).processed,
        class: class_name
      )
    else
      image_tag(
        "default_icon.png",
        width: size,
        height: size,
        class: class_name
      )
    end
  end
end
