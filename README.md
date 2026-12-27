# game_test
试试做个游戏

多人回合制对抗游戏，目标是歼灭其他玩家。目前处于**框架阶段**。

引擎：**Godot 4.x**（推荐 4.3+），脚本语言：GDScript。

## 如何运行
1. 下载 Godot 4（标准版即可，不需要 .NET 版）：https://godotengine.org
2. 打开 Godot → “导入” → 选择本目录下的 `project.godot`
3. 按 F5 运行（主场景为 `scenes/main_menu.tscn`）

## 当前流程
```
主页面 ──点击“对战”──▶ 弹窗：选择 本地 / 联机
                          │（取消 / Esc 关闭）
                          ▼
                      弹窗：对战设置（玩家人数 2~8）
                          │（返回 / Esc 回到上一步）
                          ▼ 确定
                      对战准备页面（玩家列表 + 准备开关）
                          ├─ 返回主页
                          └─ 开始对战（全员准备后可点，战斗场景待做）
```

## 目录结构
```
project.godot                      项目配置（窗口 1280x720、自动加载等）
scenes/
  main_menu.tscn                   主页面（标题 + 中下方“对战”按钮）
  prepare_room.tscn                对战准备页面
  ui/
    mode_select_dialog.tscn        弹窗：本地 / 联机
    battle_settings_dialog.tscn    弹窗：对战设置（人数）
scripts/
  autoload/game_config.gd          全局单例 GameConfig：模式、人数、玩家列表
  main_menu.gd                     主页面流程控制
  prepare_room.gd                  准备页面逻辑
  ui/mode_select_dialog.gd
  ui/battle_settings_dialog.gd
```

## 后续扩展提示
- 人数上下限、玩家颜色：改 `scripts/autoload/game_config.gd` 里的常量。
- 更多对战设置（地图、回合上限等）：在 `battle_settings_dialog` 里加控件，并在 `GameConfig.setup_match()` 中保存。
- 战斗场景做好后：在 `scripts/prepare_room.gd` 中填写 `BATTLE_SCENE` 路径。
- 联机：目前只是记录了模式，网络部分（如 Godot 的 `ENetMultiplayerPeer`）尚未实现。

## 注意
- 如果中文显示成方块，可以导入一个中文字体（如思源黑体），在 项目设置 → GUI → 主题 → 自定义字体 中设置。
