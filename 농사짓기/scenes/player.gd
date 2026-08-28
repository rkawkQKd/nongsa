extends CharacterBody2D

# 캐릭터의 이동 속도를 정합니다. 숫자를 바꾸면 더 빠르거나 느려져요!
const SPEED = 200.0

func _physics_process(_delta):
	# 1. 키보드 방향키 입력받기 (상하좌우)
	# ui_left, ui_right, ui_up, ui_down은 고도 엔진의 기본 방향키 세팅입니다.
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	# 2. 누른 방향으로 속도 계산하기
	velocity = direction * SPEED
	
	# 3. 실제로 이동시키기! (벽에 부딪히는 것까지 알아서 계산해주는 마법의 함수)
	move_and_slide()
 
