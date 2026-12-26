# 시험: /function rlk:flow/test/rebuild — 맵을 처음부터 다시 짓는다(약 900틱). 그동안 플레이어는 스폰 위 대기 칸에서 기다리고,
# 다 지어지면 처음처럼 스폰 공터에 선다(flow/hold/*)
execute as @a[tag=player] if score @s dthP matches 5.. at @s run function rlk:settings/room/finish
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"사망 화면의 버튼을 누른 뒤에 쓰세요.",color:"gray",font:"minecraft:default"}]
function rlk:flow/rebuild
