class Typewriter
  def initialize(text,x:0,y:0,font: Font.default,style: nil,size: 22,color:nil)
    @x = x
    @y = y
    @text = text
    @font = font
    @style = style
    @size = size
    @color = color
    @textes = Array.new
    self.draw
  end

  def draw
    index = 0
    @text.each_char { |char|
      @textes[index] = Text.new(
        char,
        x: @x+(index*(@size/2)), y: @y,
        font: @font,
        style: @style,
        size: @size,
        color: @color
      )
      index += 1
      sleep(2)
    }
  end

  def message
    @textes
  end
end