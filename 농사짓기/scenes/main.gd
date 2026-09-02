extends Node2D

# 1. 맨 위에 열린 문과 닫힌 문 이미지 '2개'를 모두 준비합니다.
var open_door_texture = preload("res://assets/house_open.png")
var closed_door_texture = preload("res://assets/house_close.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Door 노드가 실제로 존재하는 경우에만 시그널 연결
	if has_node("HouseDoor"):
		if not $HouseDoor.body_entered.is_connected(_on_door_body_entered):
			$HouseDoor.body_entered.connect(_on_door_body_entered)
		if not $HouseDoor.body_exited.is_connected(_on_door_body_exited):
			$HouseDoor.body_exited.connect(_on_door_body_exited)

	# VinylHouse 노드가 존재하는 경우 연결
	if has_node("VinylHouse") and not $VinylHouse.body_entered.is_connected(_on_vinyl_house_body_entered):
		$VinylHouse.body_entered.connect(_on_vinyl_house_body_entered)
		
	# ShopDoor 노드가 존재하는 경우 연결
	if has_node("ShopDoor") and not $ShopDoor.body_entered.is_connected(_on_shop_door_body_entered):
		$ShopDoor.body_entered.connect(_on_shop_door_body_entered)

	# 저장된 스폰 위치가 있다면 플레이어 텔레포트
	if Global.player_spawn_position != Vector2.ZERO:
		$Player.global_position = Global.player_spawn_position
		Global.player_spawn_position = Vector2.ZERO
		
	if has_node("MushroomDoor") and not $MushroomDoor.body_entered.is_connected(_on_mushroom_door_body_entered):
		$MushroomDoor.body_entered.connect(_on_mushroom_door_body_entered)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


# 플레이어가 문에 닿았을 때 (들어옴)
func _on_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		# 문 그림을 열린 문으로 바꿉니다.
		$HouseDoor/Sprite2D.texture = open_door_texture


# 플레이어가 문에서 떨어졌을 때 (나감)
func _on_door_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		# 문 그림을 다시 원래 닫힌 문으로 되돌립니다!
		$HouseDoor/Sprite2D.texture = closed_door_texture


# 플레이어가 비닐하우스 입구(Area2D)에 들어왔을 때 실행됩니다.
func _on_vinyl_house_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("앗! 플레이어가 들어왔다!")
		# [수정] 바로 이동하는 대신, 물리 엔진 연산이 끝난 직후 안전하게 씬을 바꾸도록 지시합니다!
		get_tree().call_deferred("change_scene_to_file", "res://scenes/farm.tscn")



	
	
func _on_shop_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("상점 입장!")
		
		# $ShopDoor 대신 플레이어가 부딪힌 문(Area2D)의 위치를 직접 활용합니다.
		# 만약 문 노드 이름이 다르면 노드 이름을 찾지 못해 튕기는 현상을 막아줍니다.
		var door_node = get_node_or_null("ShopDoor")
		if door_node:
			Global.player_spawn_position = door_node.global_position + Vector2(-120, 12)
		else:
			# 노드를 찾지 못했을 때 플레이어의 현재 위치를 기준으로 스폰 좌표 설정
			Global.player_spawn_position = body.global_position
		
		get_tree().call_deferred("change_scene_to_file", "res://scenes/shop.tscn")

func _on_mushroom_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("버섯 집 입장!")
		
		# Marker2D 지점이 있다면 그 위치를 스폰 좌표로 지정
		if has_node("MushroomDoor/SpawnPoint"):
			Global.player_spawn_position = $MushroomDoor/SpawnPoint.global_position
		else:
			Global.player_spawn_position = body.global_position + Vector2(0, 10)
		
		get_tree().call_deferred("change_scene_to_file", "res://scenes/mushroom_in.tscn")
		
