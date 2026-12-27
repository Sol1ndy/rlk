# 패턴 44 오프닝의 검기: 69틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t69] run data modify entity @s {} merge from entity @s data.a
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] positioned ~ ~2.6 ~ run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] positioned ~ ~2.6 ~ run function rlk:boss/scarlet/fx/snd/parry_cue
