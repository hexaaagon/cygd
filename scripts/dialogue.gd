extends Area2D

func _ready() -> void:
	$Panel.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		$Panel.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		$Panel.visible = false
