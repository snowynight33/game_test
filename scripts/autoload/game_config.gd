extends Node
## 全局对局配置（自动加载单例，名称：GameConfig）
## 负责在 主页 → 弹窗设置 → 准备页面 之间传递本局的设置数据。
## 以后的地图、规则、AI、网络等设置也可以放到这里。

enum Mode { LOCAL, ONLINE }

const MIN_PLAYERS := 2
const MAX_PLAYERS := 8

## 每个玩家槽位的默认颜色（数量需 >= MAX_PLAYERS）
const PLAYER_COLORS: Array[Color] = [
	Color(0.90, 0.30, 0.30),  # 红
	Color(0.30, 0.55, 0.95),  # 蓝
	Color(0.35, 0.80, 0.40),  # 绿
	Color(0.95, 0.80, 0.25),  # 黄
	Color(0.70, 0.40, 0.90),  # 紫
	Color(0.95, 0.55, 0.20),  # 橙
	Color(0.30, 0.85, 0.85),  # 青
	Color(0.90, 0.45, 0.70),  # 粉
]

var mode: Mode = Mode.LOCAL
var player_count: int = MIN_PLAYERS

## 玩家列表，每项为字典：{ id, name, color, ready }
var players: Array[Dictionary] = []


## 根据设置初始化一局对战
func setup_match(p_mode: int, p_player_count: int) -> void:
	mode = p_mode as Mode
	player_count = clampi(p_player_count, MIN_PLAYERS, MAX_PLAYERS)
	players.clear()
	for i in player_count:
		players.append({
			"id": i + 1,
			"name": "玩家 %d" % (i + 1),
			"color": PLAYER_COLORS[i],
			"ready": false,
		})


## 返回对战方式的中文名称
func get_mode_name(p_mode: int) -> String:
	match p_mode:
		Mode.LOCAL:
			return "本地"
		Mode.ONLINE:
			return "联机"
		_:
			return "未知"


func is_all_ready() -> bool:
	if players.is_empty():
		return false
	for player in players:
		if not player["ready"]:
			return false
	return true
