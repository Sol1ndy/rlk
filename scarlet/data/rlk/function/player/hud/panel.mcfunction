# 스킬 판이 바뀜 (#pn sk: player/hud/tick). 밝은 그림 = 지금 쓸 수 있음, 호박색 = 한 번 더 누르면 추가타
scoreboard players operation #hPn sk = #pn sk
scoreboard players set #hS sk 1
execute if score #pn sk matches ..999 run function rlk:player/hud/panel_be
execute if score #pn sk matches 1000.. run function rlk:player/hud/panel_bu
