extends Control
## 主页面
## 流程：点击“对战” → 选择 本地/联机 → 设置人数 → 进入对战准备页面

const PREPARE_ROOM_SCENE := "res://scenes/prepare_room.tscn"

@onready var _battle_button: Button = %BattleButton
@onready var _mode_dialog: Control = %ModeSelectDialog
@onready var _settings_dialog: Control = %BattleSettingsDialog

## 当前在弹窗中选择的对战方式
var _selected_mode: int = GameConfig.Mode.LOCAL


func _ready() -> void:
	_battle_button.pressed.connect(_on_battle_pressed)
	_mode_dialog.mode_selected.connect(_on_mode_selected)
	_mode_dialog.cancelled.connect(_on_dialog_closed)
	_settings_dialog.confirmed.connect(_on_settings_confirmed)
	_settings_dialog.back_requested.connect(_on_settings_back)
	_battle_button.grab_focus()


func _on_battle_pressed() -> void:
	_mode_dialog.open()


func _on_mode_selected(mode: int) -> void:
	_selected_mode = mode
	_mode_dialog.close()
	_settings_dialog.open(mode)


## 从设置弹窗点“返回”，回到选择对战方式
func _on_settings_back() -> void:
	_settings_dialog.close()
	_mode_dialog.open()


func _on_dialog_closed() -> void:
	_battle_button.grab_focus()


func _on_settings_confirmed(player_count: int) -> void:
	GameConfig.setup_match(_selected_mode, player_count)
	get_tree().change_scene_to_file(PREPARE_ROOM_SCENE)
