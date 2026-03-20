extends Label

export var bonus_curve: Curve
export var max_bonus = 100_000
export var max_bonus_seconds = 1500.0

func _ready():
	var bonus = calculate_bonus()
	text = "          %s" % Util.format_int(bonus)
	Game.total_score += bonus


func calculate_bonus():
	# TODO: Do not do this in a fucking label, idiot
	var seconds = Time.get_unix_time_from_system() - Game.start_time
	var x = max(max_bonus_seconds - seconds, 0) / max_bonus_seconds
	var bonus = bonus_curve.interpolate(x) * max_bonus

	return bonus
