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
moved_y = 1480

set({
      :title => "Adventure Time!!",
      :background => '#13eb50',
      :width => $width,
      :height => $height,
      :fullscreen => $full
    })

$back = Image.new(
  'media/images/Back0.jpg',
  x: 0, y:-1488,
  width: 6000, height: 4000
)

$hero = Sprite.new(
  'media/sprites/hero.png',
  width: 96,
  height: 96,
  x: 10,
  y: 492,
  clip_width: 160,
  time:50,
  rotate:90,
  loop: true
)

$hero_hitbox = [
  Square.new(x: $hero.x+($hero.width/2)-(31*0.3), y: $hero.y+0, size: 34*0.6, color: [1,0,1,0.7]),
  Square.new(x: $hero.x+($hero.width/2)-(31*0.3), y: $hero.y+32*0.6, size: 34*0.6, color: [1,0,1,0.7]),
  Square.new(x: $hero.x+($hero.width/2)-(31*0.3), y: $hero.y+32*1.2, size: 34*0.6, color: [1,0,1,0.7]),
  Square.new(x: $hero.x+($hero.width/2)-(31*0.3), y: $hero.y+32*1.8, size: 35.5*0.6, color: [1,0,1,0.7]),
  Square.new(x: $hero.x+($hero.width/2)-(32*0.3), y: $hero.y+32*1.8+6.5, size: 39*0.6, color: [1,0,1,0.7]),
  Square.new(x: $hero.x+($hero.width/2)-(60*0.3+10), y: $hero.y+32*1.2-17, size: 44*0.6, color: [1,0,1,0.7]),
  Square.new(x: $hero.x+($hero.width/2)-(60*0.3+10), y: $hero.y+32*1.2+10, size: 43*0.6, color: [1,0,1,0.7]),
  Square.new(x: $hero.x+($hero.width/2)+4, y: $hero.y+32*1.2-12, size: 40*0.6, color: [1,0,1,0.7]),
  Square.new(x: $hero.x+($hero.width/2)+4, y: $hero.y+32*1.2+1, size: 40*0.6, color: [1,0,1,0.7])
]

$background = [
  Image.new('media/images/TreeTop.png', x: 0, y: -1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 180-1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 360-1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 540-1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 720-1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 900-1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 1080-1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 1260-1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 1440-1480,height: 200, width: 200),
  Image.new('media/images/TreeTop.png', x: 0, y: 140,height: 200, width: 200),
]

