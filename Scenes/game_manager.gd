extends Node

@onready var label: Label = %Label
@export var heart: Array[Node]

var points = 0
var hearts = 3

func add_points():
	points += 1
	label.text = "Poimts: " +str(points)
	
func decrease_health():
	hearts -= 1
	for h in 3:
		if(h<hearts):
			heart[h].show()
		else:
			heart[h].hide()
	if(hearts == 0):
		get_tree().reload_current_scene()
