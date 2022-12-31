class Background
  def initialize(*items_keep_trackof)
    @objects = items_keep_trackof
  end
  def move(x, y)
    for obj in @objects do
      obj.x += x
      obj.y += y
    end
  end

end
