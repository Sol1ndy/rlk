# 전투 중, 소환이 남은 틱 (room/combat_tick): 소환 효과음(snd/f0 · cm/c2 · cm/c3 의 도착음)은 다시 내지 않고 다음 묶음을 소환
scoreboard players set #k0 snd 1
scoreboard players set #c2arrive snd 1
scoreboard players set #c3arrive snd 1
execute as @e[tag=rlk_zone] if score @s zid = #combat room at @s run function rlk:room/mob_batch
