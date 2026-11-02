extends Area2D

# 인스펙터에서 구역마다 다르게 지정
@export var seed_id: String = "blueberry_seed"

var player_in_range: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true
		print("씨앗 상점에 왔습니다. F를 누르면 ", Global.SEED_PRICES[seed_id], "골드에 구매합니다.")

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false

func _unhandled_input(event: InputEvent) -> void:
	if player_in_range and event.is_action_pressed("interact"):
		buy_seed()

func buy_seed() -> void:
	var price: int = Global.SEED_PRICES[seed_id]

	if Global.gold < price:
		print("골드가 부족합니다!")
		return

	if Global.add_item(seed_id):
		Global.gold -= price
		print(seed_id, " 구매 완료! 남은 골드: ", Global.gold)
	else:
		print("인벤토리가 꽉 찼습니다!")
