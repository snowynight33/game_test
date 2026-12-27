extends Control
## 弹窗：对战设置
## 目前只能设置玩家人数，以后可在这里加入地图、回合上限、胜利条件等选项。
## 点“确定”发出 confirmed；点“返回”或按 Esc 发出 back_requested（回到选择对战方式）。

signal confirmed(player_count: int)
signal back_requested

@onready var _mode_label: Label = %ModeLabel
@onready var _player_count_box: SpinBox = %PlayerCountSpinBox
@onready var _back_button: Button = %BackButton
@onready var _confirm_button: Button = %ConfirmButton


func _ready() -> void:
	hide()
	# 人数范围统一由 GameConfig 决定，修改那边的常量即可
	_player_count_box.min_value = GameConfig.MIN_PLAYERS
	_player_count_box.max_value = GameConfig.MAX_PLAYERS
	_player_count_box.step = 1
	_player_count_box.rounded = true
	_player_count_box.value = GameConfig.player_count
	_back_button.pressed.connect(_back)
	_confirm_button.pressed.connect(_confirm)


func open(mode: int) -> void:
	_mode_label.text = "对战方式：%s" % GameConfig.get_mode_name(mode)
	show()
	_confirm_button.grab_focus()


func close() -> void:
	hide()


func _confirm() -> void:
	# 确保输入框里手动输入、尚未按回车的数字也被应用
	_player_count_box.apply()
	confirmed.emit(int(_player_count_box.value))


func _back() -> void:
	back_requested.emit()


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_back()