$collision_rect = [
  Square.new(x: 14, y: 379, size: 43, color: [1,0,1,0.6]),
  Square.new(x: 84, y: 379, size: 45, color: [1,0,1,0.6])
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
  collid = false
  hitbox_x = [3,(3+32*0.6),(3+32*1.2),(3+32*1.8),(3+32*1.8+3),(3+32*1.2-20),(3+32*1.2),(3+32*1.2-16),(3+32*1.2-3)]
  hitbox_y = [37,37,37,37,35,15,14,52,52]
  if $hero.rotate == 90 || $hero.rotate == -90
    hitbox_x[0] = ($hero.width/2)-(31*0.3)
    hitbox_y[0] = 0
    hitbox_x[1] = ($hero.width/2)-(31*0.3)
    hitbox_y[1] = 32*0.6
    hitbox_x[2] = ($hero.width/2)-(31*0.3)
    hitbox_y[2] = 32*1.2
    hitbox_x[3] = ($hero.width/2)-(31*0.3)
    hitbox_y[3] = 32*1.8
    hitbox_x[4] = ($hero.width/2)-(32*0.3)
    hitbox_y[4] = 32*1.8+6.5
    hitbox_x[5] = ($hero.width/2)-(60*0.3+10)
    hitbox_y[5] = 32*1.2-17
    hitbox_x[6] = ($hero.width/2)-(60*0.3+10)
    hitbox_y[6] = 32*1.2+10
    hitbox_x[7] = ($hero.width/2)+4
    hitbox_y[7] = 32*1.2-12
    hitbox_x[8] = ($hero.width/2)+4
    hitbox_y[8] = 32*1.2+1
  end


  if delta_time_x != 0 && delta_time_y != 0
    if $hero.rotate == 90 || $hero.rotate == -90
      $hero.x += delta_time_x*speed
      $hero_hitbox[0].x = $hero.x+hitbox_x[0]
      $hero_hitbox[0].y = $hero.y+hitbox_y[0]
      $hero_hitbox[1].x = $hero.x+hitbox_x[1]
      $hero_hitbox[1].y = $hero.y+hitbox_y[1]
      $hero_hitbox[2].x = $hero.x+hitbox_x[2]
      $hero_hitbox[2].y = $hero.y+hitbox_y[2]
      $hero_hitbox[3].x = $hero.x+hitbox_x[3]
      $hero_hitbox[3].y = $hero.y+hitbox_y[3]
      $hero_hitbox[4].x = $hero.x+hitbox_x[4]
      $hero_hitbox[4].y = $hero.y+hitbox_y[4]
      $hero_hitbox[5].x = $hero.x+hitbox_x[5]
      $hero_hitbox[5].y = $hero.y+hitbox_y[5]
      $hero_hitbox[6].x = $hero.x+hitbox_x[6]
      $hero_hitbox[6].y = $hero.y+hitbox_y[6]
      $hero_hitbox[7].x = $hero.x+hitbox_x[7]
      $hero_hitbox[7].y = $hero.y+hitbox_y[7]
      $hero_hitbox[8].x = $hero.x+hitbox_x[8]
      $hero_hitbox[8].y = $hero.y+hitbox_y[8]

      for box in $collision_rect
        if $hero_hitbox.any? {|hitbx| hitbx.contains?( box.x.to_i, box.y.to_i)}
          $hero.x -= delta_time_x*speed
          $hero_hitbox[0].x = $hero.x+hitbox_x[0]
          $hero_hitbox[0].y = $hero.y+hitbox_y[0]
          $hero_hitbox[1].x = $hero.x+hitbox_x[1]
          $hero_hitbox[1].y = $hero.y+hitbox_y[1]
          $hero_hitbox[2].x = $hero.x+hitbox_x[2]
          $hero_hitbox[2].y = $hero.y+hitbox_y[2]
          $hero_hitbox[3].x = $hero.x+hitbox_x[3]
          $hero_hitbox[3].y = $hero.y+hitbox_y[3]
          $hero_hitbox[4].x = $hero.x+hitbox_x[4]
          $hero_hitbox[4].y = $hero.y+hitbox_y[4]
          $hero_hitbox[5].x = $hero.x+hitbox_x[5]
          $hero_hitbox[5].y = $hero.y+hitbox_y[5]
          $hero_hitbox[6].x = $hero.x+hitbox_x[6]
          $hero_hitbox[6].y = $hero.y+hitbox_y[6]
          $hero_hitbox[7].x = $hero.x+hitbox_x[7]
          $hero_hitbox[7].y = $hero.y+hitbox_y[7]
          $hero_hitbox[8].x = $hero.x+hitbox_x[8]
          $hero_hitbox[8].y = $hero.y+hitbox_y[8]
          collid = true
          break
        end
      end

    else
      $hero.y += delta_time_y*speed
      $hero_hitbox[0].x = $hero.x+hitbox_x[0]
      $hero_hitbox[0].y = $hero.y+hitbox_y[0]
      $hero_hitbox[1].x = $hero.x+hitbox_x[1]
      $hero_hitbox[1].y = $hero.y+hitbox_y[1]
      $hero_hitbox[2].x = $hero.x+hitbox_x[2]
      $hero_hitbox[2].y = $hero.y+hitbox_y[2]
      $hero_hitbox[3].x = $hero.x+hitbox_x[3]
      $hero_hitbox[3].y = $hero.y+hitbox_y[3]
      $hero_hitbox[4].x = $hero.x+hitbox_x[4]
      $hero_hitbox[4].y = $hero.y+hitbox_y[4]
      $hero_hitbox[5].x = $hero.x+hitbox_x[5]
      $hero_hitbox[5].y = $hero.y+hitbox_y[5]
      $hero_hitbox[6].x = $hero.x+hitbox_x[6]
      $hero_hitbox[6].y = $hero.y+hitbox_y[6]
      $hero_hitbox[7].x = $hero.x+hitbox_x[7]
      $hero_hitbox[7].y = $hero.y+hitbox_y[7]
      $hero_hitbox[8].x = $hero.x+hitbox_x[8]
      $hero_hitbox[8].y = $hero.y+hitbox_y[8]
      for box in $collision_rect
        if $hero_hitbox.any? {|hitbx| hitbx.contains?( box.x.to_i, box.y.to_i)}
          $hero.y -= delta_time_y*speed
          $hero_hitbox[0].x = $hero.x+hitbox_x[0]
          $hero_hitbox[0].y = $hero.y+hitbox_y[0]
          $hero_hitbox[1].x = $hero.x+hitbox_x[1]
          $hero_hitbox[1].y = $hero.y+hitbox_y[1]
          $hero_hitbox[2].x = $hero.x+hitbox_x[2]
          $hero_hitbox[2].y = $hero.y+hitbox_y[2]
          $hero_hitbox[3].x = $hero.x+hitbox_x[3]
          $hero_hitbox[3].y = $hero.y+hitbox_y[3]
          $hero_hitbox[4].x = $hero.x+hitbox_x[4]
          $hero_hitbox[4].y = $hero.y+hitbox_y[4]
          $hero_hitbox[5].x = $hero.x+hitbox_x[5]
          $hero_hitbox[5].y = $hero.y+hitbox_y[5]
          $hero_hitbox[6].x = $hero.x+hitbox_x[6]
          $hero_hitbox[6].y = $hero.y+hitbox_y[6]
          $hero_hitbox[7].x = $hero.x+hitbox_x[7]
          $hero_hitbox[7].y = $hero.y+hitbox_y[7]
          $hero_hitbox[8].x = $hero.x+hitbox_x[8]
          $hero_hitbox[8].y = $hero.y+hitbox_y[8]
          collid = true
          break
        end
      end

    end
  else
    $hero.x += delta_time_x*speed
    $hero.y += delta_time_y*speed

    $hero_hitbox[0].x = $hero.x+hitbox_x[0]
    $hero_hitbox[0].y = $hero.y+hitbox_y[0]
    $hero_hitbox[1].x = $hero.x+hitbox_x[1]
    $hero_hitbox[1].y = $hero.y+hitbox_y[1]
    $hero_hitbox[2].x = $hero.x+hitbox_x[2]
    $hero_hitbox[2].y = $hero.y+hitbox_y[2]
    $hero_hitbox[3].x = $hero.x+hitbox_x[3]
    $hero_hitbox[3].y = $hero.y+hitbox_y[3]
    $hero_hitbox[4].x = $hero.x+hitbox_x[4]
    $hero_hitbox[4].y = $hero.y+hitbox_y[4]
    $hero_hitbox[5].x = $hero.x+hitbox_x[5]
    $hero_hitbox[5].y = $hero.y+hitbox_y[5]
    $hero_hitbox[6].x = $hero.x+hitbox_x[6]
    $hero_hitbox[6].y = $hero.y+hitbox_y[6]
    $hero_hitbox[7].x = $hero.x+hitbox_x[7]
    $hero_hitbox[7].y = $hero.y+hitbox_y[7]
    $hero_hitbox[8].x = $hero.x+hitbox_x[8]
    $hero_hitbox[8].y = $hero.y+hitbox_y[8]

    for box in $collision_rect
      if $hero_hitbox.any? {|hitbx| hitbx.contains?( box.x.to_i, box.y.to_i)}
        $hero.x -= delta_time_x*speed
        $hero.y -= delta_time_y*speed
        $hero_hitbox[0].x = $hero.x+hitbox_x[0]
        $hero_hitbox[0].y = $hero.y+hitbox_y[0]
        $hero_hitbox[1].x = $hero.x+hitbox_x[1]
        $hero_hitbox[1].y = $hero.y+hitbox_y[1]
        $hero_hitbox[2].x = $hero.x+hitbox_x[2]
        $hero_hitbox[2].y = $hero.y+hitbox_y[2]
        $hero_hitbox[3].x = $hero.x+hitbox_x[3]
        $hero_hitbox[3].y = $hero.y+hitbox_y[3]
        $hero_hitbox[4].x = $hero.x+hitbox_x[4]
        $hero_hitbox[4].y = $hero.y+hitbox_y[4]
        $hero_hitbox[5].x = $hero.x+hitbox_x[5]
        $hero_hitbox[5].y = $hero.y+hitbox_y[5]
        $hero_hitbox[6].x = $hero.x+hitbox_x[6]
        $hero_hitbox[6].y = $hero.y+hitbox_y[6]
        $hero_hitbox[7].x = $hero.x+hitbox_x[7]
        $hero_hitbox[7].y = $hero.y+hitbox_y[7]
        $hero_hitbox[8].x = $hero.x+hitbox_x[8]
        $hero_hitbox[8].y = $hero.y+hitbox_y[8]
        collid = true
        break
      end
    end
  end
  if !collid
    for obj in $background do
      obj.x += back_delta_time_x*speed
      obj.y += back_delta_time_y*speed
    end
    for obj in $collision_rect do
      obj.x += back_delta_time_x*speed
      obj.y += back_delta_time_y*speed
    end
    moved_x += -back_delta_time_x*speed
    moved_y += -back_delta_time_y*speed
    $back.x += back_delta_time_x*speed
    $back.y += back_delta_time_y*speed
  end

end

update do
  gfps = get :fps
  fps.text = "FPS "+gfps.round.to_s
end

show
