require 'json'
require './lib/typewriter'

class Dialog
  def initialize(script)

    raw = JSON.parse(File.read(__dir__[0..-4]+"media/scripts/"+script))
    setting = JSON.parse(File.read(__dir__[0..-4]+"const/settings.json"))

    @index = 0
    @steps = raw["steps"]
    @messages = raw["messages"]
    @images = raw["images"]
    @movements = raw["movements"]
    @color = raw["colors"]
    @textcolor = raw["text-colors"]
    @width = setting["width"]*1280/1920
    @height = 450
    @x = (setting["width"]-@width)/2
    @y = setting["height"]-@height


    puts @steps.inspect
    puts @messages.inspect
    puts @color.inspect
    puts @images.inspect
    puts @movements.inspect

    self.next_step
  end

  def next_step
    if @title
      @title.message.each do |i|
        i.remove
      end
    end
    if @msg
      @msg.message.each do |i|
        i.remove
      end
    end


    @step = @steps[@index]

    color = "msgbox-" + ((@step.include? 'color')?@color[@index]:"light.jpg")
    textcolor = (@step.include? 'text-colors')?@textcolor[@index]:[0,0,0,1]
    message = (@step.include? 'message')?@messages[@index]:""
    titl = "John"

    @msgbox = Image.new(
      __dir__[0..-4]+"media/images/"+color,
      x: @x, y: @y,
      width: @width, height: @height
    )

    # @title = Text.new(
    #   titl,
    #   x: @x+100, y: @y+(40-25),
    #   font:  __dir__[0..-4]+"media/font/joystix monospace.ttf",
    #   size: 40,
    #   # style: 'bold',
    #   color: textcolor
    # )

    @title = Typewriter.new(titl,x: @x+100,y: @y+(40-25),
                   font: __dir__[0..-4]+"media/font/joystix monospace.ttf",
                   size: 40,
                   color:textcolor)

    @msg = Typewriter.new(
      message,
      x: @x+42, y: @y+108,
      font:  __dir__[0..-4]+"media/font/joystix monospace.ttf",
      size: 22,
      color: textcolor
    )

    if @step.include? 'movement'

    end
    if @step.include? 'image'

    end
  end
end
