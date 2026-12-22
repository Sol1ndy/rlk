# @s = 아바타에서 이동 방향으로 1칸 앞에 방금 세운 표식 (view/move; 회전 = 그 방향): 자리 → rlk:pos d, 각도(−180 ~ 180도, × 100) → #tg view
data modify storage rlk:pos d set from entity @s Pos
rotate @s ~ 0
execute store result score #tg view run data get entity @s Rotation[0] 100
kill @s
execute if score #tg view matches 18000.. run scoreboard players remove #tg view 36000
execute if score #tg view matches ..-18001 run scoreboard players add #tg view 36000
