extends CharacterBody2D

var probs:Array = [1,1,1,0]
var to_miss:int
var still:bool
var decision:int

func _ready() -> void:
	still = false
#
#func _process(delta: float) -> void:
	#position.y = 12 + abc
	#abc = position.y
	#velocity = direction * speed * delta
#
	#move_and_slide()
	#position.y = clamp(position.y, 33, 614)
	#position.x = clamp(position.x, 1132,1132)


func decide():
	decision = probs[randi_range(0,3)]
	if decision == 0:
		print("freeze!")
		still = true
		$DecisionTimer.start()
	else:
		pass
	




func move(height):

	if still:
		pass	
	else:
		position.y = height

	
	
	


func _on_decision_timer_timeout() -> void:
	still = false
