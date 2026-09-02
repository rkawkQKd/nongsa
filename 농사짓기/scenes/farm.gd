extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# [치트키] 게임이 시작되면 나가는 센서(ExitArea)를 코드로 강제 연결합니다!
	# 이렇게 하면 시간이 지나도 초록색 아이콘 걱정 없이 무조건 작동해요.
	$ExitArea.body_entered.connect(_on_exit_area_body_entered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


# 플레이어가 나가는 영역(ExitArea)에 닿았을 때 실행되는 함수
func _on_exit_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		# 원래 메인 맵(main.tscn)으로 화면을 바꿉니다!
		print("탈출 시도 중!") # <-- 추가해서 출력창에 글자가 뜨는지 확인!
		# [핵심] 메인 맵으로 돌아갔을 때 플레이어가 서 있을 좌표를 기억합니다.
		# (일단 테스트용으로 X: 500, Y: 400 근처로 설정해 둡니다. 나중에 원하는 좌표로 수정 가능!)
		Global.player_spawn_position = Vector2(-140, -15) 
		
		# 안전하게 메인 맵으로 이동
		get_tree().call_deferred("change_scene_to_file","res://scenes/main.tscn")
