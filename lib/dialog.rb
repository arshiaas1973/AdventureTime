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
    @height = 350
    @first_time = true
    @window_width = setting["width"]
    @window_height = setting["height"]
    @x = (setting["width"]-@width)/2
    @y = setting["height"]-@height-100

    self.next_step
  end

  def is_next_step?
    (@index < @steps.length())?true:false
  end

  def clickable?
    if @msg && @title
      puts "msg clickable: "+(@msg.clickable?).to_s
      puts "title clickable: "+(@title.clickable?).to_s
      @msg.clickable? && @title.clickable?
    else
      if @first_time
        @first_time = false
        true
      else
        false
      end
    end
  end

  def next_step
    if self.clickable?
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

        color = "msgbox-" + ((@step.include? 'color')?@color[@index]+".jpg":"light.jpg")
        label = "Click-" + ((@step.include? 'color')?@color[@index]+".png":"light.png")
        textcolor = (@step.include? 'text-colors')?@textcolor[@index]:[0,0,0,1]
        message = (@step.include? 'message')?@messages[@index]:""
        titl = "John"

        if @step.include? 'movement'
          @h = Hero.new
          @h.async.movement @movements[@index]
        end
        if @step.include? 'image'
          if @images[@index][5] == "dialog"
            @image = Image.new(
              __dir__[0..-4]+"media/images/"+@images[@index][0],
              x: @x+100, y:@y-@images[@index][3],
              width: @images[@index][1], height: @images[@index][2]
            )
          elsif @images[@index][5] == "window"
            @image = Image.new(
              __dir__[0..-4]+"media/images/"+@images[@index][0],
              x: @window_width-@images[@index][3], y:@window_height-@images[@index][4],
              width: @images[@index][1], height: @images[@index][2]
            )
          end

        end

        @msgbox = Image.new(
          __dir__[0..-4]+"media/images/"+color,
          x: @x, y: @y,
          width: @width, height: @height
        )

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
          clicklabel: true,
          label_img: __dir__[0..-4]+"media/images/"+label,
          label_x: @x+@width-326, label_y: @y+@height-139,
          volume: 30
        )
        @msg.async.draw
        @index+=1
        return true
      else
        return false
      end
    else
      return true
    end

  end

  def msgbox
    @msgbox
  end
end
