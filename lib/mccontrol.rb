require 'concurrent'
class Hero
  include Concurrent::Async
  def movement(movment)
    if $hero.x < movment[0]
      $hero.rotate = 90
      $hero.play
      while $hero_x < movment[0]
        $hero_x +=5
        sleep 0.00000000002
      end
    elsif $hero_x > movment[0]
      $hero.rotate = -90
      $hero.play flip: :horizontal
      while $hero_x > movment[0]
        $hero_x -=5
        sleep 0.00000000002
      end
    end

    if $hero_y < movment[1]
      $hero.rotate = 0
      $hero.play flip: :vertical
      while $hero_y < movment[1]
        $hero_y +=5
        sleep 0.00000000002
      end
    elsif $hero_y > movment[1]
      $hero.rotate = 0
      $hero.play
      while $hero_y > movment[1]
        $hero_y -=5
        sleep 0.00000000002
      end
    end
    $hero.stop

  end
end