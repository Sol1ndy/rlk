# 공터 #flSt 를 깸 (실행자 없음): 그 관문들을 열고 「길이 열렸다」, 다음 단계. Z4 를 깨면 경기장 틈을 열고 체크포인트 · 부활 자리 = 경기장 입구
# (맵 arena.respawn)
scoreboard players set #flZs fl 0
scoreboard players set #flN fl 0
function rlk:flow/zone/gates {v:0}
execute as @a[tag=player] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.3
execute if score #flSt fl matches 1..3 run function rlk:flow/say {k:"open"}
execute if score #flSt fl matches 4 run function rlk:flow/say {k:"open4"}
scoreboard players add #flSt fl 1
execute if score #flSt fl matches 2..4 run function rlk:flow/zone/load_cur
execute if score #flSt fl matches 5 run function rlk:flow/gate/set {n:5,v:0}
execute if score #flSt fl matches 5 run data modify storage rlk:flow cp set from storage rlk:field map.arena.respawn
execute if score #flSt fl matches 5 as @a[tag=player,limit=1] run function rlk:flow/spawnpt with storage rlk:flow cp
