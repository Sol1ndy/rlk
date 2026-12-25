# @s = 플레이어. 이번 닷지 동작의 이동 틱 수(#dgMv cb: 1 제자리 비틀기 3 · 3 내딛는 걸음 5 · 4 피한 걸음 4 · 5 퍼펙트 닷지의 도약 3)와 단차 오르기 · 밀림(player/dodge/drift) 초기화
scoreboard players set @s dashMoveT 3
execute if score #dgMv cb matches 3 run scoreboard players set @s dashMoveT 5
execute if score #dgMv cb matches 4 run scoreboard players set @s dashMoveT 4
scoreboard players set @s dashUpN 0
scoreboard players set #dgDr cb 0
