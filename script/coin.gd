extends Area2D

@onready var gamemanager: Node = $"../../player/Camera2D/gamemanager"
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	gamemanager.add_score()
	animation_player.play("pickup")
