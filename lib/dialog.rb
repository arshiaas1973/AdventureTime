require 'json'
require './lib/typewriter'
require './lib/mccontrol'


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

  def is_next_step?
    (@index < @steps.length())?true:false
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
    if @image
      @image.remove
    end
    if @msgbox
      @msgbox.remove
    end


    if self.is_next_step?
      @step = @steps[@index]

      color = "msgbox-" + ((@step.include? 'color')?@color[@index]:"light.jpg")
      textcolor = (@step.include? 'text-colors')?@textcolor[@index]:[0,0,0,1]
      message = (@step.include? 'message')?@messages[@index]:""
      titl = "John"

      if @step.include? 'movement'
        @h = Hero.new
        @h.async.movement @movements[@index]
      end
      if @step.include? 'image'
        @image = Image.new(
          __dir__[0..-4]+"media/images/"+@images[@index][0],
          x: @x+100, y:@y-@images[@index][3],
          width: @images[@index][1], height: @images[@index][2]
        )
      end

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
                              color:textcolor,
                              volume: 0)
      @title.async.draw

      @msg = Typewriter.new(
        message,
        x: @x+42, y: @y+108,
        font:  __dir__[0..-4]+"media/font/joystix monospace.ttf",
        size: 22,
        color: textcolor,
        volume: 30
      )
      @msg.async.draw
      @index+=1
      return true
    else
      return false
    end
  end

  def msgbox
    @msgbox
  end
end
