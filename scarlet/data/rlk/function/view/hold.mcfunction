# 쉬는 동안(사망): 달리기 시야 효과만 풀어 둠 · F5 위쪽 시점이면 내리고 원래 크기로
# 받침에서 내리는 틱에는 조준점을 바로 다시 보내도록 카운터를 당겨 둔다(ride_off 가 제목을 지움)
execute if entity @e[tag=rlk_vseat,limit=1] run scoreboard players set #xh view -1
execute if entity @e[tag=rlk_vseat,limit=1] run function rlk:view/ride_off
execute if score #spr view matches 1 run attribute @s minecraft:movement_speed modifier remove rlk:view_sprint
scoreboard players set #spr view 0
