# 시험: /function rlk:flow/test/boss — 홍련전을 흐름의 길로 바로 시작(test/arena 다음 입구를 넘은 것과 같음: flow/arena/enter)
execute as @a[tag=player] if score @s dthP matches 5.. at @s run function rlk:settings/room/finish
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"사망 화면의 버튼을 누른 뒤에 쓰세요.",color:"gray",font:"minecraft:default"}]
function rlk:flow/test/arena
execute if score #flSt fl matches 5 as @a[tag=player,limit=1] run function rlk:flow/arena/enter
