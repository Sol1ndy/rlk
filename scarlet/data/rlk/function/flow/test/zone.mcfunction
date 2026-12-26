# 시험: /function rlk:flow/test/zone {n:2} — 공터 n(1 ~ 4)의 입구(trig)로 바로. 앞 공터는 깬 것으로(관문 1 ~ 4 는 열고 틈은 닫음).
# 입구는 공터 원 안이라 다음 틱에 그 공터의 싸움이 시작된다(관문 닫힘 · 몹 · 글). 맵이 지어지고 자리에 선 뒤에만.
execute as @a[tag=player] if score @s dthP matches 5.. at @s run function rlk:settings/room/finish
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"사망 화면의 버튼을 누른 뒤에 쓰세요.",color:"gray",font:"minecraft:default"}]
execute unless score #flPl fl matches 1 run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"아직 맵을 짓는 중이거나 자리에 서기 전입니다.",color:"gray",font:"minecraft:default"}]
function rlk:flow/test/pre
function rlk:field/door/reset
scoreboard players set #flSy fl 4
$scoreboard players set #flSt fl $(n)
execute unless score #flSt fl matches 1..4 run scoreboard players set #flSt fl 1
function rlk:flow/gate/set {n:1,v:0}
function rlk:flow/gate/set {n:2,v:0}
function rlk:flow/gate/set {n:3,v:0}
function rlk:flow/gate/set {n:4,v:0}
function rlk:flow/gate/set {n:5,v:1}
function rlk:flow/zone/load_cur
execute as @a[tag=player,limit=1] run function rlk:flow/go with storage rlk:flow zc.tp
