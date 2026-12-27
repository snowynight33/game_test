extends Control
## 弹窗：选择 本地 / 联机 对战
## 按 Esc 或点击“取消”关闭。

signal mode_selected(mode: int)
signal cancelled

@onready var _local_button: Button = %LocalButton
@onready var _online_button: Button = %OnlineButton
@onready var _cancel_button: Button = %CancelButton


func _ready() -> void:
	hide()
	_local_button.pressed.connect(func() -> void: mode_selected.emit(GameConfig.Mode.LOCAL))
	_online_button.pressed.connect(func() -> void: mode_selected.emit(GameConfig.Mode.ONLINE))
	_cancel_button.pressed.connect(_cancel)


func open() -> void:
	show()
	_local_button.grab_focus()


func close() -> void:
	hide()


func _cancel() -> void:
	close()
	cancelled.emit()


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_cancel()
