extends Area2D

var player_in_range: bool = false
var seed_price: int = 100

func _ready() -> void:
	# 플레이어가 구역에 들어오고 나가는 것을 감지
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true
		print("씨앗 상점에 왔습니다. F를 누르면 100골드에 구매합니다.")

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false

# 키보드 입력 감지
func _unhandled_input(event: InputEvent) -> void:
	# 구역 안에 있고, 'F'키(interact)를 눌렀을 때
	if player_in_range and event.is_action_pressed("interact"):
		buy_seed()

# 씨앗 구매 로직
func buy_seed() -> void:
	if Global.gold >= seed_price:
		# 인벤토리 빈칸에 "blueberry_seed" 추가 시도
		if Global.add_item("blueberry_seed"):
			Global.gold -= seed_price
			print("블루베리 씨앗 구매 완료! 남은 골드: ", Global.gold)
		else:
			print("인벤토리가 꽉 찼습니다!")
	else:
		print("골드가 부족합니다!")
