extends Node2D

# 1. 맨 위에 열린 문과 닫힌 문 이미지 '2개'를 모두 준비합니다.
var open_door_texture = preload("res://assets/house_open.png")
var closed_door_texture = preload("res://assets/house_close.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# [치트키] 게임이 시작되면 모든 센서(시그널)를 코드로 강제 연결합니다!
	# 이제 에디터에서 초록색 아이콘이 사라져도 무조건 정상 작동합니다.
	$Door.body_entered.connect(_on_door_body_entered)
	$Door.body_exited.connect(_on_door_body_exited)
	$VinylHouse.body_entered.connect(_on_vinyl_house_body_entered)
# [추가] 글로벌 저장소에 기억된 스폰 위치가 있다면?
	if Global.player_spawn_position != Vector2.ZERO:
		# 플레이어 노드의 위치를 해당 좌표로 텔레포트시킵니다!
		$Player.global_position = Global.player_spawn_position
		
		# 다음번 게임을 정상적으로 시작할 때 방해되지 않도록 위치 정보를 다시 초기화(0)해 줍니다.
		Global.player_spawn_position = Vector2.ZERO

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


# 플레이어가 문에 닿았을 때 (들어옴)
func _on_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		# 문 그림을 열린 문으로 바꿉니다.
		$Door/Sprite2D.texture = open_door_texture


# 플레이어가 문에서 떨어졌을 때 (나감)
func _on_door_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		# 문 그림을 다시 원래 닫힌 문으로 되돌립니다!
		$Door/Sprite2D.texture = closed_door_texture


# 플레이어가 비닐하우스 입구(Area2D)에 들어왔을 때 실행됩니다.
func _on_vinyl_house_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("앗! 플레이어가 들어왔다!")
		# [수정] 바로 이동하는 대신, 물리 엔진 연산이 끝난 직후 안전하게 씬을 바꾸도록 지시합니다!
		get_tree().call_deferred("change_scene_to_file", "res://scenes/farm.tscn")
