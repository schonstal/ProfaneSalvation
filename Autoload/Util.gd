extends Node

var BulletCircle = preload("res://BulletCircle.gd")

# OPTIONS:
# position - global position for center of circle
# scene - scene to spawn
# count - how many to spawn
# radius - radius
# speed - how fast each moves
# rotation - angle (radians) of rotation
func spawn_circle(options):
  return BulletCircle.new(options)

func spawn_full_circle(options):
  for bullet in spawn_circle(options):
    pass

func format_int(value: int) -> String:
	var value_string: String = str(value)
	var result: String = ""
	var count: int = 0

	for i in range(value_string.length() - 1, -1, -1):
		result = value_string[i] + result
		count += 1
		if count % 3 == 0 and i != 0:
			result = "," + result

	return result
