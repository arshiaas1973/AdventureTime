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



Dialog.new "opening.json"

show