extends Label

func _ready():
	var seconds = Game.start_time - Time.get_unix_time_from_system()
	var dict = Time.get_time_dict_from_unix_time(seconds)
	if dict["hours"] > 0:
		text = "%02:%02d:%d" % [dict["hours"], dict["minutes"], dict["seconds"]]
	else:
		text = "%02d:%d" % [dict["minutes"], dict["seconds"]]
