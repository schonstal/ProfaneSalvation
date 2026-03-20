extends Label

func _ready():
	text = "Total Score: %s" % Util.format_int(Game.total_score)
