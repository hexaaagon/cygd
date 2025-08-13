extends Area2D

@onready var killzone: Area2D = $"../../Killzone"

func _on_body_entered(body: Node2D) -> void:
	if Checkpoint.level < 2 and body.is_in_group("Player"):
		print("checkpoint #2")

		Checkpoint.level = 1
		Checkpoint.position = Vector2(1736, 318)
		
		killzone.position = Vector2(367, 1160)
