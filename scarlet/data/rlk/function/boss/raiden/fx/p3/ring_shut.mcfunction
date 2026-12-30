# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 열두 개가 함께 감기며 닫힌다. 도는 빛(light)도 거둔다. 부르는 자리는 아무 데나 좋다. 6틱
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_a] run data modify entity @s item.count set value 1
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_b] run data modify entity @s item.count set value 3
execute as @e[type=minecraft:item_display,tag=rlk_rd_rg] run function rlk:boss/raiden/fx/e/p3/ring_off
kill @e[type=minecraft:item_display,tag=rlk_rd_lt]
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
