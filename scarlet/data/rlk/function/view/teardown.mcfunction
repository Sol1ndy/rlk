function rlk:char/motion/cleanup
# 숄더뷰 정리 (@s = 플레이어): 아바타가 있던 자리로 돌아와 다시 1인칭
execute unless score @s dead matches 1 at @e[tag=rlk_av,limit=1] run tp @s ~ ~ ~ ~ ~
function rlk:view/ride_off
execute as @e[tag=rlk_av] run function rlk:view/av_drop
kill @e[tag=rlk_view]
effect clear @s minecraft:invisibility
# 예전 판의 달리기 시야 수정자(지금은 붙이지 않음)
attribute @s minecraft:movement_speed modifier remove rlk:view_sprint
attribute @s minecraft:gravity base set 0.08
attribute @s minecraft:fall_damage_multiplier base reset
attribute @s minecraft:camera_distance base reset
team join rlk_stun @s
team leave @e[tag=rlk_mob]
tag @s add rlk_body
