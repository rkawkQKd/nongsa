extends Node2D

# 1. 맨 위에 열린 문과 닫힌 문 이미지 '2개'를 모두 준비합니다.
var open_door_texture = preload("res://assets/house_open.png")
var closed_door_texture = preload("res://assets/house_close.png") # 닫힌 문 이미지 경로 (실제 파일이름 확인!)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# [수정] 플레이어가 문에 닿았을 때 (들어옴)
func _on_door_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		# 문 그림을 열린 문으로 바꿉니다.
		$Door/Sprite2D.texture = open_door_texture
		# ★중요: 아까 적었던 센서 끄는 코드(set_deferred)는 지웠습니다! 
		# 꺼버리면 다시 나가는 것을 감지할 수 없기 때문이에요.

# [추가] 플레이어가 문에서 떨어졌을 때 (나감)
func _on_door_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		# 문 그림을 다시 원래 닫힌 문으로 되돌립니다!
		$Door/Sprite2D.texture = closed_door_texture
