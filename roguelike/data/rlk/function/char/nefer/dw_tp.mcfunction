# round Z (레인 ZC; dw_tick 에서, @s = 플레이어, at 아바타 · 카메라의 좌우 각): 있는 칸만 제자리로
execute positioned ^0.75 ^1.70 ^-0.05 run tp @e[type=minecraft:text_display,tag=rlk_nfdw,scores={nfDwI=0}] ~ ~ ~ ~ 0
execute if score @s nfDew matches 2.. positioned ^0.75 ^1.42 ^-0.05 run tp @e[type=minecraft:text_display,tag=rlk_nfdw,scores={nfDwI=1}] ~ ~ ~ ~ 0
execute if score @s nfDew matches 3.. positioned ^0.75 ^1.14 ^-0.05 run tp @e[type=minecraft:text_display,tag=rlk_nfdw,scores={nfDwI=2}] ~ ~ ~ ~ 0
