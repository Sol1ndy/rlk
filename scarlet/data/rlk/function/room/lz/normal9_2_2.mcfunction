# 구역 건설 (normal9_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -25 11 200 -24 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 200 -34 10 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 12 200 -33 15 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 202 -35 0 202 -30 minecraft:stone
execute if score #zs room matches 2 run fill 0 204 -34 0 207 -30 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -24 0 203 -23 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 -29 0 210 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 204 -37 0 207 -34 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 -25 0 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -29 19 202 -28 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 208 -29 19 208 -24 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 203 -40 19 203 -38 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -28 19 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 -34 19 208 -33 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 204 -40 14 207 -40 minecraft:stone
execute if score #zs room matches 2 run fill 11 201 -40 11 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill 14 208 -40 14 208 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 209 -40 13 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 203 -40 16 204 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 208 -21 11 210 -21 minecraft:stone
execute if score #zs room matches 2 run fill 3 205 -21 4 206 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 210 -21 9 210 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 6 201 -21 10 201 -21 minecraft:stone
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
execute if score #zs room matches 2 run fill 5 201 -36 5 207 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 5 208 -36 5 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -37 6 207 -37 minecraft:stone
execute if score #zs room matches 2 run fill 5 208 -37 6 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -36 6 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill 6 208 -36 6 208 -36 minecraft:podzol
execute if score #zs room matches 2 positioned 16 201 -29 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 2 positioned 3 202 -34 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 10 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 7 201 -37 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 5 201 -23 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 8 201 -33 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 9 201 -39 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 3 201 -36 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 3 201 -22 run function rlk:room/prop/f_petal
return 3
