extends Area2D

@onready var killzone: Area2D = $"../../Killzone"

func _on_body_entered(body: Node2D) -> void:
	if Checkpoint.level < 1 and body.is_in_group("Player"):
		print("checkpoint #1")
		
		Checkpoint.level = 1
		Checkpoint.position = Vector2(633, 104)
		
		killzone.position = Vector2(367, 422)
