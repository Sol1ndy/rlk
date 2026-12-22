# @s = 플레이어, at 몸 eyes. 1단계 패링: 맞은 피해의 #parKeep1 %만(player/take_damage → par_keep), 넉백 · 피격 번쩍임 없음
scoreboard players set #parT tmp 1
execute unless score @s parHit = #now cb run function rlk:player/def/fx/p1
# 칼이 밀리는 동작(클립 guard_hit): 가드 중이거나 아무 동작도 없을 때(평타 · 닷지는 끊지 않는다)
execute unless score @s parHit = #now cb unless score @s pmClip matches 1..4 unless score @s pmClip matches 8..12 run function rlk:char/motion/go/guard_hit
function rlk:player/def/par_use
