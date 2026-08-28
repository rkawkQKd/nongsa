extends Node2D

func _on_exit_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("상점 밖으로 이동합니다.")
		
		# 아까 main.gd에서 Global.player_spawn_position을 이미 지정해 두었기 때문에 
		# shop.gd에서는 따로 좌표를 입력할 필요 없이 메인 씬으로만 넘어가주면 됩니다!
		
		get_tree().call_deferred("change_scene_to_file", "res://main.tscn")
