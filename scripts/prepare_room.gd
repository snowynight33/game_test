extends Control
## 对战前的准备页面
## 根据 GameConfig 生成玩家槽位；所有玩家“准备”后才能点“开始对战”。
## 战斗场景尚未制作，目前“开始对战”只显示提示。

const MAIN_MENU_SCENE := "res://scenes/main_menu.tscn"
## 以后做好战斗场景后填写路径，例如 "res://scenes/battle.tscn"
const BATTLE_SCENE := ""

@onready var _info_label: Label = %InfoLabel
@onready var _player_list: VBoxContainer = %PlayerList
@onready var _status_label: Label = %StatusLabel
@onready var _back_button: Button = %BackButton
@onready var _start_button: Button = %StartButton


func _ready() -> void:
	# 方便直接按 F6 单独运行本场景调试
	if GameConfig.players.is_empty():
		GameConfig.setup_match(GameConfig.Mode.LOCAL, GameConfig.MIN_PLAYERS)

	var info := "对战方式：%s    玩家人数：%d" % [
		GameConfig.get_mode_name(GameConfig.mode), GameConfig.player_count
	]
	if GameConfig.mode == GameConfig.Mode.ONLINE:
		info += "    （联机网络功能待实现）"
	_info_label.text = info

	_back_button.pressed.connect(_on_back_pressed)
	_start_button.pressed.connect(_on_start_pressed)
	_build_player_slots()
	_refresh_state()


func _build_player_slots() -> void:
	for child in _player_list.get_children():
		child.queue_free()
	for i in GameConfig.players.size():
		_player_list.add_child(_create_player_slot(i))


## 生成一个玩家槽位：颜色块 + 名字 + 准备开关
func _create_player_slot(index: int) -> Control:
	var player: Dictionary = GameConfig.players[index]

	var panel := PanelContainer.new()
	var margin := MarginContainer.new()
	for side in ["margin_left", "margin_right", "margin_top", "margin_bottom"]:
		margin.add_theme_constant_override(side, 12)
	panel.add_child(margin)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	margin.add_child(row)

	var swatch := ColorRect.new()
	swatch.custom_minimum_size = Vector2(28, 28)
	swatch.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	swatch.color = player["color"]
	row.add_child(swatch)

	var name_label := Label.new()
	name_label.text = player["name"]
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	name_label.add_theme_font_size_override("font_size", 22)
	row.add_child(name_label)

	var ready_toggle := CheckButton.new()
	ready_toggle.text = "准备"
	ready_toggle.button_pressed = player["ready"]
	ready_toggle.add_theme_font_size_override("font_size", 20)
	ready_toggle.toggled.connect(_on_ready_toggled.bind(index))
	row.add_child(ready_toggle)

	return panel


func _on_ready_toggled(toggled_on: bool, index: int) -> void:
	GameConfig.players[index]["ready"] = toggled_on
	_refresh_state()


func _refresh_state() -> void:
	var ready_count := 0
	for player in GameConfig.players:
		if player["ready"]:
			ready_count += 1
	var all_ready := GameConfig.is_all_ready()
	_start_button.disabled = not all_ready
	if all_ready:
		_status_label.text = "所有玩家已准备，可以开始对战！"
	else:
		_status_label.text = "等待所有玩家准备……（%d / %d）" % [ready_count, GameConfig.player_count]


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)


func _on_start_pressed() -> void:
	if BATTLE_SCENE.is_empty():
		_status_label.text = "战斗场景尚未制作，敬请期待。"
		return
	get_tree().change_scene_to_file(BATTLE_SCENE)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_on_back_pressed()
