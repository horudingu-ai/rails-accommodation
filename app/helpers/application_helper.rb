module ApplicationHelper
  def user_icon_tag(user, size: 30, class_name: "")
    if user&.persisted? && user.icon.attached?
      image_tag user.icon.variant(resize_to_fill: [size, size]),
                class: class_name
    else
      image_tag "default_user.png",
                size: "#{size}x#{size}",
                class: class_name
    end
  rescue Errno::ENOENT, ArgumentError
    image_tag "default_user.png",
              size: "#{size}x#{size}",
              class: class_name
  end
end
