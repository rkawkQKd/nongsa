extends Node

var gold: int = 100 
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
