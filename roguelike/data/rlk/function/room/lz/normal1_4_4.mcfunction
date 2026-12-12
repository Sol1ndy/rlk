# 구역 건설 (normal1_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 47 200 -38 48 200 -37 minecraft:moss_block
execute if score #zs room matches 5 run fill 43 200 -38 46 200 -36 minecraft:gravel
execute if score #zs room matches 5 run fill 45 200 -11 48 200 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 200 -34 42 200 -32 minecraft:moss_block
execute if score #zs room matches 5 run fill 48 200 -21 52 200 -18 minecraft:moss_block
execute if score #zs room matches 5 run fill 37 200 -11 38 200 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -33 20 203 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 206 -30 20 206 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 20 207 -34 20 207 -31 minecraft:calcite
execute if score #zs room matches 5 run fill 20 209 -29 20 210 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -40 25 203 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill 22 209 -40 26 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 32 204 -40 37 205 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 20 204 -40 23 207 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 34 201 -40 34 201 -40 minecraft:calcite
execute if score #zs room matches 5 run fill 28 201 -40 28 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 20 205 -6 20 205 -3 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 -18 20 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 20 206 -4 20 206 -3 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 206 -17 20 209 -16 minecraft:andesite
execute if score #zs room matches 5 run fill 20 208 -13 20 209 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -9 20 204 -4 minecraft:cobblestone
execute if score #zs room matches 5 run fill 27 202 -1 29 202 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 21 206 -1 25 209 -1 minecraft:calcite
execute if score #zs room matches 5 run fill 29 206 -1 31 207 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 22 210 -1 26 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -37 59 210 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 210 -27 59 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 -35 59 204 -32 minecraft:andesite
execute if score #zs room matches 5 run fill 59 201 -22 59 210 -22 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 59 201 -29 59 204 -24 minecraft:andesite
execute if score #zs room matches 5 run fill 56 202 -40 58 202 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -40 42 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill 44 209 -40 48 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 45 210 -40 46 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 59 202 -19 59 202 -15 minecraft:andesite
execute if score #zs room matches 5 run fill 59 210 -11 59 210 -7 minecraft:andesite
execute if score #zs room matches 5 run fill 59 201 -7 59 203 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill 41 210 -1 43 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 53 210 -1 53 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill 52 201 -1 56 201 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -1 48 201 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -39 31 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -36 49 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -32 28 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -31 28 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -31 48 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -30 23 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -30 30 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -30 42 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -30 48 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -29 41 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -28 34 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -28 47 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -27 33 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -27 46 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -26 41 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -26 45 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -25 40 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -25 44 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -24 35 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -22 34 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -21 33 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -15 26 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -11 51 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 49 201 -10 49 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -9 32 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -8 27 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -8 34 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -8 51 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -7 28 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -7 32 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -7 35 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -7 58 201 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -6 26 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -6 34 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -6 58 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -4 25 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -4 36 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 56 201 -3 56 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -2 57 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -39 30 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 30 202 -39 30 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -35 50 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 -35 50 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -32 29 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -32 29 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -30 47 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 43 202 -30 47 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -29 22 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 21 202 -29 22 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -29 42 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 -29 42 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 46 201 -29 47 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 46 202 -29 47 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -28 41 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -28 41 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 45 201 -28 46 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill 45 202 -28 46 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -27 34 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -27 34 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -27 45 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 -27 45 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -26 40 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -26 40 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -26 44 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill 42 202 -26 44 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -25 35 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -25 35 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -14 27 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -14 27 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -8 50 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 50 202 -8 50 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -7 31 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 29 202 -7 31 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -7 51 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 51 202 -7 51 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -6 28 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 27 202 -6 28 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -6 33 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -6 33 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -6 56 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 52 202 -6 56 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 26 201 -4 26 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 26 202 -4 26 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -4 34 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -4 34 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -4 56 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -4 56 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -3 55 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 55 202 -3 55 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -34 50 201 -34 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 50 202 -34 50 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -29 23 201 -29 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 23 202 -29 23 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -15 27 201 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 27 202 -15 27 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 50 201 -36 50 201 -36 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 50 202 -36 50 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -13 27 201 -13 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 27 202 -13 27 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -29 45 202 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 43 203 -29 45 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 42 201 -28 44 202 -28 minecraft:dirt
execute if score #zs room matches 6 run fill 42 203 -28 44 203 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -37 58 202 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 57 203 -37 58 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -36 56 202 -35 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 51 203 -36 56 203 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -34 53 202 -33 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 51 203 -34 53 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -26 23 202 -25 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 21 203 -26 23 203 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -17 29 202 -15 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 28 203 -17 29 203 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -12 32 202 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 30 203 -12 32 203 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -37 56 202 -37 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 51 203 -37 56 203 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -34 58 202 -31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 54 203 -34 58 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -32 53 202 -31 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 51 203 -32 53 203 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -28 26 202 -27 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 21 203 -28 26 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -26 26 202 -25 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 24 203 -26 26 203 -25 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -17 32 202 -13 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 30 203 -17 32 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -14 29 202 -12 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 28 203 -14 29 203 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -7 37 206 -6 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 36 207 -7 37 207 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -6 35 206 -5 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 35 207 -6 35 207 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -5 36 206 -5 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 36 207 -5 36 207 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -4 54 207 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 6 run fill 54 208 -4 54 208 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -4 53 207 -2 minecraft:stone_bricks
execute if score #zs room matches 6 run fill 52 208 -4 53 208 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 33 186 -40 47 199 -33 minecraft:stone
execute if score #zs room matches 7 run fill 33 186 -34 40 199 -31 minecraft:stone
execute if score #zs room matches 8 run fill 42 186 -13 47 199 -1 minecraft:stone
execute if score #zs room matches 9 run fill 34 186 -39 46 186 -34 minecraft:dirt
execute if score #zs room matches 9 run fill 34 187 -39 46 188 -34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 9 run fill 34 189 -39 46 201 -34 minecraft:air
execute if score #zs room matches 10 run fill 34 186 -33 39 186 -32 minecraft:dirt
execute if score #zs room matches 10 run fill 34 187 -33 39 188 -32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 10 run fill 34 189 -33 39 201 -32 minecraft:air
execute if score #zs room matches 10 run fill 43 186 -12 46 186 -2 minecraft:dirt
execute if score #zs room matches 10 run fill 43 187 -12 46 188 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 11 run fill 43 189 -12 46 201 -2 minecraft:air
execute if score #zs room matches 11 positioned 55 201 -26 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 11 positioned 52 201 -16 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 11 positioned 33 201 -12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 30 202 -30 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 36 201 -13 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 11 positioned 29 202 -39 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 26 202 -7 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 27 201 -34 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 11 positioned 25 201 -20 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 55 204 -35 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 11 positioned 34 201 -19 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 26 202 -13 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 49 201 -13 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 30 202 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 47 201 -24 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 55 201 -20 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned 30 201 -27 run function rlk:room/prop/i_rock
execute if score #zs room matches 11 positioned 38 203 -28 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 40 203 -27 run function rlk:room/prop/i_rock
execute if score #zs room matches 11 positioned 23 204 -28 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 58 202 -7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned 23 204 -28 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 29 202 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 26 202 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 39 203 -28 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 25 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 58 202 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 40 203 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 53 202 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 40 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 33 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 22 202 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 29 203 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 35 203 -26 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 40 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 52 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 35 201 -14 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 46 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 45 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 56 201 -38 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 27 201 -36 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 46 201 -36 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 50 202 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 46 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 29 202 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 55 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 46 201 -33 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 39 201 -32 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned 54 201 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned 36 201 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 58 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned 32 201 -20 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 run setblock 35 208 -5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 36 208 -7 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 36 208 -5 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 37 208 -7 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 53 209 -2 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 54 209 -4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 54 209 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 12 positioned 48 201 -17 run function rlk:room/prop/i_sakura_big
return 12
