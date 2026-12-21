# @s = 몸(아바타 또는 개발자 모드의 플레이어), at @s (player/hit_in): 맞은 몸의 빨간 번쩍임 + 피격음
execute if entity @s[type=!minecraft:player] run data merge entity @s {InvulnerableTime:0s,HurtTime:0s}
damage @s 0 minecraft:generic
execute unless score #k77 snd matches 1 run function rlk:snd/f83
