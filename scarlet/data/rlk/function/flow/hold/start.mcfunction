# 맵 짓기 대기 시작 (@s = 플레이어; 맵이 없을 때의 flow/on_join · flow/on_death, 시험 flow/test/rebuild). 스폰 위 하늘의 배리어 칸
# (899..903 × 259..264 × 600..604: 골짜기 조각은 y 249 까지만 비우고 놓으므로 닿지 않음)에서 짓기가 끝날 때까지 기다린다.
# 짓기가 돌지 않으면(처음 · 실패) 시작한다. 칸의 청크(56, 37)는 칸을 걷을 때까지 고정한다.
scoreboard players set #flHold fl 1
scoreboard players set #flPl fl 0
execute unless score #flCf fl matches 1 in minecraft:overworld run forceload add 901 602
scoreboard players set #flCf fl 1
execute unless score #fieldPhase field matches 1..2 run function rlk:field/build/start
