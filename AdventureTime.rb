require 'ruby2d'
require './lib/background'

# Variables that are gonna be controled by game settings
$width = 1920
$height = 1080
$full = false

delta_time_x = 0
delta_time_y = 0
back_delta_time_x = 0
back_delta_time_y = 0
action = 'idle'
time = 0
speed = 3
moved_x = 0
moved_y = 0

set({
      :title => "Adventure Time!!",
      :background => '#13eb50',
      :width => $width,
      :height => $height,
      :fullscreen => $full
    })

$back = Image.new(
  'media/images/Back0 copy.jpg',
  x: 0, y:1488,
  width: 6000, height: 4000
)

$hero = Sprite.new(
  'media/sprites/hero.png',
  width: 96,
  height: 96,
  x: 320,
  y: 1900,
  clip_width: 160,
  time:50,
  loop: true
)

$background = [
  Image.new('media/images/TreeTop.png', x: 0, y: 0,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 180,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 360,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 540,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 720,height: 200, width: 200),
]

for obj in $background do
  obj
end


fps = Text.new(
  'FPS 60',
  x: 10, y:10,
  font: 'media/font/ARCADECLASSIC.TTF',
  size: 20,
  color: 'white'
)






on :key_down do |event|
  case event.key
    when 'left'
      $hero.rotate = -90
      $hero.play flip: :horizontal
      action = 'left'
    when 'right'
      $hero.rotate = 90
      $hero.play
      action = 'right'
    when 'down'
      $hero.rotate = 0
      $hero.play flip: :vertical
      action = 'down'
    when 'up'
      $hero.rotate = 0
      $hero.play
      action = 'up'
    when 'a'
      $hero.rotate = -90
      $hero.play flip: :horizontal
      action = 'left'
    when 'd'
      $hero.rotate = 90
      $hero.play
      action = 'right'
    when 's'
      $hero.rotate = 0
      $hero.play flip: :vertical
      action = 'down'
    when 'w'
      $hero.rotate = 0
      $hero.play
      action = 'up'
  end
end
on :key_up do |event|
  action = 'idle'
  delta_time_x = 0
  delta_time_y = 0
  back_delta_time_x = 0
  back_delta_time_y = 0
  $hero.stop
end
on :key_held do |event|
  case action
    when 'up'
      if $hero.y > 0
        delta_time_y = -1
      else
        delta_time_x = 0
        if moved_y>0
          delta_time_y = 0
          back_delta_time_y = 1
        else
          delta_time_y = 0
          back_delta_time_y = 0
        end
      end
    when 'down'
      if $hero.y < (Window.height-$hero.height)
        delta_time_y = 1
      else
        delta_time_x = 0
        if moved_y < ($back.height-Window.height)
          delta_time_y = 0
          back_delta_time_y = -1
        else
          delta_time_y = 0
          back_delta_time_y = 0
        end

      end
    when 'left'
      if $hero.x > 0
        delta_time_x = -1
      else
        delta_time_y = 0
        if moved_x > 0
          delta_time_x = 0
          back_delta_time_x = 1
        else
          delta_time_x = 0
          back_delta_time_x = 0
        end
      end
    when 'right'
      if $hero.x < (Window.width-$hero.width)
        delta_time_x = 1
      else
        delta_time_y = 0
        if moved_x < ($back.width-Window.width)
          delta_time_x = 0
          back_delta_time_x = -1
        else
          delta_time_x = 0
          back_delta_time_x = 0
        end
      end
  end
  if delta_time_x != 0 && delta_time_y != 0
    if $hero.rotate == 90 || $hero.rotate == -90
      $hero.x += delta_time_x*speed
      puts $hero.rotate
    else
      $hero.y += delta_time_y*speed
      puts $hero.rotate
    end
  else
    $hero.x += delta_time_x*speed
    $hero.y += delta_time_y*speed
    puts $hero.rotate
  end
  for obj in $background do
    obj.x += back_delta_time_x*speed
    obj.y += back_delta_time_y*speed
  end
  moved_x += -back_delta_time_x*speed
  moved_y += -back_delta_time_y*speed
  $back.x += back_delta_time_x*speed
  $back.y += back_delta_time_y*speed
end

update do
  gfps = get :fps
  fps.text = "FPS "+gfps.round.to_s
end

show
