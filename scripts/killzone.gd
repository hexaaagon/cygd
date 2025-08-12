extends Area2D

@onready var timer: Timer = $Timer
@onready var player: CharacterBody2D = $"../Player"

func _on_body_entered(body: Node2D) -> void:
	print("aaaa")
	timer.start()


func _on_timer_timeout() -> void:
	# Move the player into -23, 67
	player.position = Vector2(-23, 67)
