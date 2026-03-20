extends Label


func _ready():
  text = "Score: %s" % Util.format_int(Game.scene.score)
