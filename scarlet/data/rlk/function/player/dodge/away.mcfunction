# @s = 플레이어 (player/def/dg_refund: 이번 닷지 도장이 처음으로 공격을 피했다 — 퍼펙트 · 넓은 닷지, 홍련 조각의 퍼펙트 창 물음; 도장
# 하나에 한 번). 원작처럼 그 순간 공격한 적(rlk_hc_atk; 없으면 몸이 보는 반대쪽)에게서 똑바로 물러서는 백스텝으로 바꾼다: 방향 =
# 적 → 몸(수평), 4틱 2.7칸(player/dodge/speed4). 아바타: 클립 dash_b(적을 보며 뒤로). 퍼펙트 닷지의 넘는 동작(클립 pdodge = 12)이 이 틱에
# 시작됐으면 같은 2.7칸을 느린 화면의 시간표에 나눠 옮긴다(도약 3틱 player/dodge/speed5 + 밀림 10틱 player/dodge/drift)
execute unless entity @e[tag=rlk_body,limit=1] run return 0
# 앞으로 걷던 속도가 물러서는 걸음을 깎지 않게
execute if entity @e[tag=rlk_av,limit=1] run function rlk:view/stop_h
execute store result score #cx tmp run data get entity @e[tag=rlk_body,limit=1] Pos[0] 100
execute store result score #cz tmp run data get entity @e[tag=rlk_body,limit=1] Pos[2] 100
kill @e[tag=rlk_dashmk]
execute if entity @e[tag=rlk_hc_atk,limit=1] at @e[tag=rlk_body,limit=1] facing entity @e[tag=rlk_hc_atk,limit=1] feet rotated ~180 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_dashmk"]}
execute unless entity @e[tag=rlk_hc_atk,limit=1] at @e[tag=rlk_body,limit=1] rotated as @e[tag=rlk_body,limit=1] rotated ~180 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_dashmk"]}
execute store result score #vx tmp run data get entity @e[tag=rlk_dashmk,limit=1] Pos[0] 100
execute store result score #vz tmp run data get entity @e[tag=rlk_dashmk,limit=1] Pos[2] 100
kill @e[tag=rlk_dashmk]
scoreboard players operation #vx tmp -= #cx tmp
scoreboard players operation #vz tmp -= #cz tmp
function rlk:player/dash_norm
scoreboard players operation @s dashDX = #ux tmp
scoreboard players operation @s dashDX *= #st10 tmp
scoreboard players operation @s dashDZ = #uz tmp
scoreboard players operation @s dashDZ *= #st10 tmp
scoreboard players operation @s dashUX = #ux tmp
scoreboard players operation @s dashUZ = #uz tmp
scoreboard players set #dgMv cb 4
execute if score #btK cb matches 2 if score #btA cb matches 0 if score @s pmClip matches 12 run scoreboard players set #dgMv cb 5
function rlk:player/dodge/len
execute if score #dgMv cb matches 5 run scoreboard players set #dgDr cb 10
# 아바타: 닷지의 동작이 보이는 중(또는 아무 동작도 없음)일 때만 백스텝(dash_b)으로 바꾼다. 퍼펙트 닷지는 그 틱에 뒤로 넘는 동작이 시작됐다
execute if score @s pmClip matches 1.. unless score @s pmClip matches 8..10 run return 0
execute if score #btK cb matches 2 if score #btA cb matches 0 run return 0
function rlk:char/motion/dash_b
