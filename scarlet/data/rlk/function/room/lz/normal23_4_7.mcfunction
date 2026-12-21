# 구역 건설 (normal23_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -38 200 -39 -36 200 -36 minecraft:moss_block
execute if score #zs room matches 2 run fill -36 200 -28 -35 200 -27 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 -29 -40 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 -29 -40 203 -26 minecraft:calcite
execute if score #zs room matches 2 run fill -40 210 -32 -40 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 -30 -40 202 -25 minecraft:calcite
execute if score #zs room matches 2 run fill -40 209 -36 -40 210 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -29 -40 210 -28 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 -36 -21 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 -22 -21 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -37 -21 210 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill -33 206 -40 -33 208 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -32 210 -40 -29 210 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -32 205 -40 -32 207 -40 minecraft:prismarine
execute if score #zs room matches 2 run fill -39 208 -21 -34 210 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -37 209 -21 -36 210 -21 minecraft:diorite
execute if score #zs room matches 2 run fill -33 210 -21 -30 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -24 201 -36 -23 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -35 -22 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -34 -25 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -26 -24 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -24 -22 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -23 -23 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -34 -23 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 -34 -23 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -33 -22 201 -25 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -33 -22 202 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -26 -23 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -26 -23 202 -24 minecraft:podzol
execute if score #zs room matches 2 positioned -25 202 -33 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -22 201 -36 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned -36 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -32 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -25 201 -35 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -35 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -39 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -33 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -36 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -34 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -33 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -27 201 -31 run function rlk:room/prop/fo_white
return 3
