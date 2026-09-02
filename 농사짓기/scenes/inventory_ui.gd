extends Control

@onready var bg = $InventoryBG
@onready var highlight = $Highlight

var selected_index: int = 0 # 0, 1, 2, 3 번 칸

# 💡 그리신 이미지에 맞춰서 4개 칸의 [X, Y] 좌표를 적어줍니다.
# 예시: Y값은 고정이고, X값만 칸 간격(예: 64px)만큼 늘어나는 경우
var slot_positions: Array[Vector2] = [
	Vector2(3, 9),  # 1번 칸 위치
	Vector2(70, 10),  # 2번 칸 위치
	Vector2(150, 0), # 3번 칸 위치
	Vector2(200, 0)  # 4번 칸 위치
]

func _ready() -> void:
	update_highlight()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_right"):
		selected_index = (selected_index + 1) % 4
		update_highlight()
	elif event.is_action_pressed("ui_left"):
		selected_index = (selected_index - 1 + 4) % 4
		update_highlight()

func update_highlight() -> void:
	# 배경 이미지 위치를 기준으로 각 칸의 좌표로 하이라이트 이동
	highlight.position = bg.position + slot_positions[selected_index]
