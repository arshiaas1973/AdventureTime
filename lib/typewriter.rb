require 'concurrent'
class Typewriter
  include Concurrent::Async

  def initialize(text,x:0,y:0,font: Font.default,style: nil,size: 22,
                 color:nil, volume: 60, clicklabel: false,
                 label_img: nil,
                 label_x: 306, label_y: 119)
    @x = x
    @y = y
    @text = text
    @font = font
    @style = style
    @size = size
    @color = color
    @textes = Array.new
    @song = Music.new __dir__[0..-4]+"media/sounds/typing.wav"
    @song.volume = volume
    @song.loop = true
    @clicklbl = clicklabel
    @label = label_img
    @labelx = label_x
    @labely = label_y
    @clickable = false
  end

  def draw
    index = 0
    @text.each_char { |char|
      t = Time.now
      @textes[index] = Text.new(
        char,
        x: @x+(index*(@size*5/6)), y: @y,
        font: @font,
        style: @style,
        size: @size,
        color: @color
      )
      @song.play
      index += 1
      loop do
        if Time.now - t > 0.1 then break end
      end
    }
    @song.stop
    if @clicklbl
      @textes[index] = Image.new(
        @label,
        x: @labelx, y: @labely
      )
    end
    sleep 0.4
    @clickable = true
  end

  def message
    @textes
  end

  def clickable?
    @clickable
  end

end