extends Node2D

func _ready() -> void:
	# 출구(ExitDoor) 시그널 연결
	if has_node("ExitDoor") and not $ExitDoor.body_entered.is_connected(_on_exit_door_body_entered):
		$ExitDoor.body_entered.connect(_on_exit_door_body_entered)


func _on_exit_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("버섯 집 밖으로 나가기")
		
		# 메인 맵으로 이동
		get_tree().call_deferred("change_scene_to_file", "res://scenes/main.tscn")
