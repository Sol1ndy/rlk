# 처음 자리에 섬 (@s = 플레이어; 맵이 지어진 뒤 flow/on_join · flow/hold/end · flow/tick, 처음부터 다시 rlk:reset · flow/on_death). 진행을 처음으로,
# 루미네 고르기 · 체력 가득(player/reset_one), 모험 모드(크리에이티브만 그대로: 맵의 블록을 깨지 않게), 스폰 공터(맵의 spawn)에 세우고 부활 자리도
# 거기로, 원래 팩처럼 F5 안내를 채팅에, Z0 안내(이동 · 시점 · 공격)를 화면에.
scoreboard players set #flPl fl 1
function rlk:flow/reset
function rlk:player/reset_one
# 다시 시작할 때: 떠 있던 큰 제목 · 아랫줄을 지우고 조준점을 바로 되돌린다
title @s clear
scoreboard players set @s vBig 0
scoreboard players set @s ttlT 0
scoreboard players set #xh view 9
gamemode adventure @s[gamemode=!creative]
function rlk:flow/go with storage rlk:field map.spawn
function rlk:flow/spawnpt with storage rlk:field map.spawn
execute store result score #flJ0 fl run time query gametime
tellraw @s {nbt:"txt.f5",storage:"rlk:flow",interpret:true}
function rlk:flow/say {k:"z0"}
