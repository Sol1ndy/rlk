# 구역 건설 (normal26_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -33 200 -34 -29 200 -33 minecraft:calcite
execute if score #zs room matches 2 run fill -34 200 -30 -30 200 -27 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -28 -40 210 -23 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 -32 -40 210 -30 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -26 -40 210 -23 minecraft:calcite
execute if score #zs room matches 2 run fill -40 209 -25 -40 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 204 -24 -40 207 -24 minecraft:calcite
execute if score #zs room matches 2 run fill -21 204 -39 -21 206 -35 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 209 -28 -21 210 -27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -26 -21 210 -23 minecraft:calcite
execute if score #zs room matches 2 run fill -21 202 -37 -21 204 -33 minecraft:calcite
execute if score #zs room matches 2 run fill -21 204 -22 -21 204 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -36 210 -40 -35 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -36 210 -40 -33 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 209 -40 -26 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 203 -40 -25 205 -40 minecraft:calcite
execute if score #zs room matches 2 run fill -33 210 -21 -28 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 209 -21 -24 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 208 -21 -35 210 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -34 201 -39 -34 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -39 -29 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -39 -25 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -38 -28 201 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -37 -22 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -36 -30 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -35 -31 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -39 -30 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -39 -30 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -39 -23 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 -39 -23 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -38 -22 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -38 -22 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -37 -33 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -37 -33 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -37 -30 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -37 -30 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -39 -22 202 -39 minecraft:dirt
execute if score #zs room matches 2 run fill -22 203 -39 -22 203 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -26 minecraft:calcite
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 206 -27 minecraft:diorite
execute if score #zs room matches 2 run fill -39 207 -29 -39 207 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 -37 -31 207 -36 minecraft:diorite
execute if score #zs room matches 2 run fill -32 208 -37 -31 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 -40 -36 199 -33 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 -39 -37 186 -34 minecraft:clay
execute if score #zs room matches 3 run fill -39 187 -39 -37 188 -34 minecraft:water
execute if score #zs room matches 3 run fill -39 189 -39 -37 201 -34 minecraft:air
execute if score #zs room matches 3 run fill -27 199 -39 -26 199 -37 minecraft:clay
execute if score #zs room matches 3 run fill -27 200 -39 -26 200 -37 minecraft:water
execute if score #zs room matches 3 run fill -28 199 -37 -28 199 -35 minecraft:clay
execute if score #zs room matches 3 run fill -28 200 -37 -28 200 -35 minecraft:water
execute if score #zs room matches 3 run fill -27 199 -36 -27 199 -35 minecraft:clay
execute if score #zs room matches 3 run fill -27 200 -36 -27 200 -35 minecraft:water
execute if score #zs room matches 3 run fill -37 199 -31 -35 199 -30 minecraft:clay
execute if score #zs room matches 3 run fill -37 200 -31 -35 200 -30 minecraft:water
execute if score #zs room matches 3 run fill -28 200 -39 -28 200 -39 minecraft:sand
execute if score #zs room matches 3 run fill -29 200 -35 -29 200 -35 minecraft:sand
execute if score #zs room matches 3 run fill -38 200 -31 -38 200 -31 minecraft:sand
execute if score #zs room matches 3 run fill -37 200 -29 -36 200 -29 minecraft:sand
execute if score #zs room matches 3 run setblock -37 200 -31 minecraft:seagrass
execute if score #zs room matches 3 run setblock -27 200 -36 minecraft:seagrass
execute if score #zs room matches 3 positioned -28 201 -30 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -31 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -39 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -24 203 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -32 201 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -28 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -25 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 run setblock -32 209 -37 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -31 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -31 209 -36 minecraft:short_grass keep
execute if score #zs room matches 4 positioned -35 201 -27 run function rlk:room/prop/fo_tree_b
return 4
