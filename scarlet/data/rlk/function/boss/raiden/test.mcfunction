# {id} 시험 명령(rlk:boss/test/pattern)
$scoreboard players set #tst rdm $(id)
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:boss/raiden/test/run
# 명령은 틱의 밖에서 돈다: 방금 튼 클립의 0틱을 바로 보인다
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s if score @s rdRigT matches -1 if score #ph rdm matches 5 run function rlk:boss/raiden/rig2/tick
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s if score @s rdRigT matches -1 if score @s rdRigC matches 58.. run function rlk:boss/raiden/rig3/tick
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s if score @s rdRigT matches -1 unless score @s rdRigC matches 40..57 run function rlk:boss/raiden/rig/tick
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s if score @s rdRigT matches -1 if score @s rdRigC matches 40..57 run function rlk:boss/raiden/rig2/tick
