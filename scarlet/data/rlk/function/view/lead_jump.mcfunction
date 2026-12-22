# 뛰는 틱의 첫 걸음 (@s = 플레이어; view/lead · lead_up — rlk:pos q 의 가로 자리는 정해졌다): 한 걸음 올라간 자리에 적고, 물리에는 두 번째 걸음의 속도를
# 남긴다((힘 − 중력) × 0.98). 앞이 막혔으면 제자리에서 위로만, 위도 막혔으면 적지 않는다. 저중력(태그 rlk_lowg) 중에는 하지 않는다
execute if entity @e[tag=rlk_av,tag=rlk_lowg,limit=1] run return 0
execute as @e[tag=rlk_av,limit=1] store result score #vj view run attribute @s minecraft:jump_strength get 10000
execute store result score #lq view run data get storage rlk:pos p[1] 10000
scoreboard players operation #lq view += #vj view
execute store result storage rlk:pos q[1] double 0.0001 run scoreboard players get #lq view
function rlk:view/lead_put
execute if score #lok view matches 0 run data modify storage rlk:pos q[0] set from storage rlk:pos p[0]
execute if score #lok view matches 0 run data modify storage rlk:pos q[2] set from storage rlk:pos p[2]
execute if score #lok view matches 0 run function rlk:view/lead_put
execute if score #lok view matches 0 run return 0
scoreboard players remove #vj view 800
scoreboard players set #lq view 98
scoreboard players operation #vj view *= #lq view
scoreboard players operation #vj view /= #100 tmp
execute store result entity @e[tag=rlk_av,limit=1] Motion[1] double 0.0001 run scoreboard players get #vj view
