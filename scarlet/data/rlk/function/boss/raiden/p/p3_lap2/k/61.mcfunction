# 패턴 52 시계 2바퀴: 61틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~288 0 positioned ^ ^ ^2.95 positioned ~ 203.684 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
function rlk:boss/raiden/clock/free
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ rotated ~180 25 positioned ^ ^ ^0.3 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ rotated ~180 25 positioned ^ ^ ^0.3 run function rlk:boss/scarlet/fx/snd/parry_cue
