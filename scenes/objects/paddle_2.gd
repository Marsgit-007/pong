extends CharacterBody2D


var speed:int = 27100
var out_of_bounds: bool = false

func _process(delta: float) -> void:
	var direction = Vector2.ZERO
	direction.y  = Input.get_axis("up_2", "down_2")
	velocity = direction * speed * delta

	move_and_slide()
	position.y = clamp(position.y, 33, 614)
	position.x = clamp(position.x, 1132,1132)
