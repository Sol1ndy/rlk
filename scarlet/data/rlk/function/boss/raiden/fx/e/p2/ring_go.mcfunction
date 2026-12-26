# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 고리(그 자리와 방향): 다음 틱에 있을 자리까지 한 틱에 넓어진다. 아이템의 개수 = 반지름 / 0.4 = 2 × 걸음 + 1. 패턴의 틱이 두 걸음 갔으면 두 걸음, 멈추어 있으면(시험) 한 걸음
execute store result score #rdfO tmp run data get entity @s item.count
execute store result score #rdfA tmp run data get entity @s data.w
scoreboard players operation #rdfN tmp = #pt rdm
scoreboard players operation #rdfN tmp -= #rdfA tmp
scoreboard players operation #rdfN tmp += #rdfN tmp
scoreboard players add #rdfN tmp 3
scoreboard players operation #rdfA tmp = #rdfO tmp
scoreboard players add #rdfA tmp 2
scoreboard players operation #rdfN tmp > #rdfA tmp
execute if score #rdfN tmp matches 43.. run return run kill @s
execute store result entity @s item.count int 1 run scoreboard players get #rdfN tmp
execute store result entity @s transformation.scale[0] float 0.5 run scoreboard players get #rdfN tmp
execute store result entity @s transformation.scale[2] float 0.5 run scoreboard players get #rdfN tmp
data merge entity @s {start_interpolation:0,interpolation_duration:1}
# 지나간 자리에서 튀는 물
execute if score #rdfO tmp matches ..4 if score #rdfN tmp matches 5.. run function rlk:boss/raiden/fx/e/p2/ring_0
execute if score #rdfO tmp matches ..8 if score #rdfN tmp matches 9.. run function rlk:boss/raiden/fx/e/p2/ring_1
execute if score #rdfO tmp matches ..14 if score #rdfN tmp matches 15.. run function rlk:boss/raiden/fx/e/p2/ring_2
execute if score #rdfO tmp matches ..22 if score #rdfN tmp matches 23.. run function rlk:boss/raiden/fx/e/p2/ring_3
execute if score #rdfO tmp matches ..30 if score #rdfN tmp matches 31.. run function rlk:boss/raiden/fx/e/p2/ring_4
