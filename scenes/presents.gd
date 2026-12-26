extends Node2D

signal scored


func _on_score_zone_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		$AudioStreamPlayer.play()
		scored.emit()
