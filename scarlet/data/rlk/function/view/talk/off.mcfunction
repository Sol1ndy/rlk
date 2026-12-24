# 떠 있는 대사를 바로 지운다(건너뛰기 · 정리 · 사망 · /reload · 제거). 없으면 아무 일도 없다
execute unless score #tkA sk matches 1 run return 0
scoreboard players set #tkA sk 0
data remove storage rlk:talk l
execute if score #tkL sk matches 0..2 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/mouth/off
scoreboard players set #tkL sk 3
execute as @a[tag=player] run function rlk:view/talk/blank
