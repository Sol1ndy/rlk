# 시험: /function rlk:flow/test/arena — 공터를 모두 깬 것으로 하고 경기장 입구(arena.respawn)로. 틈으로 걸어 들어가면 홍련전
execute as @a[tag=player] if score @s dthP matches 5.. at @s run function rlk:settings/room/finish
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"사망 화면의 버튼을 누른 뒤에 쓰세요.",color:"gray",font:"minecraft:default"}]
execute unless score #flPl fl matches 1 run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"아직 맵을 짓는 중이거나 자리에 서기 전입니다.",color:"gray",font:"minecraft:default"}]
function rlk:flow/test/pre
scoreboard players set #flSy fl 9
function rlk:field/door/open
function rlk:flow/gate/set {n:1,v:0}
function rlk:flow/gate/set {n:2,v:0}
function rlk:flow/gate/set {n:3,v:0}
function rlk:flow/gate/set {n:4,v:0}
execute as @a[tag=player,limit=1] run function rlk:flow/arena/back
