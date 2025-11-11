extends Node2D

var player_1:int
var player_2:int
var forward:bool

func _ready() -> void:
	player_1 = 0
	player_2 = 0


func _process(delta: float) -> void:
	if $ball.velocity.x > 0:
		forward = true
	else:
		forward = false
	
	$CompPaddle.move($ball.position.y)

	
func board_update():
	$Control/player1score.text =  "Score: " +str(player_1)
	$Control/player1score2.text = "Score: " +str(player_2)

func _on_zone_2_point_scored() -> void:
	player_2 = player_2 + 1
	$ball.global_position =  Vector2(576.0, 303.0)
	$ball.restart()
	board_update()
func _on_zone_1_point_scored() -> void:
	player_1 = player_1 + 1
	$ball.global_position =  Vector2(576.0, 303.0)
	$ball.restart()
	board_update()


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level/title_screen.tscn")





func _on_detect_zone_body_entered(body: Node2D) -> void:
	if forward:
		$CompPaddle.decide()
