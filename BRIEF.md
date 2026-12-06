# Penguin Hop — 原型简报 (prototype-fast)

QUESTION:   跑 + 跳这个核心动作，用企鹅灰盒玩起来有意思吗？（能不看说明就跑到终点吗？）
CORE VERB:  跑、跳过中间的沟，踩上浮台，碰到终点金旗。
THROWAWAY:  yes — 灰盒占位（方块企鹅、绿地、金旗），没有美术、音效、存档。好玩才重写进正式项目。
TIMEBOX:    60 分钟（含这次搭建）；玩 2 分钟就能给 verdict。
KEEP IF:    不看说明 30 秒内就开始往右跑跳；掉沟里会自己按 R 再来一次。
KILL IF:    只有讲了操作才动；或者觉得“就这？”、玩一次就不想再碰。
RETUNE:     跳不过沟 → 调 `player.gd` 的 `jump_velocity`（现 -560）或 `speed`（260），一次只改一个数。

## 怎么玩

- 打开 Godot 4.7 → 打开项目 `~/workspace/games/prototypes/penguin-hop/project.godot` → 点运行 ▶
- A / ← 左走，D / → 右走，空格跳，R 重开。掉进沟里自动回到起点。
- 关卡：左岸 → 中间 200px 宽的沟（沟上有块浮台）→ 右岸终点金旗，HUD 显示用时。

## 用的技能

- `godot-2d-movement`：CharacterBody2D 跑跳（`velocity` + `move_and_slide()`，每帧一次）
- `prototype-fast`：灰盒 + 调试 HUD（用时）+ keep/kill 标准
- 默认引擎 Godot（新项目无偏好时默认 Godot，2026-11-26 定）

## 验证状态（2026-12-05 12:25 CST 更新）

- `check_godot_project.py` 引用检查：2026-11-26 17:28 CST 跑过，0 errors, 0 warnings（4 个文件）。
- **headless 实跑通过（2026-12-05）：** Godot 4.7 已装在 `~/bin/godot-4.7`；`--headless --quit-after 600`（10 秒/600 帧）跑完 exit 0，零 error、零 warning，主场景正常加载、物理正常跑。之前“一次都没跑过”的缺口补上了。
- **跳跃手感核对（算出来的，未实机试跳）：** 默认重力 980，jump_velocity -520 → 跳高约 138px、滞空约 1.06s、平跑 260px/s → 一跳能飞约 276px，200px 的沟从岸边起跳可以直接过；但中间浮台顶面比地面高 150px，138px 跳不上去——浮台现在够不着，纯摆设。想让浮台能踩，把 `player.gd` 的 `jump_velocity` 改到 -560（跳高约 160px）就行，改一个数。
- **已修（2026-12-05 13:30 CST）：** 按上面那条把 `jump_velocity` 从 -520 改到 -560，跳高约 160px，浮台顶面（高出地面 150px）现在能踩到了，余量约 10px。改完 headless 实跑 `--quit-after 600`，exit 0，零 error、零 warning。沟还是能直接跳过（滞空约 1.14s × 260px/s ≈ 297px）。
- 想换主角造型：你的企鹅形象在 `~/workspace/user/files/1000006909_0_yg67.png`，下一步可把它切成 Sprite2D 贴上去。

RESULT:     （等你玩过再填：keep | kill | retune + 一句话）
