# 평타의 걸음 한 틱 (@s = 플레이어; player/tick 이 char/motion/tick 바로 뒤에, player/sk/od/extra 가 클립을 한 틱 더 돌린 뒤에): 지금 보이는 자세의 발에 맞춘 거리(#lgD tmp:
# char/motion/lunge)만큼 몸이 보는 쪽으로 옮긴다. 히트 스톱으로 자세가 선 틱에는 몸도 선다
execute if score #pmHold tmp matches 1 run return 0
execute unless score @s pmLg matches 1.. run return 0
# 맞아서 밀려나는 동안(rlk_plkb: player/knockback)과 연출이 카메라를 가진 동안(rlk_mb_camh: 숨긴 몸은 그 자리에 선다)에는 나가지 않는다
execute if entity @e[type=minecraft:marker,tag=rlk_plkb,limit=1] run return 0
execute if entity @s[tag=rlk_mb_camh] run return 0
function rlk:char/motion/lunge
execute unless score #lgD tmp matches 1.. run return 0
# 작은 적의 바로 앞에서는 멈춘다(홍련의 몸 1.6칸 앞: player/step_body)
execute at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 positioned ^ ^ ^0.9 if entity @e[tag=rlk_mob,tag=!rlk_mb_body,distance=..0.8,limit=1] run return 0
# 몸이 보는 쪽의 단위 벡터(× 1000)
data remove storage rlk:pos p
data remove storage rlk:pos d
execute at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute at @e[tag=rlk_av,limit=1] summon minecraft:marker run function rlk:util/pos_at
execute store result score #ux tmp run data get storage rlk:pos d[0] 1000
execute store result score #uz tmp run data get storage rlk:pos d[2] 1000
execute store result score #cx tmp run data get storage rlk:pos p[0] 1000
execute store result score #cz tmp run data get storage rlk:pos p[2] 1000
scoreboard players operation #ux tmp -= #cx tmp
scoreboard players operation #uz tmp -= #cz tmp
# 이 틱의 거리(dashDX · dashDZ, 칸 × 1000)와 방향(dashUX · dashUZ, × 100): player/step_move_tick 이 한 번 옮긴다. 단차는 오르지 않는다
scoreboard players operation @s dashDX = #ux tmp
scoreboard players operation @s dashDX *= #lgD tmp
scoreboard players operation @s dashDX /= #1000 tmp
scoreboard players operation @s dashDZ = #uz tmp
scoreboard players operation @s dashDZ *= #lgD tmp
scoreboard players operation @s dashDZ /= #1000 tmp
scoreboard players operation @s dashUX = #ux tmp
scoreboard players operation @s dashUX /= #10 tmp
scoreboard players operation @s dashUZ = #uz tmp
scoreboard players operation @s dashUZ /= #10 tmp
scoreboard players set @s dashUpN 1
scoreboard players set @s stepT 1
execute at @e[tag=rlk_av,limit=1] rotated ~ 0 run function rlk:player/step_move_tick
scoreboard players set @s stepT 0
