extends Label

export var bonus_curve: Curve

func _ready():
	var seconds = Time.get_unix_time_from_system() - Game.start_time
	var par_time = 400.0
	var max_time = 1500.0
