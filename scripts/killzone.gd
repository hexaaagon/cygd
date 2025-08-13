extends Area2D

@onready var timer: Timer = $Timer
@onready var player: CharacterBody2D = $"../Player"

var is_dying = false

func _on_body_entered(body: Node2D) -> void:
	if (body.is_in_group("Player")):
		print("player died")
		is_dying = true
		timer.start()


func _on_timer_timeout() -> void:
	player.position = Checkpoint.position
	is_dying = false
