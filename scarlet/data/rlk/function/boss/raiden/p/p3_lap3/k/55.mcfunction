# 패턴 53 시계 3바퀴: 55틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~288.3 0 positioned ^ ^ ^2.95 positioned ~ 203.68 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ rotated ~180 25 positioned ^ ^ ^0.3 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ rotated ~180 25 positioned ^ ^ ^0.3 run function rlk:boss/scarlet/fx/snd/parry_cue
