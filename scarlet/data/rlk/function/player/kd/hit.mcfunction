# 넘어져 있을 때 맞음 (@s = 플레이어; player/hit_in): 피해와 피격음뿐이다. 밀리지도, 다시 넘어지지도 않는다
scoreboard players set #hitStr sk 0
execute as @e[tag=rlk_body,limit=1] at @s run function rlk:player/hit_fx
