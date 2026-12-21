# 구역 건설 (normal29_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -33 200 -31 -31 200 -29 minecraft:calcite
execute if score #zs room matches 2 run fill -27 200 -39 -24 200 -38 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -33 200 -33 -31 200 -30 minecraft:gravel
execute if score #zs room matches 2 run fill -40 209 -26 -40 210 -26 minecraft:calcite
execute if score #zs room matches 2 run fill -40 210 -29 -40 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -39 -40 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 202 -30 -40 205 -27 minecraft:diorite
execute if score #zs room matches 2 run fill -40 208 -36 -40 208 -31 minecraft:prismarine
execute if score #zs room matches 2 run fill -21 205 -25 -21 205 -25 minecraft:calcite
execute if score #zs room matches 2 run fill -21 209 -27 -21 210 -24 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 207 -28 -21 210 -23 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 202 -29 -21 205 -27 minecraft:moss_block
execute if score #zs room matches 2 run fill -32 209 -40 -28 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -36 209 -40 -31 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 206 -40 -29 207 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -29 207 -21 -28 209 -21 minecraft:diorite
execute if score #zs room matches 2 run fill -33 210 -21 -31 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 208 -21 -34 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -37 210 -21 -32 210 -21 minecraft:diorite
execute if score #zs room matches 2 run fill -35 205 -21 -32 208 -21 minecraft:prismarine
execute if score #zs room matches 2 run fill -36 210 -21 -36 210 -21 minecraft:diorite
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -34 -35 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -33 -37 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -32 -38 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -32 -35 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -31 -39 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -26 -37 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -32 -36 201 -31 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -32 -36 202 -31 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -31 -38 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -31 -38 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -30 -36 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -30 -36 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 201 -29 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -29 -39 202 -29 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -27 -37 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -27 -37 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -30 -37 202 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -37 203 -30 -37 203 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -24 minecraft:calcite
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -28 -39 206 -27 minecraft:diorite
execute if score #zs room matches 2 run fill -39 207 -28 -39 207 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -24 199 -39 -22 199 -28 minecraft:clay
execute if score #zs room matches 2 run fill -24 200 -39 -22 200 -28 minecraft:water
execute if score #zs room matches 2 run fill -25 199 -34 -25 199 -28 minecraft:clay
execute if score #zs room matches 2 run fill -25 200 -34 -25 200 -28 minecraft:water
execute if score #zs room matches 2 run fill -25 200 -27 -22 200 -27 minecraft:sand
execute if score #zs room matches 2 run setblock -25 200 -33 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 2 run setblock -24 200 -38 minecraft:seagrass
execute if score #zs room matches 2 run setblock -23 200 -30 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 2 positioned -39 201 -34 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned -24 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -23 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -39 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -32 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -30 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -37 202 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -34 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned -27 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -29 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 run setblock -39 208 -24 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -24 201 -25 run function rlk:room/prop/fo_tree_b
return 3
