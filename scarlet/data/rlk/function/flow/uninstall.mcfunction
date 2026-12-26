# 흐름 제거(rlk:uninstall): 자리 표시 몹 · 점수 · 저장소 · 대기 칸의 청크 고정, 맵 레인의 고리(하늘 · 짓기) 멈춤. 맵의 블록과 점수 field 는
# 남긴다(다시 설치하면 다시 짓지 않음). 관문 · 틈은 지금 모양 그대로다.
function rlk:flow/op/cut
kill @e[tag=rlk_fl_placeholder]
function rlk:field/cards/kill
execute if score #flGf1 fl matches 1 in minecraft:overworld run forceload remove 864 487 872 492
execute if score #flGf2 fl matches 1 in minecraft:overworld run forceload remove 850 377 857 383
execute if score #flGf3 fl matches 1 in minecraft:overworld run forceload remove 905 276 911 279
execute if score #flGf4 fl matches 1 in minecraft:overworld run forceload remove 862 159 871 162
execute if score #flCage fl matches 1 in minecraft:overworld run fill 899 259 600 903 264 604 minecraft:air
execute if score #flCf fl matches 1 in minecraft:overworld run forceload remove 901 602
execute if score #flFc fl matches 1 run function rlk:flow/fc_off
schedule clear rlk:field/sky/tick
schedule clear rlk:field/build/tick
# 하늘은 멈춘 때의 모습(경기장의 붉은 하늘 · 사망 공간의 검은 하늘)으로 남지 않게 계곡의 낮으로 돌려놓는다
scoreboard players set #fieldSkyT field 100500
function rlk:field/sky/apply
scoreboard objectives remove fl
scoreboard objectives remove flTk
scoreboard objectives remove flGn
scoreboard objectives remove flSd
scoreboard objectives remove flDm
scoreboard objectives remove flCt
scoreboard objectives remove flRetry
data remove storage rlk:flow ls
data remove storage rlk:flow lz
data remove storage rlk:flow lc
data remove storage rlk:flow txt
data remove storage rlk:flow zc
data remove storage rlk:flow cp
data remove storage rlk:flow pk
data remove storage rlk:flow sp
data remove storage rlk:flow clr
data remove storage rlk:flow mq
data remove storage rlk:flow mt
data remove storage rlk:flow go
data remove storage rlk:flow fc
