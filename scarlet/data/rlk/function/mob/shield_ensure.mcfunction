# 중간보스 무적(등장 · 쓰러짐 · 모듈의 무적 동작): 클릭 실드 없음
execute if entity @s[tag=rlk_mb_inv] run return 0
# 클릭 실드가 없는 보스(레지스트리 shield false → rlk_mb_noshield): 클릭 실드 없음
execute if entity @s[tag=rlk_mb_noshield] run return 0
# @s = 몹, at @s. 클릭 실드(인터랙션) 생성/추적/동기화 표시
# msid 부여
execute unless score @s msid matches 1.. run scoreboard players add #msidC tmp 1
execute unless score @s msid matches 1.. run scoreboard players operation @s msid = #msidC tmp
scoreboard players operation #mymid tmp = @s msid
# 내 실드: 한 번의 훑기로 찾기 + 몹 위치로 tp(자리가 다를 때만) + 생존 마킹 (mob/shield_sync; round Z 레인 ZE — 예전에는 찾기 · tp · 마킹이
# 각각 한 번씩 근처의 모든 실드를 훑었다). 없으면 생성(mob/shield_new: 몹의 자리에 생기므로 tp 없이 마킹만)
scoreboard players set #hasSh tmp 0
execute as @e[type=minecraft:interaction,tag=rlk_mshield,distance=..24] if score @s msid = #mymid tmp run function rlk:mob/shield_sync
execute if score #hasSh tmp matches 0 run function rlk:mob/shield_new
