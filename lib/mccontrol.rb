require 'concurrent'
class Hero
  include Concurrent::Async
  def movement(movment)
    if $hero.x < movment[0]
      $hero.rotate = 90
      $hero.play
      while $hero.x < movment[0]
        $hero.x +=5
        sleep 0.00000000002
      end
    elsif $hero.x > movment[0]
      $hero.rotate = -90
      $hero.play flip: :horizontal
      while $hero.x > movment[0]
        $hero.x -=5
        sleep 0.00000000002
      end
    end

    if $hero.y < movment[1]
      $hero.rotate = 0
      $hero.play flip: :vertical
      while $hero.y < movment[1]
        $hero.y +=5
        sleep 0.00000000002
      end
    elsif $hero.y > movment[1]
      $hero.rotate = 0
      $hero.play
      while $hero.y > movment[1]
        $hero.y -=5
        sleep 0.00000000002
      end
    end
    $hero.stop

  end
end