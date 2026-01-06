extends RigidBody2D

@onready var area_2d: Area2D = %Area2D
@onready var game_manager: Node = %GameManager

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.name == "CharacterBody2D"):
		var y_delta = position.y - body.position.y
		var x_delta = position.x - body.position.x
		if(y_delta > 30):
			queue_free()
			body.jump()
		else:
			game_manager.decrease_health()
			if(x_delta > 0):
				body.jump_aside(600)
			else:
				body.jump_aside(600)
