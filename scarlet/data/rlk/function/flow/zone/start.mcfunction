# 공터 #flSt 의 싸움 시작 (@s = 플레이어): 관문(앞 n · 뒤 n − 1)을 닫고, 체크포인트 · 부활 자리 = 공터 입구(trig), 새 세대의 자리 표시 몹,
# 그 공터의 안내 글(flow/text 의 z<n>, 있으면)
scoreboard players set #flZs fl 1
scoreboard players set #flN fl 0
scoreboard players add #flGen fl 1
function rlk:flow/zone/gates {v:1}
data modify storage rlk:flow cp set from storage rlk:flow zc.tp
function rlk:flow/spawnpt with storage rlk:flow cp
function rlk:flow/zone/spawn
playsound minecraft:block.piston.contract master @s ~ ~ ~ 0.5 0.6
execute if score #flSt fl matches 1 run function rlk:flow/say {k:"z1"}
execute if score #flSt fl matches 2 run function rlk:flow/say {k:"z2"}
execute if score #flSt fl matches 3 run function rlk:flow/say {k:"z3"}
execute if score #flSt fl matches 4 run function rlk:flow/say {k:"z4"}
