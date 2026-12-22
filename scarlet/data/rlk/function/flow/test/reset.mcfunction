# 시험: /function rlk:flow/test/reset — 처음부터(진행 · 공터 · 관문을 처음으로, 스폰 공터로; 클리어 화면의 [처음부터]와 같음)
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"사망 화면의 「돌아가기」를 누른 뒤에 쓰세요.",color:"gray",font:"minecraft:default"}]
execute unless score #flPl fl matches 1 run return run tellraw @a [{text:"[흐름] ",color:"gold",font:"minecraft:default"},{text:"아직 맵을 짓는 중이거나 자리에 서기 전입니다.",color:"gray",font:"minecraft:default"}]
function rlk:flow/test/pre
execute as @a[tag=player,limit=1] run function rlk:flow/restart
