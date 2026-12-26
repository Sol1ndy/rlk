# 처음 자리에 섬 (@s = 플레이어; 맵이 지어진 뒤 flow/on_join · flow/hold/end · flow/tick, 처음부터 다시 rlk:reset · flow/on_death). 진행을 처음으로,
# 상태 · 무기 · 체력을 처음대로(player/reset_one; 고른 스킨은 그대로), 모험 모드(크리에이티브만 그대로: 맵의 블록을 깨지 않게), 스폰 공터(맵의 spawn)에 세우고 부활 자리도
# 거기로. 안내 글 f5 · z0 은 flow/text 에 있으면 띄운다. 그다음은 이야기의 처음(flow/op/begin).
scoreboard players set #flPl fl 1
function rlk:flow/reset
function rlk:player/reset_one
# 다시 시작할 때: 떠 있던 큰 제목 · 아랫줄을 지우고 조준점을 바로 되돌린다. 이긴 뒤 이어지던 음악도 끝낸다
title @s clear
stopsound @s record
scoreboard players set @s vBig 0
scoreboard players set @s ttlT 0
scoreboard players set #xh view 9
gamemode adventure @s[gamemode=!creative]
function rlk:flow/go with storage rlk:field map.spawn
function rlk:flow/spawnpt with storage rlk:field map.spawn
execute if data storage rlk:flow txt.f5 run tellraw @s {nbt:"txt.f5",storage:"rlk:flow",interpret:true}
function rlk:flow/say {k:"z0"}
function rlk:flow/op/begin
