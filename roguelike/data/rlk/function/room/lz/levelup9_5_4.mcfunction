# 구역 건설 (levelup9_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 55 200 -30 58 200 -29 minecraft:gravel
execute if score #zs room matches 4 run fill 43 200 -23 44 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 31 200 -10 33 200 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 200 -14 35 200 -12 minecraft:packed_mud
execute if score #zs room matches 4 run fill 41 200 -8 45 200 -5 minecraft:gravel
execute if score #zs room matches 4 run fill 53 200 -28 55 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 201 -19 20 202 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -13 20 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 205 -19 20 208 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -19 20 202 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill 34 209 -20 34 210 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 29 201 -20 33 201 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 32 201 -20 32 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 20 210 -20 25 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 28 204 -1 32 205 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 26 209 -1 30 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 36 210 -1 38 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 36 203 -1 36 203 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 201 -25 40 202 -23 minecraft:andesite
execute if score #zs room matches 4 run fill 40 209 -36 40 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 210 -29 40 210 -25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 209 -40 40 210 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -29 59 210 -25 minecraft:calcite
execute if score #zs room matches 4 run fill 59 205 -21 59 207 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 59 210 -32 59 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -26 59 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 52 201 -40 54 202 -40 minecraft:calcite
execute if score #zs room matches 4 run fill 46 201 -40 46 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 46 209 -40 51 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 46 210 -40 50 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 -17 59 210 -13 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 208 -17 59 208 -17 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 201 -14 59 210 -14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 59 201 -9 59 203 -6 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 204 -11 59 206 -11 minecraft:andesite
execute if score #zs room matches 4 run fill 55 201 -1 55 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill 49 206 -1 54 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 50 209 -1 51 210 -1 minecraft:calcite
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 51 201 -39 52 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -38 48 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -38 50 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -37 51 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -36 52 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -34 53 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -33 55 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -33 58 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -32 56 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -31 55 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -31 57 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -19 23 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -15 22 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -14 25 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -8 58 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -6 57 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -5 54 201 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -4 53 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -3 54 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -3 58 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -2 57 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -39 58 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 -39 58 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -37 47 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -37 47 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -37 52 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -37 52 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -34 58 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -34 58 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -33 56 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 -33 56 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -19 22 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -19 22 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -6 58 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 58 202 -6 58 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -5 57 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 -5 57 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -4 54 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -4 54 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -37 46 201 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 46 202 -37 46 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -37 48 201 -37 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 48 202 -37 48 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -36 47 202 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 47 203 -36 47 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -36 46 202 -36 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 46 203 -36 46 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -36 48 202 -36 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 48 203 -36 48 203 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -35 47 203 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 46 204 -35 47 204 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -35 52 203 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 51 204 -35 52 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -34 50 203 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 48 204 -34 50 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -32 47 203 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 5 run fill 46 204 -32 47 204 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -35 50 203 -35 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 48 204 -35 50 204 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -34 47 203 -33 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 46 204 -34 47 204 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -32 52 203 -29 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 48 204 -32 52 204 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 -18 43 206 -16 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 43 207 -18 43 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -17 42 206 -17 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 42 207 -17 42 207 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -17 44 206 -17 minecraft:stone_bricks
execute if score #zs room matches 5 run fill 44 207 -17 44 207 -17 minecraft:podzol
execute if score #zs room matches 5 positioned 37 201 -7 run function rlk:room/prop/i_house_c
execute if score #zs room matches 5 positioned 31 201 -7 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 5 positioned 48 201 -15 run function rlk:room/prop/i_sakura
execute if score #zs room matches 5 positioned 56 201 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 26 201 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 5 positioned 48 201 -24 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 5 positioned 42 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 51 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 42 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 45 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 58 201 -23 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 24 202 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 54 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 42 201 -20 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 38 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 22 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 54 202 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 23 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 52 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 54 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 31 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 57 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 52 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 54 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 49 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 33 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 58 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned 34 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned 50 201 -20 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned 27 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 run setblock 42 208 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 43 208 -16 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 44 208 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 46 205 -34 minecraft:dark_oak_fence[south=true] keep
execute if score #zs room matches 5 run setblock 46 205 -33 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 46 205 -32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 46 205 -31 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 46 205 -30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 46 205 -29 minecraft:dark_oak_fence[east=true,north=true] keep
execute if score #zs room matches 5 run setblock 47 205 -29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 48 205 -29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 49 205 -35 minecraft:dark_oak_fence[east=true] keep
execute if score #zs room matches 5 run setblock 49 205 -29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 50 205 -35 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 50 205 -29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 51 205 -35 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 51 205 -29 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 5 run setblock 52 205 -35 minecraft:dark_oak_fence[west=true,south=true] keep
execute if score #zs room matches 5 run setblock 52 205 -34 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 52 205 -33 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 52 205 -32 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 52 205 -31 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 52 205 -30 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 5 run setblock 52 205 -29 minecraft:dark_oak_fence[west=true,north=true] keep
execute if score #zs room matches 6 positioned 30 201 -11 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 6 positioned 34 201 -10 run function rlk:room/prop/i_sakura_big
return 6
