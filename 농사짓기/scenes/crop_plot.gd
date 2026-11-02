extends Area2D

@export var plot_id: int = 0

var current_state: int = 0        # 0: 빈 땅, 1: 새싹, 2: 중간, 3: 다 자람 (계산으로 결정됨)
var player_in_range: bool = false
var planted_crop_type: String = ""
var planted_time: float = 0.0       # 심은 시각 (유닉스 시간)
var fruit_ready_time: float = 0.0    # 열매가 열리는 시각
var has_fruit: bool = false
var harvest_count: int = 0   # 지금까지 수확한 횟수

@onready var tree_sprite = $TreeSprite
@onready var fruit_sprite = $FruitSprite
@onready var grow_timer = $Timer

var img_sprout = preload("res://assets/sprout.png")
var img_mid = preload("res://assets/mid.png")
var img_grown = preload("res://assets/grown.png")

func _ready() -> void:
	plot_id = int(String(name))

	grow_timer.one_shot = false
	grow_timer.wait_time = 1.0

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	grow_timer.timeout.connect(refresh)

	load_plot_data()
	refresh()
	update_texture()
	grow_timer.start()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false

func _unhandled_input(event: InputEvent) -> void:
	if player_in_range and event.is_action_pressed("interact"):
		if current_state == 0:
			check_and_plant_seed()
		elif current_state == 3 and has_fruit:
			harvest()

# 씨앗 심기 (어떤 씨앗이든 CROPS에 있으면 가능)
func check_and_plant_seed() -> void:
	var current_item = Global.get_selected_item()

	if Global.CROPS.has(current_item):
		var crop = Global.CROPS[current_item]
		var now = Time.get_unix_time_from_system()

		planted_crop_type = current_item
		planted_time = now
		harvest_count = 0
		fruit_ready_time = now + crop["grow_time"]
		Global.use_selected_item()

		save_plot_data()
		refresh()
		update_texture()
		print(current_item, " 심었습니다!")

# 경과 시간으로 현재 단계/열매 여부 계산
func refresh() -> void:
	var new_state := 0
	var new_fruit := false

	if planted_crop_type != "" and Global.CROPS.has(planted_crop_type):
		var crop = Global.CROPS[planted_crop_type]
		var now = Time.get_unix_time_from_system()
		var elapsed = now - planted_time

		if elapsed < crop["sprout_time"]:
			new_state = 1
		elif elapsed < crop["grow_time"]:
			new_state = 2
		else:
			new_state = 3
			new_fruit = now >= fruit_ready_time

	# 바뀐 게 있을 때만 이미지 갱신
	if new_state != current_state or new_fruit != has_fruit:
		current_state = new_state
		has_fruit = new_fruit
		update_texture()

func harvest() -> void:
	var crop = Global.CROPS[planted_crop_type]

	if Global.add_item(crop["fruit"]):
		harvest_count += 1
		print("수확 성공! (", harvest_count, "/", crop["max_harvests"], ")")

		if harvest_count >= crop["max_harvests"]:
			reset_plot()   # 마지막 수확 → 나무 사라짐
		else:
			fruit_ready_time = Time.get_unix_time_from_system() + crop["regrow_time"]
			has_fruit = false
			save_plot_data()
			update_texture()
	else:
		print("인벤토리가 꽉 차서 수확할 수 없습니다!")

func reset_plot() -> void:
	planted_crop_type = ""
	planted_time = 0.0
	fruit_ready_time = 0.0
	harvest_count = 0
	has_fruit = false
	current_state = 0
	save_plot_data()
	update_texture()
	
	
func save_plot_data() -> void:
	Global.farm_plots_data[plot_id] = {
		"crop_type": planted_crop_type,
		"planted_time": planted_time,
		"fruit_ready_time": fruit_ready_time,
		"harvest_count": harvest_count,
	}

func load_plot_data() -> void:
	if Global.farm_plots_data.has(plot_id):
		var data = Global.farm_plots_data[plot_id]
		planted_crop_type = data["crop_type"]
		planted_time = data["planted_time"]
		fruit_ready_time = data["fruit_ready_time"]
		harvest_count = data.get("harvest_count", 0)

func update_texture() -> void:
	match current_state:
		0:
			tree_sprite.texture = null
			fruit_sprite.texture = null
		1:
			tree_sprite.texture = img_sprout
			tree_sprite.scale = Vector2(0.08, 0.08)
			tree_sprite.position.y = -2
			fruit_sprite.texture = null
		2:
			tree_sprite.texture = img_mid
			tree_sprite.scale = Vector2(0.12, 0.12)
			tree_sprite.position.y = -4
			fruit_sprite.texture = null
		3:
			tree_sprite.texture = img_grown
			tree_sprite.scale = Vector2(0.136, 0.136)
			tree_sprite.position.y = -10

			if has_fruit:
				fruit_sprite.texture = load(Global.CROPS[planted_crop_type]["fruit_img"])
				var s = Global.CROPS[planted_crop_type]["fruit_scale"]
				fruit_sprite.scale = Vector2(s, s)
				fruit_sprite.position.y = -10
			else:
				fruit_sprite.texture = null
