# 맵 짓기 대기 시작 (@s = 플레이어; 맵이 없을 때의 flow/on_join · flow/on_death, 시험 flow/test/rebuild). 스폰 위 하늘의 배리어 칸
# (899..903 × 259..264 × 600..604: 골짜기 조각은 y 249 까지만 비우고 놓으므로 닿지 않음)에서 짓기가 끝날 때까지 기다린다.
# 짓기가 돌지 않으면(처음 · 실패) 시작한다. 칸의 청크(56, 37)는 칸을 걷을 때까지 고정한다.
# 홍련전이 돌고 있으면(지은 맵을 다시 짓기 시작함: flow/rebuild_seen) 먼저 접는다(보상 · 훅 없음). 짓는 동안에는 전투가 없다
# (엔진의 mboss/sp/start 도 #fieldBuilt field 가 1 이 아니면 거절한다): 전투의 이동과 대기 칸이 플레이어를 서로 당기지 않게
execute if score #spOn mb matches 1 run function rlk:mboss/cleanup
execute if score #mbLive mb matches 1 run function rlk:mboss/cleanup
scoreboard players set #flHold fl 1
scoreboard players set #flPl fl 0
# 기다리는 동안 3인칭으로 바꿔 두게 F5 안내(flow/text 에 있으면. 로드가 부른 것이면 쉬고, 이어지는 접속 처리가 띄운다: 두 번 나오지 않게)
execute unless score #flRl fl matches 1 if data storage rlk:flow txt.f5 run tellraw @s {nbt:"txt.f5",storage:"rlk:flow",interpret:true}
execute unless score #flCf fl matches 1 in minecraft:overworld run forceload add 901 602
scoreboard players set #flCf fl 1
execute unless score #fieldPhase field matches 1..2 run function rlk:field/build/start
# 칸이 이미 서 있으면(다시 짓기 중의 flow/on_death 등) 살아 있는 플레이어를 바로 그 안으로(사망 공간에 남겨 player/death/out 이 먼 곳으로 옮기지 않게)
execute if score #flCage fl matches 1 if score @s dead matches 0 run function rlk:flow/hold/put
