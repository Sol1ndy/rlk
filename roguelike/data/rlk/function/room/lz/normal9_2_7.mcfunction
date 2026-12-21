# 구역 건설 (normal9_2, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 -31 10 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 14 200 -32 16 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 2 200 -24 5 200 -22 minecraft:calcite
execute if score #zs room matches 2 run fill 7 200 -27 9 200 -25 minecraft:gravel
execute if score #zs room matches 2 run fill 0 206 -24 0 209 -23 minecraft:diorite
execute if score #zs room matches 2 run fill 0 205 -36 0 208 -34 minecraft:calcite
execute if score #zs room matches 2 run fill 0 201 -30 0 202 -27 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 203 -32 19 204 -31 minecraft:prismarine
execute if score #zs room matches 2 run fill 19 207 -30 19 209 -28 minecraft:calcite
execute if score #zs room matches 2 run fill 19 209 -27 19 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 203 -35 19 203 -34 minecraft:calcite
execute if score #zs room matches 2 run fill 19 206 -27 19 208 -27 minecraft:prismarine
execute if score #zs room matches 2 run fill 5 207 -40 10 209 -40 minecraft:calcite
execute if score #zs room matches 2 run fill 4 209 -40 8 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 206 -40 17 208 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 15 206 -40 15 209 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 208 -40 5 210 -40 minecraft:diorite
execute if score #zs room matches 2 run fill 10 210 -21 15 210 -21 minecraft:calcite
execute if score #zs room matches 2 run fill 1 209 -21 3 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 203 -21 14 206 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 209 -21 7 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 203 -21 19 204 -21 minecraft:prismarine
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -35 8 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -34 5 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -33 2 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -33 5 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -32 1 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -27 2 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -27 4 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -33 4 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -33 4 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -32 2 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -32 2 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -27 3 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -27 3 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -37 6 207 -37 minecraft:calcite
execute if score #zs room matches 2 run fill 5 208 -37 6 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -36 6 207 -36 minecraft:calcite
execute if score #zs room matches 2 run fill 6 208 -36 6 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -36 5 207 -36 minecraft:diorite
execute if score #zs room matches 2 run fill 5 208 -36 5 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 15 199 -39 16 199 -30 minecraft:clay
execute if score #zs room matches 2 run fill 15 200 -39 16 200 -30 minecraft:water
execute if score #zs room matches 2 run fill 17 200 -32 17 200 -29 minecraft:sand
execute if score #zs room matches 2 run fill 16 200 -29 16 200 -29 minecraft:sand
execute if score #zs room matches 2 run setblock 15 200 -38 minecraft:seagrass
execute if score #zs room matches 2 run setblock 15 200 -35 minecraft:seagrass
execute if score #zs room matches 2 run setblock 16 200 -39 minecraft:seagrass
execute if score #zs room matches 2 run setblock 16 200 -38 minecraft:seagrass
execute if score #zs room matches 2 positioned 10 201 -39 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 3 201 -24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 2 positioned 17 201 -28 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 2 positioned 11 201 -36 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 2 positioned 1 201 -37 run function rlk:room/prop/fo_crates
execute if score #zs room matches 2 positioned 3 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 6 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 9 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 12 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 1 201 -24 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 1 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 3 201 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 2 positioned 17 201 -29 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 18 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 positioned 18 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 2 run setblock 5 209 -37 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 5 209 -36 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 6 209 -37 minecraft:short_grass keep
return 3
