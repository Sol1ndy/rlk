# 패턴 16 빠르게 네 번 베기: 32틱
execute unless score #dk rdm matches 1..4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t33] ~ ~ ~ ~ ~
execute if score #dk rdm matches 1 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t33] ~ ~-0.1 ~ ~ ~
execute if score #dk rdm matches 2 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t33] ~ ~-0.2 ~ ~ ~
execute if score #dk rdm matches 3 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t33] ~ ~-0.3 ~ ~ ~
execute if score #dk rdm matches 4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t33] ~ ~-0.4 ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t33] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t32] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-1.07 ^5.52 ^-0.1 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^-1.07 ^5.52 ^-0.1 run function rlk:boss/scarlet/fx/snd/parry_cue
