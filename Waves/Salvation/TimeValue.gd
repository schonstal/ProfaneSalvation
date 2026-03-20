extends Label

func _ready():
	var seconds = Time.get_unix_time_from_system() - Game.start_time
	var dict = Time.get_time_dict_from_unix_time(seconds)
	print(dict.keys())
	if dict["hour"] > 0:
		text = "          %02d:%02d:%02d" % [dict["hour"], dict["minute"], dict["second"]]
	else:
		text = "          %02d:%02d.%02d" % [dict["minute"], dict["second"], (seconds - int(seconds)) * 100]
