# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 빛이 닿은 소용돌이 {i}: 테두리에 번개가 일고, 안쪽이 밝아지고, 조금 커진다. 창이 나와 닿을 때까지(10틱) 밝고 4틱에 돌아간다: 밝은 것은 언제나 하나쯤이다. 부르는 자리는 아무 데나 좋다
$execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_a,tag=rlk_rd_rg$(i)] run data modify entity @s item.count set value 2
$execute as @e[type=minecraft:item_display,tag=rlk_rd_rg,tag=rlk_rd_rg_b,tag=rlk_rd_rg$(i)] run data modify entity @s item.count set value 4
$scoreboard players set #rdfA tmp $(i)
$execute as @e[type=minecraft:item_display,tag=rlk_rd_rg$(i)] run function rlk:boss/raiden/fx/e/p3/ring_lit
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
$execute at @e[type=minecraft:item_display,tag=rlk_rd_rg$(i),limit=1] run function rlk:boss/raiden/fx/e/p3/ring_rim
