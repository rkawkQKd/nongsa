extends Control

@onready var bg = $InventoryBG
@onready var highlight = $Highlight
@onready var gold_label = $GoldLabel

@onready var slots = [
	$InventoryBG/Slot0,
	$InventoryBG/Slot1,
	$InventoryBG/Slot2,
	$InventoryBG/Slot3
]

# 이미지 사전 로드
var img_blueberry_seed = preload("res://assets/blueberry_seed.png")
var img_blueberry_fruit = preload("res://assets/blueberry.png") # 💡 수확한 블루베리 열매 이미지 추가

var selected_index: int = 0

var slot_positions: Array[Vector2] = [
	Vector2(3, 9),
	Vector2(54, 9),
	Vector2(105, 9),
	Vector2(157, 9)
]

func _ready() -> void:
	update_highlight()

func _process(_delta: float) -> void:
	if gold_label:
		gold_label.text = "Gold: " + str(Global.gold)
	update_inventory_visuals()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_right"):
		selected_index = (selected_index + 1) % 4
		Global.selected_slot = selected_index
		update_highlight()
	elif event.is_action_pressed("ui_left"):
		selected_index = (selected_index - 1 + 4) % 4
		Global.selected_slot = selected_index
		update_highlight()

func update_highlight() -> void:
	if highlight and bg:
		highlight.position = bg.position + slot_positions[selected_index]

# 인벤토리 배열에 존재하는 아이템 아이콘 표시
func update_inventory_visuals() -> void:
	for i in range(4):
		if slots[i]:
			var item_name = Global.inventory[i]
			
			if item_name == "blueberry_seed":
				slots[i].texture = img_blueberry_seed
			elif item_name == "blueberry": # 💡 수확한 블루베리 열매 띄우기
				slots[i].texture = img_blueberry_fruit
			else:
				slots[i].texture = null
