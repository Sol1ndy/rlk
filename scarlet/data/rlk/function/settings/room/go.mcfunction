# 옆의 스킨으로 넘긴다 (매크로 d: 1 다음 · -1 앞; settings/room/press · slide_end). 넘기는 중에 또 누르면 하나까지 기억해 두었다가 이어서 넘긴다
scoreboard players set #wdCk tmp 0
$execute if score #wdSl tmp matches 1.. run return run scoreboard players set #wdQ tmp $(d)
scoreboard players set #wdQ tmp 0
$scoreboard players set #wdDir tmp $(d)
scoreboard players operation #wdN tmp += #wdDir tmp
execute if score #wdN tmp matches 4.. run scoreboard players set #wdN tmp 1
execute if score #wdN tmp matches ..0 run scoreboard players set #wdN tmp 3
scoreboard players set #wdSl tmp 1
# 돌려 두었던 것은 밀려나면서 쉬는 자세로 돌아간다
scoreboard players operation #wdOy tmp = #wdYaw tmp
scoreboard players operation #wdOp tmp = #wdPch tmp
execute at @s run playsound minecraft:item.armor.equip_leather master @s ~ ~ ~ 0.35 1.3
