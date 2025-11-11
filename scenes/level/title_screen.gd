extends Node2D


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level/level.tscn")


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level/computerlevel.tscn")


func _on_exit_button_pressed() -> void:
	get_tree().quit()
