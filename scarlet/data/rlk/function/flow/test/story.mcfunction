# 시험: /function rlk:flow/test/story {s:4} — 이야기의 그 걸음으로 바로(맵이 지어지고 자리에 선 뒤에만): 1 설정부터 · 2 장면 a · 3 장면 b · 4 길의 처음(오프닝을 건너뛴 자리) ·
# 5 문 앞의 대화 · 6 문 앞(SPACE) · 7 라이덴과의 싸움 · 8 싸움이 끝난 뒤의 문 앞(장면 i) · 9 문이 걷힌 뒤(flow/test/arena)
execute as @a[tag=player] if score @s dthP matches 5.. at @s run function rlk:settings/room/finish
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"사망 화면의 버튼을 누른 뒤에 쓰세요.",color:"gray",font:"minecraft:default"}]
execute unless score #flPl fl matches 1 run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"아직 맵을 짓는 중이거나 자리에 서기 전입니다.",color:"gray",font:"minecraft:default"}]
$scoreboard players set #tsS fl $(s)
execute if score #tsS fl matches 9 run return run function rlk:flow/test/arena
function rlk:flow/test/pre
execute store success score #opSk opt store success score #opLv opt unless score #tsS fl matches 1
execute if score #tsS fl matches 1..3 as @a[tag=player,limit=1] run function rlk:flow/intro
execute if score #tsS fl matches 3 run scoreboard players set #flSy fl 3
execute if score #tsS fl matches 3 run function rlk:flow/op/black/on {k:2,in:0}
execute if score #tsS fl matches 1..3 run return 0
function rlk:flow/reset
function rlk:field/door/reset
scoreboard players set #opE fl 0
scoreboard players set #flSy fl 4
execute if score #tsS fl matches 4 as @a[tag=player,limit=1] run return run function rlk:flow/go {x:901.01,y:201,z:593.01,yaw:177,pitch:0}
execute if score #tsS fl matches 8 run return run function rlk:flow/door/won
execute as @a[tag=player,limit=1] run function rlk:flow/door/stand
execute if score #tsS fl matches 5 run scoreboard players set #flSy fl 5
execute if score #tsS fl matches 5 run return run function rlk:flow/op/black/on {k:5,in:0}
execute if score #tsS fl matches 6 run return run function rlk:flow/op/black/on {k:4,in:0}
function rlk:flow/op/black/on {k:3,in:0}
