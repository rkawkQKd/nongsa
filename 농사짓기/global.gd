extends Node

var gold: int = 1000 
var inventory: Array = [null, null, null, null]
var selected_slot: int = 0
var player_spawn_position: Vector2 = Vector2.ZERO

# 💡 밭 상태를 기억할 전역 데이터 (인덱스별 상태, 나무종류, 열매 존재 여부)
var farm_plots_data: Dictionary = {}

func add_item(item_name: String) -> bool:
	for i in range(inventory.size()):
		if inventory[i] == null:
			inventory[i] = item_name
			return true
	return false

func get_selected_item() -> String:
	if inventory[selected_slot] != null:
		return inventory[selected_slot]
	return ""

func use_selected_item() -> void:
	inventory[selected_slot] = null
	
const CROPS = {
	"blueberry_seed": {
		"fruit": "blueberry",
		"sprout_time": 5.0,    # 심은 뒤 중간 나무가 되기까지 (초)
		"grow_time": 10.0,     # 심은 뒤 다 자라기까지 (초)
		"regrow_time": 30.0,   # 수확 후 열매가 다시 열리기까지 (초)
		"fruit_img": "res://assets/blueberry.png",
		"max_harvests": 3,
		"fruit_scale": 0.05,
	},
	"lemon_seed": {
		"fruit": "lemon",
		"sprout_time": 8.0,
		"grow_time": 16.0,
		"regrow_time": 60.0,
		"fruit_img": "res://assets/lemon.png",
		"max_harvests": 3,
		"fruit_scale": 0.03,
	},
	"apple_seed": {
		"fruit": "apple",
		"sprout_time": 10.0,
		"grow_time": 20.0,
		"regrow_time": 120.0,
		"fruit_img": "res://assets/apple.png",
		"max_harvests": 3,
		"fruit_scale": 0.04,
	},
}

# 씨앗 구매가 (씨앗 파는 상점이 사용)
const SEED_PRICES = {
	"blueberry_seed": 100,
	"lemon_seed": 180,
	"apple_seed": 300,
}

const FRUIT_PRICES = {
	"blueberry": 50,
	"lemon": 90,
	"apple": 150,
}

const ITEM_ICONS = {
	"blueberry_seed": "res://assets/blueberry_seed.png",
	"lemon_seed": "res://assets/lemon_seed.png",
	"apple_seed": "res://assets/apple_seed.png",
	"blueberry": "res://assets/blueberry.png",
	"lemon": "res://assets/lemon.png",
	"apple": "res://assets/apple.png",
}
