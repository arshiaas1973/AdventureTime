require 'json'

class Dialog
  def initialize(script)

    raw = JSON.parse(File.read(__dir__[0..-4]+"media/scripts/opening.json"))
    setting = JSON.parse(File.read(__dir__[0..-4]+"const/settings.json"))

    @index = 0
    @steps = raw["steps"]
    @messages = raw["messages"]
    @images = raw["images"]
    @movements = raw["movements"]
    @color = raw["color"]
    @textcolor = raw["text-colors"]

    @msgbox = Image.new()

    puts @steps.inspect
    puts @messages.inspect
    puts @images.inspect
    puts @movements.inspect

    self.next_step
  end

  def next_step

  end
end
