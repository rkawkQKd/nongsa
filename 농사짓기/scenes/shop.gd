extends Node2D

func _ready() -> void:
	# ExitDoor 시그널 코드로 안전하게 연결
	if has_node("ExitDoor") and not $ExitDoor.body_entered.is_connected(_on_exit_door_body_entered):
		$ExitDoor.body_entered.connect(_on_exit_door_body_entered)


func _on_exit_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("상점 밖으로 이동합니다.")
		
		# 메인 씬으로 이동 (scenes 폴더 경로 적용)
		get_tree().call_deferred("change_scene_to_file", "res://scenes/main.tscn")


var seed_price: int = 10

func _on_buy_button_pressed() -> void:
	if Global.gold >= seed_price:
		# "blueberry_seed"를 인벤토리에 추가 시도
		if Global.add_item("blueberry_seed"):
			Global.gold -= seed_price
			print("블루베리 씨앗 구매 완료! 남은 골드: ", Global.gold)
		else:
			print("인벤토리가 꽉 찼습니다!")
	else:
		print("골드가 부족합니다!")
		
