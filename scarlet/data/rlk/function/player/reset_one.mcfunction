# @s = 플레이어. 캐릭터 · 스탯 · 체력 · 인벤토리를 처음 상태로 (flow/intro: 처음 자리에 섬 · rlk:reset, player/join/claim)
function rlk:char/select
function rlk:player/init
clear @s
# 명령으로 걸린 상태 효과까지(야간 투시는 player/tick 이 다시 건다)
effect clear @s
effect clear @e[tag=rlk_av]
effect give @s minecraft:invisibility infinite 0 true
effect give @e[tag=rlk_av] minecraft:invisibility 1 0 true
scoreboard players operation @s curHealth = @s maxHealth
