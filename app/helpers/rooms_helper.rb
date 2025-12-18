module RoomsHelper
  def room_image(room, width: 100, height: 100)
    if room.image.attached?
      image_tag room.image.variant(resize_to_fill: [width, height])
    else
      image_tag "default_room.png", width: width, height: height, style: "object-fit:cover;"
    end
  end
end
