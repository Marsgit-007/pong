extends CharacterBody2D
const speed: int = 50
var directions =  [Vector2(-10,0), Vector2(-10,-4), Vector2(-10,4), Vector2(-10,3), Vector2(-10,-3), Vector2(-10,2), Vector2(-10,-2),Vector2(10,0), Vector2(10,-4), Vector2(10,4), Vector2(10,3), Vector2(10,-3), Vector2(10,2), Vector2(10,-2)]
var speeds = [1.75, .8, 0.9, 1.1,1.15]
var angles = [300,200,-100,-200]
var speed_multiplier: float
var proposed_velocity
var change: bool

func _ready() -> void:
	# Set initial velocity when the node is initialized
	print(global_position)
	velocity = (directions[randi_range(0, 11)] * speed)
	
func restart():
	velocity = (directions[randi_range(0, 11)] * speed)

	
		



func _physics_process(delta):
	var collision_info = move_and_collide(velocity * delta)
	if collision_info:
		$AudioStreamPlayer2D.play()
		if "wall" in collision_info.get_collider():
			change = false
		else:
			change = true
			
		speed_multiplier = speeds[randi_range(0, 4)]
		proposed_velocity = velocity.bounce(collision_info.get_normal()) * Vector2(speed_multiplier,1) + Vector2(0,angles[randi_range(0, 3)])
		if abs(proposed_velocity.x) <= 700 and abs(proposed_velocity.x) >= 320 and abs(proposed_velocity.y) < 800 and change == true:
			velocity = proposed_velocity 

		else:
			velocity = velocity.bounce(collision_info.get_normal()) 
	


			
			
		
