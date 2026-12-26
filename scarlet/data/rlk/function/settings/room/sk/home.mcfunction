# 무대의 가운데로 (@s = 플레이어; settings/room/sk/on, 장막에 가린 동안 settings/room/sk/rest): 하던 것을 조용히 치우고, 화면의 오른쪽 · 조금 앞을 보고 선다. 자리와 방향은 렌즈의
# 수와 맞아야 한다(show.glsl; tools/build_skill_room.py 가 견준다)
function rlk:player/sk/cut
function rlk:player/sk/od/clear
execute as @e[tag=rlk_av,limit=1] in minecraft:overworld run tp @s 121.5 196.0 14.6 128 0
data modify entity @e[tag=rlk_av,limit=1] Motion set value [0.0d,0.0d,0.0d]
execute in minecraft:overworld run tp @e[tag=rlk_aim] 118.35 196.0 12.14
data modify entity @e[type=minecraft:item_display,tag=rlk_wd_sh,limit=1] view_range set value 4f
# 이펙트의 먹빛: 이제부터 이 쪽의 색(0 베타의 푸른 쇳빛 · 1 버스트의 짙은 붉은빛)
scoreboard players set #wkKd tmp 0
execute if score #wkP tmp matches 5.. run scoreboard players set #wkKd tmp 1
