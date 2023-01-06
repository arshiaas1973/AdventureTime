require 'ruby2d'
require './lib/dialog'

$width = 1920
$height = 1080
$full = false
set({
      :title => "Adventure Time!!",
      :background => '#13eb50',
      :width => $width,
      :height => $height,
      :fullscreen => $full
    })

dialog = false

$hero = Sprite.new(
  'media/sprites/hero.png',
  width: 96,
  height: 96,
  x: 10,
  y: 565,
  clip_width: 160,
  time:50,
  rotate:90,
  loop: true
)


dialog = true
$dialog = Dialog.new "opening.json"



on :mouse_down do |event|
    case event.button
    when :left
        if dialog && $dialog.msgbox.contains?(event.x, event.y)
            if !$dialog.next_step
                dialog = false
            end
        end
    end
end

show