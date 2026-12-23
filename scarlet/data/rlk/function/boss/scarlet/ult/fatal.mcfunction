# The 5 % instant death (ULT5_LETHAL true; @s = the player): all current HP as the hit (the number, physical), curHealth
# 0, player/die. It bypasses mboss/hurt (i-frames and parries are ignored); the death ends in player/hook_respawn.
# 플레이어의 무적 스킬(#inv sk 1) 동안에는 아무 일도 없다: 살아남은 것이므로 core/g/end 가 연참을 다시 건다(core/revive).
execute if score #inv sk matches 1 run return 0
scoreboard players operation #hurtDmg tmp = @s curHealth
scoreboard players set #elem tmp 0
function rlk:player/hurt_do
scoreboard players set @s curHealth 0
function rlk:player/die
