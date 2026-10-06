extends Area2D

# 💡 각 흙 칸의 고유 식별 번호 (farm.tscn에서 인스펙터 창을 통해 번호를 0~35까지 지정합니다)
@export var plot_id: int = 0

# 0: 빈 땅, 1: 새싹, 2: 중간 나무, 3: 다 자란 나무
var current_state: int = 0
var player_in_range: bool = false
var planted_crop_type: String = "" # 예: "blueberry_seed"
var has_fruit: bool = false        # 열매가 열려있는지 여부

# 노드 연결
@onready var tree_sprite = $TreeSprite
@onready var fruit_sprite = $FruitSprite
@onready var grow_timer = $Timer

# 이미지 불러오기
var img_sprout = preload("res://assets/sprout.png")
var img_mid = preload("res://assets/mid.png")
var img_grown = preload("res://assets/grown.png")
var img_blueberry_fruit = preload("res://assets/blueberry.png")

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	grow_timer.timeout.connect(_on_grow_timer_timeout)
	
	# 1. 씬에 들어올 때 데이터 복원
	load_plot_data()
	update_texture()
	
	# 2. 💡 복원되었는데 성장 중인 단계(1: 새싹, 2: 중간나무)이거나, 
	#    3단계 나무이지만 열매가 없는 상태라면 타이머를 다시 가동해줍니다!
	if current_state == 1 or current_state == 2:
		grow_timer.wait_time = 5.0 # 성장 주기에 맞게 설정
		grow_timer.start()
	elif current_state == 3 and not has_fruit:
		grow_timer.wait_time = 10.0 # 열매 재생성 시간에 맞게 설정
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

# 씨앗 심기
func check_and_plant_seed() -> void:
	var current_item = Global.get_selected_item()
	
	if current_item == "blueberry_seed":
		planted_crop_type = current_item
		Global.use_selected_item()
		
		current_state = 1
		has_fruit = false
		save_plot_data()
		update_texture()
		grow_timer.start() # 새싹 -> 중간 성장 타이머
		print("블루베리 씨앗을 심었습니다!")

# 타이머 동작 (나무 성장 및 열매 재배목)
func _on_grow_timer_timeout() -> void:
	if current_state == 1:
		current_state = 2
		grow_timer.start()
	elif current_state == 2:
		current_state = 3
		has_fruit = true # 나무가 완전히 자라면 열매 맺힘
	elif current_state == 3 and not has_fruit:
		has_fruit = true # 수확 후 시간이 지나 열매가 다시 열림!
		print("열매가 다시 자라났습니다!")
		
	save_plot_data()
	update_texture()

# 수확 로직 (나무는 유지, 열매만 수확 및 타이머 재가동)
func harvest() -> void:
	var fruit_to_give = ""
	if planted_crop_type == "blueberry_seed":
		fruit_to_give = "blueberry"
		
	if fruit_to_give != "":
		if Global.add_item(fruit_to_give):
			print("수확 성공! 인벤토리에 블루베리 추가됨.")
			
			has_fruit = false # 열매 획득 처리
			save_plot_data()
			update_texture()
			
			# 💡 열매가 다시 자라나도록 타이머 재가동 (예: 10초 후 재생성)
			grow_timer.wait_time = 10.0
			grow_timer.start()
		else:
			print("인벤토리가 꽉 차서 수확할 수 없습니다!")

# 데이터 저장 및 불러오기
func save_plot_data() -> void:
	Global.farm_plots_data[plot_id] = {
		"state": current_state,
		"crop_type": planted_crop_type,
		"has_fruit": has_fruit
	}

func load_plot_data() -> void:
	if Global.farm_plots_data.has(plot_id):
		var data = Global.farm_plots_data[plot_id]
		current_state = data["state"]
		planted_crop_type = data["crop_type"]
		has_fruit = data["has_fruit"]

# 이미지 표시 갱신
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
			tree_sprite.position.y = -1
			tree_sprite.position.y = -10
			
			# 다 자란 나무 위에 열매가 있는 상태일 때만 열매 표시
			if has_fruit and planted_crop_type == "blueberry_seed":
				fruit_sprite.texture = img_blueberry_fruit
				fruit_sprite.scale = Vector2(0.05, 0.05)
				fruit_sprite.position.y = -10
			else:
				fruit_sprite.texture = null
