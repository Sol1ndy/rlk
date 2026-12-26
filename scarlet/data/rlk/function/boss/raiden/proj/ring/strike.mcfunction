# 맞을 자리의 바닥, 고리가 퍼지는 쪽으로: 다음 틱에 치고, 그다음 틱에 결과를 읽는다
scoreboard players set #pr rdm 2
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 1
scoreboard players set #hzNoParry mb 1
function rlk:mboss/hz/disc {r:6,tell:1,dmg:44}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/proj/hz/rings
