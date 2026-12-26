# @s = 보스의 몸, at @s (beat/post, 0틱). 이번 세계 틱의 걸음은 다음 세계 틱까지 네 틱에 걸쳐 보여야 하는데, 걸음의 길이(teleport_duration)는 다음
# 이동부터 듣는다: 그대로 두면 한 틱에 다 와서 세 틱을 서 있는다. 그래서 부품과 칼의 빛을 걸음의 1/4 자리에 두고(l), 1틱에 그 빠르기 그대로 보낸다(m;
# st/lead_go). 앞 자리 #px #py #pz #pw 는 리그의 follow 가 적는다(칸 · 도 × 100)
# (라이덴의 리그는 제 점수를 이 이름으로 옮겨 적는다)
execute if entity @s[tag=rlk_mb_raiden] run function rlk:boss/raiden/rig/share
execute unless score #mv hrRigQ matches 1 run return 0
function rlk:player/def/beat/st/lead_d
# 순간 이동(한 틱에 6칸 넘게)은 그대로
execute unless score #sX cb matches -600..600 run return 0
execute unless score #sY cb matches -600..600 run return 0
execute unless score #sZ cb matches -600..600 run return 0
execute store result storage rlk:bt l.x double 0.0075 run scoreboard players get #sX cb
execute store result storage rlk:bt l.y double 0.0075 run scoreboard players get #sY cb
execute store result storage rlk:bt l.z double 0.0075 run scoreboard players get #sZ cb
execute store result storage rlk:bt l.w double 0.0075 run scoreboard players get #sW cb
execute store result storage rlk:bt m.x double -0.0025 run scoreboard players get #sX cb
execute store result storage rlk:bt m.y double -0.0025 run scoreboard players get #sY cb
execute store result storage rlk:bt m.z double -0.0025 run scoreboard players get #sZ cb
execute store result storage rlk:bt m.w double -0.0025 run scoreboard players get #sW cb
scoreboard players set #btLd cb 1
function rlk:player/def/beat/st/lead_m with storage rlk:bt l
