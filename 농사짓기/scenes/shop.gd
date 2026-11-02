extends Node2D

func _ready() -> void:
	if has_node("ExitDoor") and not $ExitDoor.body_entered.is_connected(_on_exit_door_body_entered):
		$ExitDoor.body_entered.connect(_on_exit_door_body_entered)

func _on_exit_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("상점 밖으로 이동합니다.")
		get_tree().call_deferred("change_scene_to_file", "res://scenes/main.tscn")
