# @s = 몸(아바타 또는 개발자 모드의 플레이어), at @s (player/hit_in): 피격음. 아바타의 붉은 번쩍임은 리그가 한다(char/motion/hurt); 개발자 모드의
# 플레이어는 바닐라 번쩍임
execute if entity @s[type=minecraft:player] run damage @s 0 minecraft:generic
execute unless score #k77 snd matches 1 run function rlk:snd/f83
