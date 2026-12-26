# 공터 #flSt 를 깸 (실행자 없음): 그 관문들을 열고(안내 글 open · open4, 있으면) 체력 가득, 다음 단계. Z4 를 깨면 경기장 틈을 열고 체크포인트 · 부활 자리 =
# 경기장 입구(맵 arena.respawn), 일심정토로 통하는 문이 서 있으면(이야기 9 앞) 틈은 닫힌 채 그 문 앞. 이 팩에는 다른 회복 수단이 없으므로(회복 구슬 · 아이템 없음) 공터를 깰 때 채워 준다
scoreboard players set #flZs fl 0
scoreboard players set #flN fl 0
function rlk:flow/zone/gates {v:0}
execute as @a[tag=player] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.3
execute as @a[tag=player,scores={dead=0}] run scoreboard players operation @s curHealth = @s maxHealth
execute if score #flSt fl matches 1..3 run function rlk:flow/say {k:"open"}
execute if score #flSt fl matches 4 run function rlk:flow/say {k:"open4"}
scoreboard players add #flSt fl 1
execute if score #flSt fl matches 2..4 run function rlk:flow/zone/load_cur
execute if score #flSt fl matches 5 unless score #flSy fl matches 9 as @a[tag=player,limit=1] run return run function rlk:flow/door/cp
execute if score #flSt fl matches 5 run function rlk:flow/gate/set {n:5,v:0}
execute if score #flSt fl matches 5 run data modify storage rlk:flow cp set from storage rlk:field map.arena.respawn
execute if score #flSt fl matches 5 as @a[tag=player,limit=1] run function rlk:flow/spawnpt with storage rlk:flow cp
