require 'ruby2d'
require 'json'
require 'concurrent'
require './lib/dialog'
require './lib/mccontrol'


# Variables that are gonna be controled by game settings
$width = JSON.parse(File.read(__dir__+"/const/settings.json"))["width"]
$height = JSON.parse(File.read(__dir__+"/const/settings.json"))["height"]
$full = JSON.parse(File.read(__dir__+"/const/settings.json"))["fullscreen"]

$no_up = false
$no_down = false
$no_left = false
$no_right = false

$hero_x = 10
$hero_y = 565

delta_time_x = 0
delta_time_y = 0
back_delta_time_x = 0
back_delta_time_y = 0
action = 'idle'
time = 0
speed = 3
moved_x = 0
moved_y = 1480
dialog = false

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
  y: 565,
  clip_width: 160,
  time:50,
  rotate:90,
  loop: true
)

$hero_hitbox = [
  Square.new(x: $hero.x+($hero.width/2)-(31*0.3), y: $hero.y+0, size: 34*0.6, color: [1,0,1,0]),
  Square.new(x: $hero.x+($hero.width/2)-(31*0.3), y: $hero.y+32*0.6, size: 34*0.6, color: [1,0,1,0]),
  Square.new(x: $hero.x+($hero.width/2)-(31*0.3), y: $hero.y+32*1.2, size: 34*0.6, color: [1,0,1,0]),
  Square.new(x: $hero.x+($hero.width/2)-(31*0.3), y: $hero.y+32*1.8, size: 35.5*0.6, color: [1,0,1,0]),
  Square.new(x: $hero.x+($hero.width/2)-(32*0.3), y: $hero.y+32*1.8+6.5, size: 39*0.6, color: [1,0,1,0]),
  Square.new(x: $hero.x+($hero.width/2)-(60*0.3+10), y: $hero.y+32*1.2-17, size: 44*0.6, color: [1,0,1,0]),
  Square.new(x: $hero.x+($hero.width/2)-(60*0.3+10), y: $hero.y+32*1.2+10, size: 43*0.6, color: [1,0,1,0]),
  Square.new(x: $hero.x+($hero.width/2)+4, y: $hero.y+32*1.2-12, size: 40*0.6, color: [1,0,1,0]),
  Square.new(x: $hero.x+($hero.width/2)+4, y: $hero.y+32*1.2+1, size: 40*0.6, color: [1,0,1,0])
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
  Square.new(x: 0, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 45, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 90, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 135, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 180, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 225, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 270, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 315, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 360, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 405, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 450, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 495, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 540, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 585, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 630, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 675, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 720, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 765, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 810, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 855, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 900, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 945, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 990, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1035, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1080, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1125, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1170, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1215, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1260, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1305, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1350, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 1395, y: 379, size: 45, color: [1,0,1,0]),
  Square.new(x: 0, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 45, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 90, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 135, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 180, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 225, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 270, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 315, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 360, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 405, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 450, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 495, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 540, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 585, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 630, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 675, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 720, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 765, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 810, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 855, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 900, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 945, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 990, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1035, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1080, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1125, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1170, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1215, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1260, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1305, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1350, y: 857, size: 45, color: [1,0,1,0]),
  Square.new(x: 1395, y: 857, size: 45, color: [1,0,1,0]),
]

for obj in $background do
  obj
end


fps = Text.new(
  'FPS: 60',
  x: 10, y:10,
  font: 'media/font/joystix monospace.ttf',
  size: 20,
  color: 'white'
)

update do
  gfps = get :fps
  fps.text = "FPS: "+gfps.round.to_s

end

hero = Hero.new
hero.async.movement [$hero.x+60, $hero.y]

sleep 1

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


on :key_down do |event|
  if !dialog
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
    when 'f'
      if $full
        $full = false
      else
        $full = true
      end
      Window.fullscreen $full
    when 'escape'
      exit
    end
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
        if !$no_up
          delta_time_y = -1
          if $no_down
            $no_down = false
          end
        end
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
        if !$no_down
          delta_time_y = 1
          if $no_up
            $no_up = false
          end
        else
          $hero.stop
        end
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
        if !$no_left
          delta_time_x = -1
          if $no_right
            $no_right = false
          end
        else
          $hero.stop
        end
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
        if !$no_right
          delta_time_x = 1
          if $no_left
            $no_left = false
          end
        else
          $hero.stop
        end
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

  def collision_detected
    for rect in $collision_rect
      for hitbx in $hero_hitbox
        if [[rect.x1, rect.y1], [rect.x2, rect.y2], [rect.x3, rect.y3], [rect.x4, rect.y4]].any? {|coordinates| hitbx.contains?(coordinates[0], coordinates[1]) }
          return true
        end
      end
    end
    return false
  end

  # def eject_character
  #   for rect in $collision_rect
  #     for hitbx in $hero_hitbox
  #       if [[rect.x1, rect.y1], [rect.x2, rect.y2], [rect.x3, rect.y3], [rect.x4, rect.y4]].any? {|coordinates| hitbx.contains?(coordinates[0], coordinates[1]) }
  #         if hitbx.y < rect.y
  #           $hero.y -= 6
  #
  #         else if hitbx.y > rect.y
  #           $hero.y += 6
  #         end
  #       end
  #     end
  #   end
  #   return false
  # end

  if delta_time_x != 0 && delta_time_y != 0
    if $hero.rotate == 90 || $hero.rotate == -90

      if collision_detected
        puts "hit!!"
        $hero.x -= (delta_time_x != 0)? 2*delta_time_x*speed + delta_time_x*20 : 2*delta_time_x*speed
        if delta_time_x > 0
          #   right
          $no_right = true
        elsif delta_time_x < 0
          #   left
          $no_left = true
        end
        delta_time_x =0
        delta_time_y =0
        $hero.stop
        collid = true
      else
        $hero.x += delta_time_x*speed
      end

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


    else
      if collision_detected
        puts "hit!!"
        $hero.y -= (delta_time_y != 0)? 2*delta_time_y*speed + delta_time_y*20 : 2*delta_time_y*speed
        if delta_time_y > 0
          #   down
          $no_down = true
        elsif delta_time_y < 0
          #   up
          $no_up = true
        end
        delta_time_x =0
        delta_time_y =0
        $hero.stop
        collid = true
      else
        $hero.y += delta_time_y*speed
      end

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


    end
  else
    if collision_detected
      puts "hit!!"
      $hero.x -= (delta_time_x != 0)? 2*delta_time_x*speed + delta_time_x*20 : 2*delta_time_x*speed
      $hero.y -= (delta_time_y != 0)? 2*delta_time_y*speed + delta_time_y*20 : 2*delta_time_y*speed
      if delta_time_y > 0
        #   down
        $no_down = true
      elsif delta_time_y < 0
        #   up
        $no_up = true
      end
      if delta_time_x > 0
        #   right
        $no_right = true
      elsif delta_time_x < 0
        #   left
        $no_left = true
      end

      delta_time_x =0
      delta_time_y =0

      $hero.stop

      collid = true
    else
      $hero.x += delta_time_x*speed
      $hero.y += delta_time_y*speed
    end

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

show
