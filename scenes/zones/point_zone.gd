extends Area2D

signal point_scored

func _on_body_entered(body) -> void:
	print(body)
	$AudioStreamPlayer2D.play()
	point_scored.emit()
